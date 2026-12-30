"""Tests for MT5 Meta-Labeling feature extraction and MQL5 decision tree code-gen parity."""

from __future__ import annotations

import numpy as np

from src.data.simulator import generate_simulated_ohlcv
from src.ml.mt5_ea_trainer import (
    EA_FEATURE_NAMES,
    evaluate_dumped_trees,
    extract_pattern_samples_from_df,
    train_and_export_mt5_ai,
)
from src.models import Timeframe


def test_ea_feature_extraction_and_mqh_export_parity(tmp_path):
    df = generate_simulated_ohlcv("XAUUSD", Timeframe.M15, bars=650)
    htf = generate_simulated_ohlcv("XAUUSD", Timeframe.H1, bars=250)

    X, y, r = extract_pattern_samples_from_df("XAUUSD", "M15", df, htf_df=htf)
    assert list(X.columns) == EA_FEATURE_NAMES
    assert len(X) >= 15
    assert not X.isna().any().any()
    assert np.isfinite(X.to_numpy()).all()
    assert set(np.unique(y)).issubset({0, 1})
    assert len(r) == len(y)

    out_mqh = tmp_path / "AuraQuant_TrainedAI.mqh"
    stats = train_and_export_mt5_ai(
        out_mqh,
        pairs=[("XAUUSD", "M15"), ("EURUSD", "M15")],
        bars_per_pair=700,
        allow_network=False,
    )
    assert stats["parity_max_diff"] < 1e-5
    assert stats["num_trees"] >= 1
    assert out_mqh.exists()
    content = out_mqh.read_text(encoding="utf-8")
    assert "AQ_PredictWinProb" in content
    assert "AQ_Tree_0" in content
