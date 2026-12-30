"""LightGBM multi-class pattern+structure ML classifier and ModelRegistry."""

from __future__ import annotations

from datetime import datetime, timezone
from pathlib import Path
from typing import Any
import joblib
import numpy as np
import pandas as pd
from sklearn.metrics import accuracy_score, precision_score

try:
    import lightgbm as lgb
except Exception:  # pragma: no cover
    lgb = None

from sklearn.ensemble import HistGradientBoostingClassifier

from src.data.symbols import normalize_symbol
from src.ml.features import FEATURE_COLUMNS, build_feature_dataframe
from src.ml.labeling import chronological_embargo_split, create_triple_barrier_labels
from src.models import MLPrediction
from src.patterns.detector import PatternDetector

CLASS_NAMES = {0: "SELL", 1: "HOLD", 2: "BUY"}


class PatternMLModel:
    """Trained 3-class (SELL/HOLD/BUY) LightGBM model for a symbol + timeframe."""

    def __init__(self, symbol: str, timeframe: str) -> None:
        self.symbol = normalize_symbol(symbol)
        self.timeframe = timeframe.upper()
        self.estimator: Any = None
        self.feature_columns: list[str] = list(FEATURE_COLUMNS)
        self.metrics: dict[str, Any] = {}
        self.version: str = "untrained"

    @property
    def is_ready(self) -> bool:
        return self.estimator is not None

    def train(
        self,
        df: pd.DataFrame,
        *,
        pattern_detector: PatternDetector | None = None,
        data_source: str = "UNKNOWN",
        horizon: int = 16,
        warmup: int = 50,
    ) -> dict[str, Any]:
        if len(df) < 180:
            raise ValueError(f"Need at least 180 bars to train ML model (got {len(df)})")

        detector = pattern_detector or PatternDetector()
        features = build_feature_dataframe(df, pattern_detector=detector)
        labels = create_triple_barrier_labels(df, horizon=horizon)

        valid_mask = (labels >= 0).to_numpy(copy=True)
        valid_mask[: min(warmup, len(valid_mask) - 10)] = False

        X_all = features.loc[valid_mask, self.feature_columns].reset_index(drop=True)
        y_all = labels.loc[valid_mask].to_numpy(dtype=np.int64)

        if len(X_all) < 100:
            raise ValueError("Insufficient valid training samples after warmup/horizon trim")

        train_idx, val_idx = chronological_embargo_split(len(X_all), train_ratio=0.75, embargo=horizon)
        X_train, y_train = X_all.iloc[train_idx], y_all[train_idx]
        X_val, y_val = X_all.iloc[val_idx], y_all[val_idx]

        # Ensure all 3 classes exist cleanly or handle subset safely
        unique_classes = np.unique(y_train)
        if len(unique_classes) < 2:
            raise ValueError("Training labels lack directional variance")

        if lgb is not None:
            model = lgb.LGBMClassifier(
                objective="multiclass",
                num_class=3,
                n_estimators=240,
                learning_rate=0.04,
                num_leaves=23,
                max_depth=5,
                min_child_samples=15,
                subsample=0.8,
                colsample_bytree=0.8,
                class_weight="balanced",
                random_state=42,
                verbose=-1,
            )
            if len(X_val) >= 20 and set(np.unique(y_val)).issubset(set(unique_classes)):
                model.fit(
                    X_train,
                    y_train,
                    eval_set=[(X_val, y_val)],
                    callbacks=[lgb.early_stopping(25, verbose=False)],
                )
            else:
                model.fit(X_train, y_train)
            importances = np.asarray(model.feature_importances_, dtype=np.float64)
        else:  # pragma: no cover
            model = HistGradientBoostingClassifier(
                max_iter=180,
                learning_rate=0.05,
                max_depth=5,
                random_state=42,
            )
            model.fit(X_train, y_train)
            importances = np.ones(len(self.feature_columns), dtype=np.float64)

        self.estimator = model
        self.version = datetime.now(timezone.utc).strftime("lgbm-%Y%m%d-%H%M%S")

        # Validation evaluation
        val_acc = 0.0
        dir_acc = 0.0
        buy_prec = 0.0
        sell_prec = 0.0
        if len(X_val) > 0:
            probs = self._predict_proba_matrix(X_val)
            preds = np.argmax(probs, axis=1)
            val_acc = float(accuracy_score(y_val, preds))
            dir_mask = (preds != 1) & (y_val != 1)
            dir_acc = float(np.mean(preds[dir_mask] == y_val[dir_mask])) if np.any(dir_mask) else val_acc
            buy_prec = float(precision_score(y_val == 2, preds == 2, zero_division=0.0))
            sell_prec = float(precision_score(y_val == 0, preds == 0, zero_division=0.0))

        total_imp = float(np.sum(importances)) or 1.0
        top_feats = sorted(
            [
                {"feature": name, "importance": round(float(val / total_imp), 4)}
                for name, val in zip(self.feature_columns, importances)
            ],
            key=lambda x: x["importance"],
            reverse=True,
        )[:10]

        self.metrics = {
            "symbol": self.symbol,
            "timeframe": self.timeframe,
            "version": self.version,
            "val_accuracy": round(val_acc, 4),
            "directional_accuracy": round(dir_acc, 4),
            "buy_precision": round(buy_prec, 4),
            "sell_precision": round(sell_prec, 4),
            "train_samples": int(len(X_train)),
            "val_samples": int(len(X_val)),
            "trained_at": int(datetime.now(timezone.utc).timestamp()),
            "data_source": data_source,
            "top_features": top_feats,
        }
        return self.metrics

    def _predict_proba_matrix(self, X: pd.DataFrame) -> np.ndarray:
        """Return (N, 3) probability matrix ordered strictly as [SELL=0, HOLD=1, BUY=2]."""
        raw_probs = np.asarray(self.estimator.predict_proba(X), dtype=np.float64)
        classes = list(getattr(self.estimator, "classes_", [0, 1, 2]))
        if classes == [0, 1, 2]:
            out = raw_probs
        else:
            out = np.zeros((len(X), 3), dtype=np.float64)
            for col_idx, cls_val in enumerate(classes):
                if int(cls_val) in (0, 1, 2):
                    out[:, int(cls_val)] = raw_probs[:, col_idx]
        row_sums = out.sum(axis=1, keepdims=True)
        row_sums = np.where(row_sums <= 1e-12, 1.0, row_sums)
        return out / row_sums

    def predict_latest_from_features(self, features_df: pd.DataFrame) -> MLPrediction:
        if not self.is_ready or features_df.empty:
            return MLPrediction(model_ready=False, model_version="untrained")
        row = features_df.iloc[[-1]][self.feature_columns]
        probs = self._predict_proba_matrix(row)[0]
        p_sell, p_hold, p_buy = float(probs[0]), float(probs[1]), float(probs[2])
        cls_idx = int(np.argmax(probs))
        return MLPrediction(
            prob_sell=round(p_sell, 4),
            prob_hold=round(p_hold, 4),
            prob_buy=round(p_buy, 4),
            predicted_class=CLASS_NAMES[cls_idx],  # type: ignore[arg-type]
            model_ready=True,
            model_version=self.version,
            top_features=self.metrics.get("top_features", [])[:5],
        )

    def predict_latest(
        self,
        df: pd.DataFrame,
        pattern_detector: PatternDetector | None = None,
    ) -> MLPrediction:
        if not self.is_ready:
            return MLPrediction(model_ready=False, model_version="untrained")
        feats = build_feature_dataframe(df, pattern_detector=pattern_detector)
        return self.predict_latest_from_features(feats)

    def save(self, path: Path) -> None:
        path.parent.mkdir(parents=True, exist_ok=True)
        joblib.dump(
            {
                "symbol": self.symbol,
                "timeframe": self.timeframe,
                "estimator": self.estimator,
                "feature_columns": self.feature_columns,
                "metrics": self.metrics,
                "version": self.version,
            },
            path,
        )

    @classmethod
    def load(cls, path: Path) -> PatternMLModel:
        data = joblib.load(path)
        inst = cls(data["symbol"], data["timeframe"])
        inst.estimator = data["estimator"]
        inst.feature_columns = data.get("feature_columns", list(FEATURE_COLUMNS))
        inst.metrics = data.get("metrics", {})
        inst.version = data.get("version", "loaded")
        return inst


class ModelRegistry:
    """Manages loading, caching, and training per-(symbol, timeframe) ML models."""

    def __init__(self, models_dir: Path | str) -> None:
        self.models_dir = Path(models_dir)
        self.models_dir.mkdir(parents=True, exist_ok=True)
        self._cache: dict[tuple[str, str], PatternMLModel] = {}

    def _model_path(self, symbol: str, timeframe: str) -> Path:
        sym = normalize_symbol(symbol)
        tf = timeframe.upper()
        return self.models_dir / f"{sym}_{tf}.joblib"

    def get_model(self, symbol: str, timeframe: str) -> PatternMLModel | None:
        key = (normalize_symbol(symbol), timeframe.upper())
        if key in self._cache:
            return self._cache[key]
        path = self._model_path(*key)
        if path.exists():
            try:
                model = PatternMLModel.load(path)
                self._cache[key] = model
                return model
            except Exception:
                return None
        return None

    def train_and_save(
        self,
        symbol: str,
        timeframe: str,
        df: pd.DataFrame,
        *,
        pattern_detector: PatternDetector | None = None,
        data_source: str = "UNKNOWN",
    ) -> PatternMLModel:
        sym = normalize_symbol(symbol)
        tf = timeframe.upper()
        model = PatternMLModel(sym, tf)
        model.train(df, pattern_detector=pattern_detector, data_source=data_source)
        model.save(self._model_path(sym, tf))
        self._cache[(sym, tf)] = model
        return model

    def predict_or_train(
        self,
        symbol: str,
        timeframe: str,
        df: pd.DataFrame,
        *,
        pattern_detector: PatternDetector | None = None,
        data_source: str = "UNKNOWN",
        auto_train: bool = True,
    ) -> MLPrediction:
        model = self.get_model(symbol, timeframe)
        if model is None and auto_train and len(df) >= 200:
            try:
                model = self.train_and_save(
                    symbol,
                    timeframe,
                    df,
                    pattern_detector=pattern_detector,
                    data_source=data_source,
                )
            except Exception:
                return MLPrediction(model_ready=False, model_version="untrained")
        if model is None:
            return MLPrediction(model_ready=False, model_version="untrained")
        return model.predict_latest(df, pattern_detector=pattern_detector)

    def list_models_summary(self) -> list[dict[str, Any]]:
        summaries: list[dict[str, Any]] = []
        for path in sorted(self.models_dir.glob("*.joblib")):
            try:
                m = PatternMLModel.load(path)
                summaries.append(m.metrics)
            except Exception:
                continue
        return summaries
