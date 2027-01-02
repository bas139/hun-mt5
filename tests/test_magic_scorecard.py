"""Unit tests for Weekly Magic Number Performance Scorecard, Slippage Audit & Trade Ledger."""

from __future__ import annotations

import json
from pathlib import Path

from magic_scorecard import (
    DealRecord,
    compute_magic_scorecard,
    format_scorecard_markdown,
    save_scorecard_outputs,
    save_trade_ledger_csv,
)


def test_magic_scorecard_metrics_slippage_and_smoke_exclusion():
    t0 = 1799071200  # 2027-01-04 14:00 UTC
    deals = [
        # Smoke test deal -> must be excluded by default
        DealRecord(1, 101, "BTCUSDm", 202652, 1, 1, t0, 0.01, 46900.0, -1.5, 0.0, 0.0, "AQ_QA_SMOKE_CLOSE"),
        # Magic 202652: 15 real trades (10 wins +300, 5 losses -150 -> PF = 3000/750 = 4.0 -> SCALE_UP)
        *[
            DealRecord(10 + i, 200 + i, "BTCUSDm", 202652, 0, 0, t0 + i * 3600, 0.05, 47005.0, 0.0, 0.0, 0.0, "AQ_TURBO", order_req_price=47000.0)
            for i in range(15)
        ],
        *[
            DealRecord(50 + i, 300 + i, "BTCUSDm", 202652, 1, 1, t0 + i * 3600 + 900, 0.05, 47200.0, 300.0 if i < 10 else -150.0, -5.0, 0.0, "AQ_TURBO")
            for i in range(15)
        ],
        # Magic 202653: 3 trades -> net loser (-180)
        DealRecord(90, 400, "BTCUSDm", 202653, 1, 1, t0 + 1000, 0.02, 47100.0, 120.0, 0.0, 0.0, "AQ_VISION"),
        DealRecord(91, 401, "BTCUSDm", 202653, 1, 1, t0 + 2000, 0.02, 47100.0, -200.0, 0.0, 0.0, "AQ_VISION"),
        DealRecord(92, 402, "BTCUSDm", 202653, 1, 1, t0 + 3000, 0.02, 47100.0, -100.0, 0.0, 0.0, "AQ_VISION"),
    ]
    res = compute_magic_scorecard(deals, exclude_smoke_tests=True)
    assert len(res) == 2
    # Sorted descending by net_pnl -> winner first, loser second
    assert res[0].magic == 202652 and res[0].pnl_status_th == "ได้กำไร"
    assert res[1].magic == 202653 and res[1].pnl_status_th == "ขาดทุน"

    m_t4 = res[0]
    assert m_t4.trades == 15 and m_t4.wins == 10 and m_t4.losses == 5
    assert m_t4.avg_slippage_px == 5.0
    assert m_t4.profit_factor > 3.5
    assert m_t4.gross_profit > 0 and m_t4.gross_loss > 0
    assert "SCALE_UP" in m_t4.allocation_verdict

    m_vis = res[1]
    assert m_vis.trades == 3 and m_vis.net_pnl == -180.0 and "COLLECT_DATA" in m_vis.allocation_verdict

    md = format_scorecard_markdown(res, days=30, account_login=434692545, currency="THB", equity=100003.01)
    assert "ตัวที่ทำกำไร" in md and "ตัวที่ขาดทุน" in md
    assert "BTC_TURBO_T4_M5" in md and "BTC_AI_VISION_M5" in md and "SCALE_UP" in md


def test_trade_ledger_deduplicates_and_persists_outputs(tmp_path: Path):
    t0 = 1799071200
    d1 = DealRecord(1001, 5001, "BTCUSDm", 202653, 1, 0, t0, 0.02, 46800.0, 344.11, 0.0, 0.0, "AI_WIN")
    d2 = DealRecord(1002, 5002, "XAUUSDm", 202655, 1, 1, t0 + 600, 0.01, 3580.0, -95.50, 0.0, 0.0, "TURBO_SL")
    smoke = DealRecord(1003, 5003, "BTCUSDm", 202652, 1, 1, t0 + 900, 0.01, 46800.0, -1.0, 0.0, 0.0, "AQ_QA_SMOKE_CLOSE")

    ledger_path = tmp_path / "trade_ledger.csv"
    md_path = tmp_path / "scorecard.md"
    json_path = tmp_path / "scorecard.json"

    # First save with d1 + smoke -> only 1 real trade persisted
    n1 = save_trade_ledger_csv([d1, smoke], csv_path=ledger_path)
    assert n1 == 1

    # Second save with d1 (duplicate) + d2 -> merges cleanly to 2 unique trades
    metrics = compute_magic_scorecard([d1, d2, smoke])
    md, n2 = save_scorecard_outputs(
        metrics,
        [d1, d2, smoke],
        days=30,
        account_login=434692545,
        currency="THB",
        equity=100248.61,
        report_path=md_path,
        json_path=json_path,
        ledger_path=ledger_path,
    )
    assert n2 == 2
    assert md_path.exists() and json_path.exists() and ledger_path.exists()
    data = json.loads(json_path.read_text(encoding="utf-8"))
    assert len(data["winners"]) == 1 and data["winners"][0]["magic"] == 202653
    assert len(data["losers"]) == 1 and data["losers"][0]["magic"] == 202655
    assert data["total_net_pnl"] == 248.61
