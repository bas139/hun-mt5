"""Zero-Lookahead Dual-Pane Candlestick Chart Vision Renderer & Numeric Market Packet Builder.

Renders strictly closed bars (shift >= 1) into a crisp high-contrast PNG chart (M5 left + M15 right)
annotated with EMA20/50, SMC zones (OB / FVG / BOS), and open-position Entry/SL/TP lines,
and builds a compact grounded numeric JSON packet for Gemini Multimodal Vision+Numeric reasoning.
"""

from __future__ import annotations

import io
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

import numpy as np
import pandas as pd
from PIL import Image, ImageDraw, ImageFont

from src.smc.detector import SMCSnapshot


def _ema(arr: np.ndarray, span: int) -> np.ndarray:
    if len(arr) == 0:
        return np.array([], dtype=np.float64)
    return pd.Series(arr, dtype=np.float64).ewm(span=span, adjust=False).mean().to_numpy(dtype=np.float64)


def _atr(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    if len(close) == 0:
        return np.array([], dtype=np.float64)
    prev_c = np.roll(close, 1)
    prev_c[0] = close[0]
    tr = np.maximum(high - low, np.maximum(np.abs(high - prev_c), np.abs(low - prev_c)))
    return pd.Series(tr, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _rsi(close: np.ndarray, period: int = 14) -> np.ndarray:
    if len(close) == 0:
        return np.array([], dtype=np.float64)
    delta = np.diff(close, prepend=close[0])
    gain = np.where(delta > 0, delta, 0.0)
    loss = np.where(delta < 0, -delta, 0.0)
    ag = pd.Series(gain, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    al = pd.Series(loss, dtype=np.float64).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)
    rs = ag / np.maximum(al, 1e-12)
    return 100.0 - (100.0 / (1.0 + rs))


def _adx(high: np.ndarray, low: np.ndarray, close: np.ndarray, period: int = 14) -> np.ndarray:
    if len(close) == 0:
        return np.array([], dtype=np.float64)
    up = np.diff(high, prepend=high[0])
    dn = -np.diff(low, prepend=low[0])
    pdm = np.where((up > dn) & (up > 0), up, 0.0)
    mdm = np.where((dn > up) & (dn > 0), dn, 0.0)
    atr = _atr(high, low, close, period)
    pdi = 100.0 * pd.Series(pdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    mdi = 100.0 * pd.Series(mdm).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64) / np.maximum(atr, 1e-12)
    dx = 100.0 * np.abs(pdi - mdi) / np.maximum(pdi + mdi, 1e-12)
    return pd.Series(dx).ewm(alpha=1.0 / period, adjust=False).mean().to_numpy(dtype=np.float64)


def _compact_candles(df: pd.DataFrame, count: int, digits: int = 2) -> list[dict[str, float]]:
    tail = df.tail(count)
    out: list[dict[str, float]] = []
    for _, row in tail.iterrows():
        o, h, l, c = float(row["open"]), float(row["high"]), float(row["low"]), float(row["close"])
        rng = max(h - l, 1e-6)
        out.append(
            {
                "o": round(o, digits),
                "h": round(h, digits),
                "l": round(l, digits),
                "c": round(c, digits),
                "body_pct": round(abs(c - o) / rng * 100.0, 1),
                "close_pos": round((c - l) / rng, 2),
            }
        )
    return out


def build_numeric_market_packet(
    *,
    symbol: str,
    m5_df: pd.DataFrame,
    m15_df: pd.DataFrame,
    h1_df: pd.DataFrame,
    h4_df: pd.DataFrame | None = None,
    d1_bias: int = 0,
    smc_m15: SMCSnapshot | None = None,
    spread_px: float = 0.0,
) -> dict[str, Any]:
    """Build a strictly closed-bar numeric market context packet for LLM reasoning."""
    m5_c = m5_df["close"].to_numpy(dtype=np.float64)
    m5_h = m5_df["high"].to_numpy(dtype=np.float64)
    m5_l = m5_df["low"].to_numpy(dtype=np.float64)
    m5_e20 = _ema(m5_c, 20)
    m5_e50 = _ema(m5_c, 50)
    m5_atr = _atr(m5_h, m5_l, m5_c, 14)
    m5_rsi = _rsi(m5_c, 14)

    m15_c = m15_df["close"].to_numpy(dtype=np.float64)
    m15_h = m15_df["high"].to_numpy(dtype=np.float64)
    m15_l = m15_df["low"].to_numpy(dtype=np.float64)
    m15_e20 = _ema(m15_c, 20)
    m15_e50 = _ema(m15_c, 50)
    m15_atr = _atr(m15_h, m15_l, m15_c, 14)

    h1_c = h1_df["close"].to_numpy(dtype=np.float64)
    h1_h = h1_df["high"].to_numpy(dtype=np.float64)
    h1_l = h1_df["low"].to_numpy(dtype=np.float64)
    h1_e20 = _ema(h1_c, 20)
    h1_e50 = _ema(h1_c, 50)
    h1_atr = _atr(h1_h, h1_l, h1_c, 14)
    h1_adx = _adx(h1_h, h1_l, h1_c, 14)

    h4_bias = 0
    if h4_df is not None and len(h4_df) >= 50:
        h4_c = h4_df["close"].to_numpy(dtype=np.float64)
        h4_e20, h4_e50, h4_e100 = _ema(h4_c, 20)[-1], _ema(h4_c, 50)[-1], _ema(h4_c, 100)[-1]
        if h4_e20 > h4_e50 > h4_e100:
            h4_bias = 1
        elif h4_e20 < h4_e50 < h4_e100:
            h4_bias = -1

    last_bar_ts = int(m5_df["time"].iloc[-1]) if len(m5_df) else 0
    dt_utc = datetime.fromtimestamp(last_bar_ts, tz=timezone.utc) if last_bar_ts > 0 else datetime.now(timezone.utc)
    digits = 2 if (len(m5_c) and m5_c[-1] >= 100.0) else 4

    h1_atr_val = float(h1_atr[-1]) if len(h1_atr) else 0.0
    m15_atr_val = float(m15_atr[-1]) if len(m15_atr) else 0.0
    h1_stretch = ((float(h1_c[-1]) - float(h1_e20[-1])) / max(h1_atr_val, 1e-6)) if len(h1_c) else 0.0

    packet: dict[str, Any] = {
        "symbol": symbol,
        "closed_bar_utc": dt_utc.strftime("%Y-%m-%d %H:%M UTC"),
        "closed_bar_ts": last_bar_ts,
        "day_of_week": dt_utc.strftime("%a"),
        "hour_utc": dt_utc.hour,
        "spread_px": round(float(spread_px), digits),
        "spread_m15_atr_ratio": round(float(spread_px) / max(m15_atr_val, 1e-6), 4),
        "mtf_bias": {
            "d1": int(d1_bias),
            "h4": int(h4_bias),
            "h1": int(1 if len(h1_c) and h1_e20[-1] > h1_e50[-1] else -1),
            "m15": int(1 if len(m15_c) and m15_e20[-1] > m15_e50[-1] else -1),
            "m5": int(1 if len(m5_c) and m5_e20[-1] > m5_e50[-1] else -1),
        },
        "indicators": {
            "m5_ema20": round(float(m5_e20[-1]), digits) if len(m5_e20) else 0.0,
            "m5_ema50": round(float(m5_e50[-1]), digits) if len(m5_e50) else 0.0,
            "m5_atr14": round(float(m5_atr[-1]), digits) if len(m5_atr) else 0.0,
            "m5_rsi14": round(float(m5_rsi[-1]), 1) if len(m5_rsi) else 50.0,
            "m15_ema20": round(float(m15_e20[-1]), digits) if len(m15_e20) else 0.0,
            "m15_ema50": round(float(m15_e50[-1]), digits) if len(m15_e50) else 0.0,
            "m15_atr14": round(m15_atr_val, digits),
            "h1_atr14": round(h1_atr_val, digits),
            "h1_adx14": round(float(h1_adx[-1]), 1) if len(h1_adx) else 0.0,
            "h1_stretch_atr": round(h1_stretch, 2),
        },
        "m5_recent_closed": _compact_candles(m5_df, 16, digits=digits),
        "m15_recent_closed": _compact_candles(m15_df, 12, digits=digits),
    }

    if smc_m15 is not None:
        st = smc_m15.state
        pd_zone = "DISCOUNT" if st.pd_pos <= 0.45 else ("PREMIUM" if st.pd_pos >= 0.55 else "EQUILIBRIUM")
        packet["smc_m15"] = {
            "bos_dir": int(st.bos_dir),
            "bos_level": round(float(st.bos_level), digits),
            "choch_dir": int(st.choch_dir),
            "liq_sweep": int(st.liq_sweep),
            "pd_pos": round(float(st.pd_pos), 3),
            "pd_zone": pd_zone,
            "swing_high": round(float(st.swing_high), digits),
            "swing_low": round(float(st.swing_low), digits),
            "ob_dir": int(st.ob_dir),
            "ob_low": round(float(st.ob_low), digits),
            "ob_high": round(float(st.ob_high), digits),
            "ob_retest": bool(st.ob_retest),
            "ob_confirm": bool(st.ob_confirm),
            "fvg_dir": int(st.fvg_dir),
            "fvg_low": round(float(st.fvg_low), digits),
            "fvg_high": round(float(st.fvg_high), digits),
            "fvg_in_zone": bool(st.fvg_in_zone),
        }
    return packet


def _load_font(size: int = 12) -> ImageFont.ImageFont:
    for path in (
        r"C:\Windows\Fonts\consola.ttf",
        r"C:\Windows\Fonts\segoeui.ttf",
        r"C:\Windows\Fonts\tahoma.ttf",
    ):
        if Path(path).exists():
            try:
                return ImageFont.truetype(path, size)
            except Exception:
                pass
    return ImageFont.load_default()


def _draw_pane(
    draw: ImageDraw.ImageDraw,
    overlay: ImageDraw.ImageDraw,
    df: pd.DataFrame,
    *,
    rect: tuple[int, int, int, int],
    title: str,
    bars: int,
    font_sm: ImageFont.ImageFont,
    smc: SMCSnapshot | None = None,
    open_pos: dict[str, Any] | None = None,
) -> None:
    x0, y0, x1, y1 = rect
    pad_top, pad_bot, pad_left, pad_right = 24, 18, 10, 68
    px0, py0, px1, py1 = x0 + pad_left, y0 + pad_top, x1 - pad_right, y1 - pad_bot

    # Pane background & hairline border
    draw.rectangle([x0, y0, x1, y1], fill=(15, 23, 42), outline=(51, 65, 85), width=1)
    draw.text((x0 + 10, y0 + 5), title, fill=(226, 232, 240), font=font_sm)

    if len(df) < 5:
        return

    c_all = df["close"].to_numpy(dtype=np.float64)
    e20_all = _ema(c_all, 20)
    e50_all = _ema(c_all, 50)

    n_show = min(bars, len(df))
    sub = df.tail(n_show).reset_index(drop=True)
    e20 = e20_all[-n_show:]
    e50 = e50_all[-n_show:]

    hi_vals = [float(sub["high"].max()), float(np.nanmax(e20)), float(np.nanmax(e50))]
    lo_vals = [float(sub["low"].min()), float(np.nanmin(e20)), float(np.nanmin(e50))]
    if smc is not None:
        st = smc.state
        if st.ob_dir != 0 and st.ob_high > st.ob_low:
            hi_vals.append(float(st.ob_high))
            lo_vals.append(float(st.ob_low))
        if st.fvg_dir != 0 and st.fvg_high > st.fvg_low:
            hi_vals.append(float(st.fvg_high))
            lo_vals.append(float(st.fvg_low))
    if open_pos is not None:
        for k in ("open_price", "sl", "tp"):
            v = float(open_pos.get(k, 0.0) or 0.0)
            if v > 0:
                hi_vals.append(v)
                lo_vals.append(v)

    p_max = max(hi_vals)
    p_min = min(lo_vals)
    span = max(p_max - p_min, 1e-4)
    p_max += span * 0.06
    p_min -= span * 0.06
    span = p_max - p_min

    def y_of(price: float) -> int:
        frac = (p_max - price) / span
        return int(py0 + np.clip(frac, 0.0, 1.0) * (py1 - py0))

    # Horizontal grid + right price axis
    digits = 2 if p_max >= 100.0 else 4
    for i in range(5):
        frac = i / 4.0
        gy = int(py0 + frac * (py1 - py0))
        val = p_max - frac * span
        draw.line([(px0, gy), (px1, gy)], fill=(30, 41, 59), width=1)
        draw.text((px1 + 4, gy - 6), f"{val:.{digits}f}", fill=(148, 163, 184), font=font_sm)

    # SMC Zones (OB, FVG, BOS) on M15 pane
    if smc is not None:
        st = smc.state
        if st.ob_dir != 0 and st.ob_high > st.ob_low:
            oy_hi, oy_lo = y_of(st.ob_high), y_of(st.ob_low)
            col_fill = (16, 185, 129, 55) if st.ob_dir > 0 else (239, 68, 68, 55)
            col_edge = (16, 185, 129) if st.ob_dir > 0 else (239, 68, 68)
            overlay.rectangle([px0, oy_hi, px1, oy_lo], fill=col_fill)
            draw.line([(px0, oy_hi), (px1, oy_hi)], fill=col_edge, width=1)
            draw.line([(px0, oy_lo), (px1, oy_lo)], fill=col_edge, width=1)
            tag = ("BULL OB" if st.ob_dir > 0 else "BEAR OB") + (" [CFM]" if st.ob_confirm else "")
            draw.text((px0 + 4, max(py0, oy_hi - 13)), tag, fill=col_edge, font=font_sm)

        if st.fvg_dir != 0 and st.fvg_high > st.fvg_low:
            fy_hi, fy_lo = y_of(st.fvg_high), y_of(st.fvg_low)
            col_fill = (56, 189, 248, 50) if st.fvg_dir > 0 else (245, 158, 11, 50)
            col_edge = (56, 189, 248) if st.fvg_dir > 0 else (245, 158, 11)
            overlay.rectangle([px0, fy_hi, px1, fy_lo], fill=col_fill)
            draw.text((px0 + 4, max(py0, fy_hi - 13)), "BULL FVG" if st.fvg_dir > 0 else "BEAR FVG", fill=col_edge, font=font_sm)

        if st.bos_dir != 0 and st.bos_level > 0:
            by = y_of(st.bos_level)
            col_b = (34, 197, 94) if st.bos_dir > 0 else (248, 113, 113)
            for sx in range(px0, px1, 10):
                draw.line([(sx, by), (min(sx + 5, px1), by)], fill=col_b, width=1)
            b_lbl = ("CHoCH UP" if st.choch_dir > 0 else ("CHoCH DN" if st.choch_dir < 0 else ("BOS UP" if st.bos_dir > 0 else "BOS DN")))
            draw.text((px0 + 4, max(py0, by - 13)), b_lbl, fill=col_b, font=font_sm)

        # Institutional 50% Equilibrium (Premium / Discount) Line + Liquidity Sweep badge
        if st.swing_high > st.swing_low > 0:
            eq_px = 0.5 * (st.swing_high + st.swing_low)
            if p_min <= eq_px <= p_max:
                ey = y_of(eq_px)
                for sx in range(px0, px1, 14):
                    draw.line([(sx, ey), (min(sx + 4, px1), ey)], fill=(148, 163, 184), width=1)
                pd_tag = f"EQ 50% ({'DISC' if st.pd_pos<=0.45 else ('PREM' if st.pd_pos>=0.55 else 'MID')} {st.pd_pos*100:.0f}%)"
                draw.text((px0 + 4, max(py0, ey - 13)), pd_tag, fill=(148, 163, 184), font=font_sm)
        if st.liq_sweep != 0:
            sw_txt = "BULL LIQ SWEEP!" if st.liq_sweep > 0 else "BEAR LIQ SWEEP!"
            sw_col = (74, 222, 128) if st.liq_sweep > 0 else (251, 146, 60)
            draw.text((px1 - 110, py0 + 4), sw_txt, fill=sw_col, font=font_sm)

    # Candlesticks
    step_x = (px1 - px0) / max(n_show, 1)
    body_w = max(2, int(step_x * 0.62))
    xs: list[int] = []
    for i in range(n_show):
        cx = int(px0 + (i + 0.5) * step_x)
        xs.append(cx)
        o, h, l, c = float(sub["open"].iloc[i]), float(sub["high"].iloc[i]), float(sub["low"].iloc[i]), float(sub["close"].iloc[i])
        bull = c >= o
        col = (34, 197, 94) if bull else (239, 68, 68)
        yh, yl, yo, yc = y_of(h), y_of(l), y_of(o), y_of(c)
        draw.line([(cx, yh), (cx, yl)], fill=col, width=1)
        top_b, bot_b = min(yo, yc), max(yo, yc)
        if bot_b <= top_b:
            bot_b = top_b + 1
        draw.rectangle([cx - body_w // 2, top_b, cx + body_w // 2, bot_b], fill=col)

    # EMA 20 (Cyan) & EMA 50 (Amber)
    pts20 = [(xs[i], y_of(float(e20[i]))) for i in range(n_show) if np.isfinite(e20[i])]
    pts50 = [(xs[i], y_of(float(e50[i]))) for i in range(n_show) if np.isfinite(e50[i])]
    if len(pts20) >= 2:
        draw.line(pts20, fill=(56, 189, 248), width=2)
    if len(pts50) >= 2:
        draw.line(pts50, fill=(245, 158, 11), width=2)

    # Open position lines (Entry / SL / TP)
    if open_pos is not None:
        for key, col, lbl in (
            ("open_price", (250, 204, 21), f"OPEN {open_pos.get('side', '')}"),
            ("sl", (248, 113, 113), "SL"),
            ("tp", (74, 222, 128), "TP"),
        ):
            val = float(open_pos.get(key, 0.0) or 0.0)
            if val > 0:
                ly = y_of(val)
                draw.line([(px0, ly), (px1, ly)], fill=col, width=1)
                draw.text((px0 + 4, max(py0, ly - 12)), lbl, fill=col, font=font_sm)

    # Last closed price marker
    last_c = float(sub["close"].iloc[-1])
    ly_c = y_of(last_c)
    draw.rectangle([px1 + 1, ly_c - 7, x1 - 2, ly_c + 7], fill=(56, 189, 248))
    draw.text((px1 + 3, ly_c - 6), f"{last_c:.{digits}f}", fill=(15, 23, 42), font=font_sm)


def render_dual_pane_chart_png(
    *,
    symbol: str,
    m5_df: pd.DataFrame,
    m15_df: pd.DataFrame,
    smc_m15: SMCSnapshot | None = None,
    header_text: str = "",
    open_pos: dict[str, Any] | None = None,
    save_path: Path | None = None,
) -> bytes:
    """Render a 960x540 dual-pane (M5 left, M15+SMC right) dark institutional PNG chart."""
    w, h = 960, 540
    base = Image.new("RGBA", (w, h), (10, 15, 28, 255))
    ov_img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    draw = ImageDraw.Draw(base)
    overlay = ImageDraw.Draw(ov_img)

    font_hdr = _load_font(13)
    font_sm = _load_font(11)

    # Header bar
    draw.rectangle([0, 0, w, 34], fill=(15, 23, 42))
    draw.line([(0, 34), (w, 34)], fill=(51, 65, 85), width=1)
    hdr = header_text or f"AuraQuant AI Vision | {symbol} | Closed Bars Only (Zero-Lookahead) | Cyan=EMA20 Amber=EMA50"
    draw.text((12, 9), hdr[:120], fill=(245, 196, 81), font=font_hdr)

    # Left pane: M5 (last 48 closed bars), Right pane: M15 + SMC zones (last 36 closed bars)
    _draw_pane(
        draw,
        overlay,
        m5_df,
        rect=(8, 42, 512, h - 8),
        title=f"{symbol} M5 (48 Closed Bars | EMA20 Cyan / EMA50 Amber)",
        bars=48,
        font_sm=font_sm,
        smc=None,
        open_pos=open_pos,
    )
    _draw_pane(
        draw,
        overlay,
        m15_df,
        rect=(520, 42, w - 8, h - 8),
        title=f"{symbol} M15 (36 Closed Bars + OB / FVG / BOS)",
        bars=36,
        font_sm=font_sm,
        smc=smc_m15,
        open_pos=open_pos,
    )

    composed = Image.alpha_composite(base, ov_img).convert("RGB")
    buf = io.BytesIO()
    composed.save(buf, format="PNG", optimize=True)
    png_bytes = buf.getvalue()

    if save_path is not None:
        save_path.parent.mkdir(parents=True, exist_ok=True)
        tmp = save_path.with_suffix(".tmp.png")
        tmp.write_bytes(png_bytes)
        try:
            tmp.replace(save_path)
        except PermissionError:
            try:
                save_path.write_bytes(png_bytes)
                tmp.unlink(missing_ok=True)
            except PermissionError:
                pass

    return png_bytes
