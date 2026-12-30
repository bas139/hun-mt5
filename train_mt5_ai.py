"""Train LightGBM Meta-Labeling AI on MT5 history and deploy AuraQuant_TrainedAI.mqh."""

from __future__ import annotations

import argparse
import shutil
import subprocess
from pathlib import Path

from src.ml.mt5_ea_trainer import train_and_export_mt5_ai

ROOT = Path(__file__).resolve().parent
MQH_LOCAL = ROOT / "mql5" / "AuraQuant_TrainedAI.mqh"
MQ5_LOCAL = ROOT / "mql5" / "AuraQuant_PatternAI.mq5"
EX5_LOCAL = ROOT / "mql5" / "AuraQuant_PatternAI.ex5"
COMPILE_LOG = ROOT / "mql5" / "compile.log"

MT5_EXPERTS_DIR = Path(
    r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\D0E8209F77C8CF37AD8BF550E51FF075\MQL5\Experts"
)
METAEDITOR = Path(r"C:\Program Files\MetaTrader 5\metaeditor64.exe")


def main() -> None:
    parser = argparse.ArgumentParser(description="Train MT5 EA LightGBM model")
    parser.add_argument("--bars", type=int, default=10000, help="Historical bars per symbol/timeframe")
    parser.add_argument("--no-compile", action="store_true", help="Skip copying and compiling in MT5")
    args = parser.parse_args()

    print("Training LightGBM Meta-Labeling AI on historical MT5 candles...")
    stats = train_and_export_mt5_ai(MQH_LOCAL, bars_per_pair=args.bars)
    print("\n=== Out-of-Sample Validation Report ===")
    for k, v in stats.items():
        print(f"  {k}: {v}")
    print(f"\nExported native MQL5 trees -> {MQH_LOCAL}")

    if args.no_compile:
        return

    if MT5_EXPERTS_DIR.exists() and METAEDITOR.exists():
        dest_mqh = MT5_EXPERTS_DIR / "AuraQuant_TrainedAI.mqh"
        dest_llm = MT5_EXPERTS_DIR / "AuraQuant_LLMClient.mqh"
        dest_news = MT5_EXPERTS_DIR / "AuraQuant_NewsFilter.mqh"
        dest_mq5 = MT5_EXPERTS_DIR / "AuraQuant_PatternAI.mq5"
        dest_ex5 = MT5_EXPERTS_DIR / "AuraQuant_PatternAI.ex5"
        shutil.copy2(MQH_LOCAL, dest_mqh)
        llm_local = ROOT / "mql5" / "AuraQuant_LLMClient.mqh"
        if llm_local.exists():
            shutil.copy2(llm_local, dest_llm)
        news_local = ROOT / "mql5" / "AuraQuant_NewsFilter.mqh"
        if news_local.exists():
            shutil.copy2(news_local, dest_news)
        shutil.copy2(MQ5_LOCAL, dest_mq5)
        subprocess.run(
            [str(METAEDITOR), f'/compile:{dest_mq5}', f'/log:{COMPILE_LOG}'],
            check=False,
        )
        if COMPILE_LOG.exists():
            log_txt = COMPILE_LOG.read_text(encoding="utf-16-le", errors="ignore")
            for line in log_txt.splitlines()[-8:]:
                print(line)
        if dest_ex5.exists():
            shutil.copy2(dest_ex5, EX5_LOCAL)
            print(f"Deployed compiled EA -> {dest_ex5}")


if __name__ == "__main__":
    main()
