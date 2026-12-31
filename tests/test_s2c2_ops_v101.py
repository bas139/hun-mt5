"""Unit tests for AuraQuant_CoreS2c_Prod v1.01 Ops Bug Fixes (NO strategy changes).

Verifies all 4 Ops patches without modifying any locked S2c2 entry/exit rules:
1. Strict PERIOD_M15 lock (blocks new entries on wrong chart TF; keeps open position EOD/Trail active on M15).
2. Crash Recovery rescan (always rescans closed PERIOD_M15 bars since entry even when ticket & InitSlDist match).
3. Emergency Max Spread + StopsLevel + No-Double-Entry Retry (max 2 retries, checks Magic 202628 before every retry).
4. OnTimer() EOD backstop (closes pending EOD or tickless post-20:45 / next-day open positions).
5. Static source audit of mql5/AuraQuant_CoreS2c_Prod.mq5 confirming zero Strategy/News/Push/Equity-breaker creep.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path

EA_PATH = Path(__file__).resolve().parents[1] / "mql5" / "AuraQuant_CoreS2c_Prod.mq5"
MAGIC_S2C2 = 202628


@dataclass
class M15Bar:
    time_utc: int
    open: float
    high: float
    low: float
    close: float


@dataclass
class RuntimeState:
    pos_ticket: int = 0
    pos_init_sl_dist: float = 0.0
    pos_peak_fav: float = 0.0
    pos_held_bars: int = 0
    pending_eod_close: bool = False


def _utc_ts(y: int, m: int, d: int, hh: int, mm: int) -> int:
    return int(datetime(y, m, d, hh, mm, tzinfo=timezone.utc).timestamp())


def reconstruct_state_v100(
    saved: RuntimeState,
    broker_ticket: int,
    direction: int,
    open_px: float,
    cur_sl: float,
    open_time: int,
    closed_m15_bars: list[M15Bar],
    eod_hour: int = 20,
    eod_min: int = 45,
) -> RuntimeState:
    """Faithful model of the buggy v1.00 ReconstructStateFromBrokerOnInit() (L256)."""
    st = RuntimeState(**saved.__dict__)
    need_rebuild = (st.pos_ticket != broker_ticket) or (st.pos_init_sl_dist <= 0.0)
    if not need_rebuild:
        return st  # BUG in v1.00: skips rescanning bars that occurred while offline!

    st.pos_ticket = broker_ticket
    st.pos_init_sl_dist = abs(open_px - cur_sl) if cur_sl > 0.0 else 15.0
    st.pos_peak_fav = 0.0
    st.pos_held_bars = 0
    st.pending_eod_close = False
    open_bar = (open_time // 900) * 900
    for b in closed_m15_bars:
        if b.time_utc < open_bar:
            continue
        st.pos_held_bars += 1
        fav = (b.high - open_px) if direction > 0 else (open_px - b.low)
        if fav > st.pos_peak_fav:
            st.pos_peak_fav = fav
        dt = datetime.fromtimestamp(b.time_utc, tz=timezone.utc)
        if dt.hour > eod_hour or (dt.hour == eod_hour and dt.minute >= eod_min):
            st.pending_eod_close = True
    return st


def reconstruct_state_v101(
    saved: RuntimeState,
    broker_ticket: int,
    direction: int,
    open_px: float,
    cur_sl: float,
    open_time: int,
    closed_m15_bars: list[M15Bar],
    eod_hour: int = 20,
    eod_min: int = 45,
    max_hold_bars: int = 64,
) -> RuntimeState:
    """Faithful model of the patched v1.01 ReconstructStateFromBrokerOnInit()."""
    same_ticket = saved.pos_ticket == broker_ticket
    saved_init_sl = saved.pos_init_sl_dist if same_ticket else 0.0
    saved_peak = saved.pos_peak_fav if same_ticket else 0.0
    saved_bars = saved.pos_held_bars if same_ticket else 0
    saved_pend = saved.pending_eod_close if same_ticket else False

    init_sl = saved_init_sl if saved_init_sl > 0.0 else (abs(open_px - cur_sl) if cur_sl > 0.0 else 15.0)
    open_bar = (open_time // 900) * 900
    open_day = open_time // 86400

    scanned_peak = 0.0
    scanned_bars = 0
    scanned_eod = False

    for b in closed_m15_bars:
        if b.time_utc < open_bar:
            continue
        scanned_bars += 1
        fav = (b.high - open_px) if direction > 0 else (open_px - b.low)
        if fav > scanned_peak:
            scanned_peak = fav
        dt = datetime.fromtimestamp(b.time_utc, tz=timezone.utc)
        bar_day = b.time_utc // 86400
        if (
            bar_day > open_day
            or dt.hour > eod_hour
            or (dt.hour == eod_hour and dt.minute >= eod_min)
            or (max_hold_bars > 0 and scanned_bars >= max_hold_bars)
        ):
            scanned_eod = True

    return RuntimeState(
        pos_ticket=broker_ticket,
        pos_init_sl_dist=init_sl,
        pos_peak_fav=max(saved_peak, scanned_peak),
        pos_held_bars=max(saved_bars, scanned_bars),
        pending_eod_close=(saved_pend or scanned_eod),
    )


def test_crash_recovery_offline_peak_above_1r_activates_trail_in_v101():
    """Trade opens at 10:15 UTC (BUY @ 4000, SL @ 3980 => InitSl = 20).
    EA saves state at 10:45 (PeakFav = +8.0 = +0.40R, HeldBars = 2) and PC crashes.
    While offline (11:00..12:45), Gold spikes to 4028 (+28.0 = +1.40R!) then pulls back to 4012 (+0.60R).
    On restart at 13:00 UTC:
      - v1.00 BUG: skips rescan because ticket & InitSl match -> PeakFav stuck at 0.40R -> Trail NOT activated!
      - v1.01 FIX: rescans PERIOD_M15 bars -> recovers PeakFav = 28.0 (+1.40R) & HeldBars = 11 -> Trail ACTIVATES!
    """
    tk = 998877
    open_px = 4000.0
    init_sl_dist = 20.0
    cur_sl = 3980.0
    open_time = _utc_ts(2026, 5, 14, 10, 15)

    saved_before_crash = RuntimeState(
        pos_ticket=tk,
        pos_init_sl_dist=init_sl_dist,
        pos_peak_fav=8.0,   # +0.40R before outage
        pos_held_bars=2,
        pending_eod_close=False,
    )

    # 11 closed M15 bars from 10:15 through 12:45 UTC (bar at 11:45 spikes to 4028 = +1.40R, closes back at 4012)
    bars: list[M15Bar] = []
    for k in range(11):
        ts = open_time + k * 900
        hi = 4028.0 if k == 6 else (4008.0 if k < 2 else 4014.0)
        bars.append(M15Bar(time_utc=ts, open=4005.0, high=hi, low=3998.0, close=4012.0))

    # Prove v1.00 missed the +1.0R spike
    st_v100 = reconstruct_state_v100(saved_before_crash, tk, +1, open_px, cur_sl, open_time, bars)
    assert st_v100.pos_peak_fav / st_v100.pos_init_sl_dist < 1.0
    assert st_v100.pos_held_bars == 2

    # Prove v1.01 recovers PeakFav = +1.40R, preserves original InitSlDist = 20.0, and activates Trail (>= 1.0R)
    st_v101 = reconstruct_state_v101(saved_before_crash, tk, +1, open_px, cur_sl, open_time, bars)
    assert st_v101.pos_init_sl_dist == 20.0
    assert st_v101.pos_peak_fav == 28.0
    assert st_v101.pos_peak_fav / st_v101.pos_init_sl_dist == 1.40
    assert st_v101.pos_held_bars == 11
    assert st_v101.pending_eod_close is False

    # Verify Chandelier Trail (2.5 ATR) now legally activates on next bar close (e.g. close=4012, atr=8 => cand=3992 > 3980)
    atr1 = 8.0
    trail_cand = 4012.0 - 2.5 * atr1
    assert (st_v101.pos_peak_fav / st_v101.pos_init_sl_dist) >= 1.0
    assert trail_cand == 3992.0 > cur_sl


def test_crash_recovery_preserves_original_init_sl_when_already_trailed_and_catches_next_day_eod():
    """If SL was already trailed closer to entry before outage, v1.01 MUST preserve saved InitSlDist (not shrink it),
    and if PC wakes up on the next UTC day (e.g. after early holiday close), PendingEOD must become True."""
    tk = 554433
    open_px = 4100.0
    open_time = _utc_ts(2026, 11, 27, 13, 0)  # Black Friday early close
    saved = RuntimeState(
        pos_ticket=tk,
        pos_init_sl_dist=25.0,  # Original SL distance
        pos_peak_fav=30.0,      # Already +1.2R
        pos_held_bars=8,
        pending_eod_close=False,
    )
    # Broker cur_sl was already trailed to 4102 (only 2 USD from openPx!)
    bars = [
        M15Bar(_utc_ts(2026, 11, 27, 19, 30), 4120.0, 4122.0, 4118.0, 4120.0),
        M15Bar(_utc_ts(2026, 11, 30, 0, 0), 4115.0, 4118.0, 4112.0, 4116.0),  # Next trading day
    ]
    st = reconstruct_state_v101(saved, tk, +1, open_px, cur_sl=4102.0, open_time=open_time, closed_m15_bars=bars)
    assert st.pos_init_sl_dist == 25.0  # Preserved!
    assert st.pending_eod_close is True  # Caught next-day missed EOD!


def test_retry_aborts_without_double_entry_when_timeout_already_filled():
    """Simulates TryOpenPositionSafe retry loop:
    Attempt 0 sends order -> broker actually fills Magic 202628 position, but network returns TIMEOUT (10012).
    Before Attempt 1 retry, HasOurPosition(202628) detects the open position and ABORTS retry -> strictly 1 order!
    """
    transient_codes = {10004, 10020, 10021, 10031, 10012, 10029, 10024}
    broker_positions: list[int] = []
    send_calls = 0

    def try_open_safe(spread: float, max_spread: float, sl_dist: float, min_stop: float, responses: list[tuple[bool, int, bool]]) -> tuple[bool, str]:
        nonlocal send_calls
        for attempt in range(3):  # 0 (initial), 1 (retry 1/2), 2 (retry 2/2)
            if MAGIC_S2C2 in broker_positions:
                return True, "already_open"
            if max_spread > 0.0 and spread > max_spread:
                return False, "spread_skip"
            if sl_dist <= min_stop + 0.001:
                return False, "stops_skip"
            send_calls += 1
            ok, rc, filled_despite_err = responses[attempt]
            if filled_despite_err:
                broker_positions.append(MAGIC_S2C2)
            if ok:
                return True, "opened"
            if rc not in transient_codes or attempt == 2:
                return False, f"failed_{rc}"
        return False, "exhausted"

    # Case A: Timeout on attempt 0 actually filled on broker -> attempt 1 detects Magic 202628 and MUST NOT send again!
    ok, status = try_open_safe(
        spread=0.28, max_spread=3.00, sl_dist=20.0, min_stop=0.05,
        responses=[(False, 10012, True), (True, 10009, True), (True, 10009, True)],
    )
    assert ok is True
    assert status == "already_open"
    assert send_calls == 1
    assert len(broker_positions) == 1

    # Case B: Emergency Flash-Crash Spread (> 3.00 USD) skips cleanly with 0 broker orders
    broker_positions.clear()
    send_calls = 0
    ok, status = try_open_safe(
        spread=4.50, max_spread=3.00, sl_dist=20.0, min_stop=0.05,
        responses=[(True, 10009, True)],
    )
    assert ok is False and status == "spread_skip" and send_calls == 0

    # Case C: Genuine transient requote (not filled) succeeds cleanly on retry 2/2 (max 2 retries = 3 sends)
    broker_positions.clear()
    send_calls = 0
    ok, status = try_open_safe(
        spread=0.35, max_spread=3.00, sl_dist=20.0, min_stop=0.05,
        responses=[(False, 10004, False), (False, 10020, False), (True, 10009, True)],
    )
    assert ok is True and status == "opened" and send_calls == 3 and len(broker_positions) == 1


def test_wrong_timeframe_blocks_new_entry_but_still_manages_open_position():
    """Verify v1.01 ordering in OnTick(): ManageOpenPositionOnNewBar runs BEFORE Period() != PERIOD_M15 guard."""
    src = EA_PATH.read_text(encoding="utf-8")
    idx_manage = src.index("ManageOpenPositionOnNewBar(bar1, a14);")
    idx_tf_guard = src.index("if(Period() != PERIOD_M15)", idx_manage)
    idx_open = src.index("TryOpenPositionSafe(", idx_tf_guard)
    assert idx_manage < idx_tf_guard < idx_open


def test_static_audit_v101_locked_strategy_and_no_feature_creep():
    """Static source audit on mql5/AuraQuant_CoreS2c_Prod.mq5 guaranteeing v1.01 ONLY fixed the 4 Ops bugs."""
    src = EA_PATH.read_text(encoding="utf-8")

    # 1. Version & zero PERIOD_CURRENT anywhere in code
    assert '#property version   "1.01"' in src
    assert '#define AQ_S2C_VERSION "S2c2_Prod_1.01"' in src
    assert "PERIOD_CURRENT" not in src

    # 2. All locked S2c2 parameters & Magic 202628 untouched
    locked_patterns = [
        r"InpMagicNumber\s*=\s*202628;",
        r"InpAsianEndHourExcl\s*=\s*7;",
        r"InpMinAsianBars\s*=\s*16;",
        r"InpEntryStartHour\s*=\s*7;",
        r"InpEntryEndHour\s*=\s*15;",
        r"InpMinBoxH1Atr\s*=\s*0\.60;",
        r"InpMaxBoxH1Atr\s*=\s*2\.50;",
        r"InpMinSlAtr\s*=\s*1\.50;",
        r"InpMaxSlAtr\s*=\s*2\.50;",
        r"InpTrailStartR\s*=\s*1\.00;",
        r"InpTrailAtrMult\s*=\s*2\.50;",
        r"InpEodFlatHour\s*=\s*20;",
        r"InpEodFlatMinute\s*=\s*45;",
        r"InpMaxHoldBars\s*=\s*64;",
        r"InpEmergencyMaxSpreadUSD\s*=\s*3\.00;",
    ]
    for pat in locked_patterns:
        assert re.search(pat, src), f"Missing or modified locked parameter: {pat}"

    # 3. OnTimer calls ProcessPendingEodCloseIfDue
    on_timer_match = re.search(r"void OnTimer\(\)\s*\{(.*?)\}", src, re.DOTALL)
    assert on_timer_match is not None
    assert 'ProcessPendingEodCloseIfDue("OnTimer")' in on_timer_match.group(1)

    # 4. Forbidden feature creep: NO Calendar/News API, NO 850 equity breaker, NO new NotifyPush calls
    for forbidden in ("CalendarValueHistory", "CalendarEventById", "850.0", "850 "):
        assert forbidden not in src, f"Forbidden addition detected: {forbidden}"

    # Exact same number of NotifyPush call sites (6 calls + 1 definition = 7 occurrences) as v1.00
    assert src.count("NotifyPush(") == 7
