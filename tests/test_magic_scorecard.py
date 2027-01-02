"""Unit tests for Weekly Magic Number Performance Scorecard & Slippage Audit."""

from __future__ import annotations

from magic_scorecard import DealRecord, compute_magic_scorecard, format_scorecard_markdown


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
        # Magic 202653: 3 trades -> COLLECT_DATA
        DealRecord(90, 400, "BTCUSDm", 202653, 1, 1, t0 + 1000, 0.02, 47100.0, 120.0, 0.0, 0.0, "AQ_VISION"),
        DealRecord(91, 401, "BTCUSDm", 202653, 1, 1, t0 + 2000, 0.02, 47100.0, -80.0, 0.0, 0.0, "AQ_VISION"),
        DealRecord(92, 402, "BTCUSDm", 202653, 1, 1, t0 + 3000, 0.02, 47100.0, 200.0, 0.0, 0.0, "AQ_VISION"),
    ]
    res = compute_magic_scorecard(deals, exclude_smoke_tests=True)
    assert len(res) == 2

    m_t4 = [m for m in res if m.magic == 202652][0]
    assert m_t4.trades == 15 and m_t4.wins == 10 and m_t4.losses == 5
    assert m_t4.avg_slippage_px == 5.0
    assert m_t4.profit_factor > 3.5
    assert "SCALE_UP" in m_t4.allocation_verdict

    m_vis = [m for m in res if m.magic == 202653][0]
    assert m_vis.trades == 3 and "COLLECT_DATA" in m_vis.allocation_verdict

    md = format_scorecard_markdown(res, days=7, account_login=434692545, currency="THB", equity=100003.01)
    assert "BTC_TURBO_T4_M5" in md and "BTC_AI_VISION_M5" in md and "SCALE_UP" in md
