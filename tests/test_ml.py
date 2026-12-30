"""Tests for causal ML feature matrix, triple-barrier embargo split, and LightGBM model."""

from __future__ import annotations

import numpy as np

from src.data.simulator import generate_simulated_ohlcv
from src.ml.features import FEATURE_COLUMNS, build_feature_dataframe
from src.ml.labeling import chronological_embargo_split, create_triple_barrier_labels
from src.ml.model import PatternMLModel
from src.models import Timeframe
from src.patterns.detector import PatternDetector


def test_feature_dataframe_and_embargo_split():
    df = generate_simulated_ohlcv("XAUUSD", Timeframe.M15, bars=400)
    feats = build_feature_dataframe(df, PatternDetector())
    assert list(feats.columns) == FEATURE_COLUMNS
    assert len(feats) == len(df)
    assert not feats.isna().any().any()
    assert np.isfinite(feats.to_numpy()).all()

    labels = create_triple_barrier_labels(df, horizon=16)
    assert set(labels.unique()).issubset({-1, 0, 1, 2})
    assert (labels.iloc[-16:] == -1).all()

    tr_idx, val_idx = chronological_embargo_split(300, train_ratio=0.75, embargo=16)
    assert len(tr_idx) > 0 and len(val_idx) > 0
    assert val_idx[0] - tr_idx[-1] >= 16


def test_lightgbm_train_and_predict_probabilities(tmp_path):
    df = generate_simulated_ohlcv("EURUSD", Timeframe.M15, bars=450)
    model = PatternMLModel("EURUSD", "M15")
    metrics = model.train(df, data_source="SIMULATED")
    assert model.is_ready
    assert 0.0 <= metrics["val_accuracy"] <= 1.0
    assert metrics["train_samples"] > 100

    pred = model.predict_latest(df)
    assert pred.model_ready is True
    total = pred.prob_sell + pred.prob_hold + pred.prob_buy
    assert abs(total - 1.0) < 1e-2
    assert pred.predicted_class in ("BUY", "SELL", "HOLD")

    save_path = tmp_path / "EURUSD_M15.joblib"
    model.save(save_path)
    loaded = PatternMLModel.load(save_path)
    pred2 = loaded.predict_latest(df)
    assert pred2.predicted_class == pred.predicted_class
