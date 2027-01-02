"""Download & Resample 2025-01..2025-10 Official Exness Real Ticks and merge to Full 2-Year (24-Month) M5 CSVs.

Streams download -> resample -> immediate raw zip cleanup so disk stays clean while building
24 full months (`2025-01-01 .. 2026-12-31`) of official Exness Real Bid/Ask M5 bars for BTCUSDm & XAUUSDc.
"""

from __future__ import annotations

import urllib.request
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor, as_completed
from pathlib import Path

import pandas as pd

from src.backtest.btc_m5_strategies import resample_exness_ticks_to_m5

ROOT = Path(__file__).resolve().parent
EXNESS_DIR = ROOT / "data" / "exness_ticks"
TMP_DIR = EXNESS_DIR / "_tmp_2025"


def _download_one(symbol: str, year: int, month: int) -> Path:
    TMP_DIR.mkdir(parents=True, exist_ok=True)
    out_path = TMP_DIR / f"Exness_{symbol}_{year}_{month:02d}.zip"
    url = f"https://ticks.ex2archive.com/ticks/{symbol}/{year}/{month:02d}/Exness_{symbol}_{year}_{month:02d}.zip"
    tmp_path = out_path.with_suffix(".zip.part")
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=180) as r, tmp_path.open("wb") as f:
        while True:
            chunk = r.read(1024 * 1024)
            if not chunk:
                break
            f.write(chunk)
    tmp_path.replace(out_path)
    mb = out_path.stat().st_size / 1048576
    print(f"  [DL] {out_path.name} ({mb:.1f} MB)", flush=True)
    return out_path


def _resample_and_delete(zip_path: Path) -> pd.DataFrame:
    df = resample_exness_ticks_to_m5([zip_path], cache_csv=None)
    zip_path.unlink(missing_ok=True)
    print(f"  [M5] {zip_path.name} -> {len(df):,} M5 bars (raw zip deleted)", flush=True)
    return df


def build_2yr_asset(symbol: str, target_csv: Path) -> None:
    months = [(2025, m) for m in range(1, 11)]
    print(f"\n=== Building Full 24-Month Official Exness Real Ticks for {symbol} ===", flush=True)
    zips: list[Path] = []
    with ThreadPoolExecutor(max_workers=4) as dl_ex:
        futs = [dl_ex.submit(_download_one, symbol, y, m) for y, m in months]
        for fut in as_completed(futs):
            zips.append(fut.result())
    zips.sort()

    with ProcessPoolExecutor(max_workers=5) as rp_ex:
        dfs = list(rp_ex.map(_resample_and_delete, zips))

    if target_csv.exists():
        existing = pd.read_csv(target_csv)
        dfs.append(existing)

    merged = (
        pd.concat(dfs, ignore_index=True)
        .sort_values("time")
        .drop_duplicates("time", keep="last")
        .reset_index(drop=True)
    )
    tmp_csv = target_csv.with_suffix(".tmp.csv")
    merged.to_csv(tmp_csv, index=False)
    tmp_csv.replace(target_csv)
    d0 = pd.to_datetime(int(merged["time"].iloc[0]), unit="s", utc=True).strftime("%Y-%m-%d")
    d1 = pd.to_datetime(int(merged["time"].iloc[-1]), unit="s", utc=True).strftime("%Y-%m-%d")
    print(f"[OK] {target_csv.name}: {len(merged):,} M5 bars ({d0} .. {d1})", flush=True)


def main() -> None:
    try:
        build_2yr_asset("XAUUSDc", EXNESS_DIR / "xau_m5_exness.csv")
        build_2yr_asset("BTCUSDm", EXNESS_DIR / "btc_m5_exness.csv")
    finally:
        if TMP_DIR.exists():
            for p in TMP_DIR.glob("*"):
                p.unlink(missing_ok=True)
            try:
                TMP_DIR.rmdir()
            except OSError:
                pass


if __name__ == "__main__":
    main()
