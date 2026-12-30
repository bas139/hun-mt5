"""Train LightGBM Meta-Labeling AI on MT5 history (supports isolated Date-Cut OOS models)."""

from __future__ import annotations

import argparse
import shutil
import subprocess
from pathlib import Path

from src.ml.mt5_ea_trainer import train_and_export_mt5_ai

ROOT = Path(__file__).resolve().parent
MQH_LOCAL = ROOT / "mql5" / "AuraQuant_TrainedAI.mqh"
MQ5_LOCAL = ROOT / "mql5" / "AuraQuant_PatternAI.mq5"
COMPILE_LOG = ROOT / "mql5" / "compile.log"

MT5_EXPERTS_DIR = Path(
    r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\D0E8209F77C8CF37AD8BF550E51FF075\MQL5\Experts"
)
METAEDITOR = Path(r"C:\Program Files\MetaTrader 5\metaeditor64.exe")


def main() -> None:
    parser = argparse.ArgumentParser(description="Train MT5 EA LightGBM model")
    parser.add_argument("--bars", type=int, default=10000, help="Historical bars per symbol/timeframe")
    parser.add_argument("--symbol", type=str, default="", help="Optional single symbol (e.g. XAUUSDc)")
    parser.add_argument("--tf", type=str, default="", help="Optional single timeframe (e.g. M15)")
    parser.add_argument("--tp-r", type=float, default=1.50, help="Label target R-multiple (default 1.50)")
    parser.add_argument("--horizon", type=int, default=48, help="Label forward horizon in bars (default 48)")
    parser.add_argument("--cutoff-date", type=str, default="", help="Date-Cut YYYY-MM-DD (embargo day; OOS starts next day)")
    parser.add_argument("--embargo-hours", type=float, default=24.0, help="Purge gap before OOS start (hours)")
    parser.add_argument("--output-mqh", type=Path, default=MQH_LOCAL, help="Destination .mqh path")
    parser.add_argument("--no-compile", action="store_true", help="Skip copying and compiling in MT5")
    args = parser.parse_args()

    pairs = [(args.symbol.strip(), args.tf.strip().upper())] if (args.symbol.strip() and args.tf.strip()) else None
    cutoff = args.cutoff_date.strip() or None

    print(
        f"Training LightGBM Meta-Labeling AI | pairs={pairs or 'DEFAULT'} | bars={args.bars:,} "
        f"| tp_r={args.tp_r:.2f} | horizon={args.horizon} | cutoff={cutoff or '75/25'}"
    )
    stats = train_and_export_mt5_ai(
        args.output_mqh,
        pairs=pairs,
        bars_per_pair=args.bars,
        tp_r=args.tp_r,
        horizon=args.horizon,
        cutoff_date=cutoff,
        embargo_hours=args.embargo_hours,
    )
    print("\n=== Out-of-Sample Validation Report ===")
    for k, v in stats.items():
        print(f"  {k}: {v}")
    print(f"\nExported native MQL5 trees -> {args.output_mqh}")

    if args.no_compile:
        return

    if MT5_EXPERTS_DIR.exists() and METAEDITOR.exists():
        dest_mqh = MT5_EXPERTS_DIR / args.output_mqh.name
        dest_mq5 = MT5_EXPERTS_DIR / MQ5_LOCAL.name
        shutil.copy2(args.output_mqh, dest_mqh)
        shutil.copy2(MQ5_LOCAL, dest_mq5)
        subprocess.run(
            [str(METAEDITOR), f"/compile:{dest_mq5}", f"/log:{COMPILE_LOG}"],
            check=False,
        )
        if COMPILE_LOG.exists():
            log_txt = COMPILE_LOG.read_text(encoding="utf-16-le", errors="ignore")
            for line in log_txt.splitlines()[-8:]:
                print(line)


if __name__ == "__main__":
    main()
