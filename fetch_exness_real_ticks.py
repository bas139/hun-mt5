"""Download official Exness XAUUSDc real ticks (2025-11..2026-12) and pack for 1-click MT5 Custom Symbol import.

Downloads monthly archives from Exness public archive (`ticks.ex2archive.com`) into
`data/exness_ticks/raw/` (gitignored) and streams them directly into 24-byte aligned
binary records (`<qdd`: int64 time_msc, float64 bid, float64 ask) inside MT5 Common Files
(`Common/Files/aq_ticks/`) so `AuraQuant_ImportRealTicks.mq5` can create `XAUUSDc_REAL`
and import 100% Real Ticks in seconds with zero manual CSV steps.
"""

from __future__ import annotations

import argparse
import struct
import urllib.request
import zipfile
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor, as_completed
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RAW_DIR = ROOT / "data" / "exness_ticks" / "raw"
MT5_COMMON_TICKS_DIR = Path(
    r"C:\Users\Admin\AppData\Roaming\MetaQuotes\Terminal\Common\Files\aq_ticks"
)

DEFAULT_MONTHS: list[tuple[int, int]] = [(2025, 11), (2025, 12)] + [(2026, m) for m in range(1, 13)]
RECORD_STRUCT = struct.Struct("<qdd")  # 24 bytes: int64 time_msc, float64 bid, float64 ask


def _month_url(symbol: str, year: int, month: int) -> str:
    return f"https://ticks.ex2archive.com/ticks/{symbol}/{year}/{month:02d}/Exness_{symbol}_{year}_{month:02d}.zip"


def download_month(symbol: str, year: int, month: int) -> Path:
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    out_path = RAW_DIR / f"Exness_{symbol}_{year}_{month:02d}.zip"
    url = _month_url(symbol, year, month)

    # Check remote size to skip already-complete downloads
    req_head = urllib.request.Request(url, method="HEAD", headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req_head, timeout=20) as rh:
        expected_len = int(rh.headers.get("Content-Length") or 0)

    if out_path.exists() and expected_len > 0 and out_path.stat().st_size == expected_len:
        print(f"  [SKIP] {out_path.name} ({expected_len / 1048576:.1f} MB already downloaded)")
        return out_path

    tmp_path = out_path.with_suffix(".zip.part")
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=120) as r, tmp_path.open("wb") as f:
        while True:
            chunk = r.read(1024 * 1024)
            if not chunk:
                break
            f.write(chunk)
    tmp_path.replace(out_path)
    print(f"  [DOWN] {out_path.name} ({out_path.stat().st_size / 1048576:.1f} MB)")
    return out_path


def _parse_ts_msc_fast(ts_bytes: bytes, day_cache: dict[bytes, int]) -> int:
    s = ts_bytes.strip().strip(b'"')
    if s.endswith(b"Z"):
        s = s[:-1]
    day_key = s[:10]
    day_ms = day_cache.get(day_key)
    if day_ms is None:
        dt = datetime(int(s[0:4]), int(s[5:7]), int(s[8:10]), tzinfo=timezone.utc)
        day_ms = int(dt.timestamp()) * 1000
        day_cache[day_key] = day_ms
    sec = int(s[11:13]) * 3600 + int(s[14:16]) * 60 + int(s[17:19])
    if len(s) > 20 and s[19] == 46:  # ord('.') == 46
        frac = s[20:]
        if len(frac) == 3:
            ms = int(frac)
        elif len(frac) > 3:
            ms = int(frac[:3])
        else:
            ms = int((frac + b"000")[:3])
    else:
        ms = 0
    return day_ms + sec * 1000 + ms


def convert_zip_to_bin(zip_path: Path, out_bin: Path) -> tuple[int, int, int]:
    """Stream Exness monthly zip directly into 24-byte `<qdd` binary file for fast MQL5 import."""
    out_bin.parent.mkdir(parents=True, exist_ok=True)
    tmp_bin = out_bin.with_suffix(".bin.tmp")
    count = 0
    first_msc = 0
    last_msc = 0
    pack = RECORD_STRUCT.pack
    buf = bytearray()
    flush_bytes = 24 * 500_000  # 12 MB write buffer
    day_cache: dict[bytes, int] = {}

    with zipfile.ZipFile(zip_path, "r") as zf:
        csv_names = [n for n in zf.namelist() if n.lower().endswith(".csv")]
        if not csv_names:
            raise ValueError(f"No CSV found in {zip_path}")
        with zf.open(csv_names[0], "r") as raw_f, tmp_bin.open("wb") as out_f:
            header_line = raw_f.readline()
            ts_idx, bid_idx, ask_idx = 2, 3, 4
            if header_line:
                cols = [c.strip().strip(b'"').lower() for c in header_line.split(b",")]
                for i, col in enumerate(cols):
                    if b"time" in col or b"date" in col:
                        ts_idx = i
                    elif col == b"bid":
                        bid_idx = i
                    elif col == b"ask":
                        ask_idx = i
                if len(cols) > ask_idx and cols[ts_idx][:4].isdigit():
                    ms = _parse_ts_msc_fast(cols[ts_idx], day_cache)
                    b = float(cols[bid_idx])
                    a = float(cols[ask_idx])
                    buf.extend(pack(ms, b, a))
                    first_msc = last_msc = ms
                    count = 1

            for line in raw_f:
                parts = line.split(b",")
                if len(parts) <= ask_idx:
                    continue
                try:
                    ms = _parse_ts_msc_fast(parts[ts_idx], day_cache)
                    b = float(parts[bid_idx])
                    a = float(parts[ask_idx])
                except Exception:
                    continue
                if count > 0 and ms <= last_msc:
                    ms = last_msc + 1  # strictly increasing ms for clean CustomTicksReplace chunks
                if count == 0:
                    first_msc = ms
                last_msc = ms
                buf.extend(pack(ms, b, a))
                count += 1
                if len(buf) >= flush_bytes:
                    out_f.write(buf)
                    buf.clear()
            if buf:
                out_f.write(buf)
                buf.clear()

    tmp_bin.replace(out_bin)
    return count, first_msc, last_msc


def _convert_task(args_tuple: tuple[int, int, str, str]) -> tuple[int, int, str, int, int, int, bool]:
    y, m, zp_str, bin_str = args_tuple
    zp = Path(zp_str)
    bin_path = Path(bin_str)
    if bin_path.exists() and bin_path.stat().st_size > 0 and (bin_path.stat().st_size % 24 == 0):
        cnt = bin_path.stat().st_size // 24
        return (y, m, bin_path.name, cnt, 0, 0, True)
    cnt, f_ms, l_ms = convert_zip_to_bin(zp, bin_path)
    return (y, m, bin_path.name, cnt, f_ms, l_ms, False)


def main() -> None:
    parser = argparse.ArgumentParser(description="Fetch & pack Exness real ticks for MT5 Custom Symbol import")
    parser.add_argument("--symbol", type=str, default="XAUUSDc")
    parser.add_argument("--out-dir", type=Path, default=MT5_COMMON_TICKS_DIR)
    parser.add_argument("--workers", type=int, default=4)
    args = parser.parse_args()

    sym = args.symbol.strip()
    out_dir: Path = args.out_dir
    print(f"Downloading {len(DEFAULT_MONTHS)} monthly Exness real-tick archives for {sym} (2025-11..2026-12)...")
    zip_map: dict[tuple[int, int], Path] = {}
    with ThreadPoolExecutor(max_workers=max(1, args.workers)) as pool:
        futs = {pool.submit(download_month, sym, y, m): (y, m) for y, m in DEFAULT_MONTHS}
        for fut in as_completed(futs):
            ym = futs[fut]
            zip_map[ym] = fut.result()

    print(f"\nConverting {len(DEFAULT_MONTHS)} archives -> {out_dir} (24-byte binary)...")
    out_dir.mkdir(parents=True, exist_ok=True)

    tasks = [
        (y, m, str(zip_map[(y, m)]), str(out_dir / f"{sym}_{y}_{m:02d}.bin"))
        for y, m in DEFAULT_MONTHS
    ]
    results_map: dict[tuple[int, int], tuple[str, int, int, int, bool]] = {}
    with ProcessPoolExecutor(max_workers=max(1, min(args.workers, 8))) as ppool:
        for y, m, bname, cnt, f_ms, l_ms, skipped in ppool.map(_convert_task, tasks):
            results_map[(y, m)] = (bname, cnt, f_ms, l_ms, skipped)
            bin_path = out_dir / bname
            if skipped:
                print(f"  [SKIP] {bname}: {cnt:,} ticks ({bin_path.stat().st_size / 1048576:.1f} MB)")
            else:
                f_dt = datetime.fromtimestamp(f_ms / 1000.0, tz=timezone.utc).strftime("%Y-%m-%d %H:%M")
                l_dt = datetime.fromtimestamp(l_ms / 1000.0, tz=timezone.utc).strftime("%Y-%m-%d %H:%M")
                print(f"  [PACK] {bname}: {cnt:,} ticks ({f_dt} .. {l_dt}) | {bin_path.stat().st_size / 1048576:.1f} MB")

    manifest_lines: list[str] = []
    total_ticks = 0
    for y, m in DEFAULT_MONTHS:
        bname, cnt, _, _, _ = results_map[(y, m)]
        total_ticks += cnt
        manifest_lines.append(bname)

    manifest_path = out_dir / "manifest.txt"
    manifest_path.write_text("\n".join(manifest_lines) + "\n", encoding="utf-8")
    print(f"\nDONE! Total packed real ticks = {total_ticks:,} across {len(manifest_lines)} months.")
    print(f"Manifest written -> {manifest_path}")


if __name__ == "__main__":
    main()
