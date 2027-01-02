"""Live Breaking News Guard (Layer 2 RSS 45m Blackout + Layer 3 ForexFactory USD Calendar Backup).

Provides two independent Python-side news protection layers (on top of MT5's native USD Calendar):
- Layer 2 (Breaking RSS): Polls ForexLive, FXStreet, CoinDesk every 90s for shock headlines -> 45m blackout.
- Layer 3 (Scheduled Calendar Backup): Polls ForexFactory/FairEconomy weekly JSON every 30m for
  USD High-Impact (+-30m) and USD Medium-Impact (+-15m) events so even if the broker's MT5 calendar
  lags or misses an event, the bridge still enforces hard news_blackout=1 across all EA charts.
"""

from __future__ import annotations

import email.utils
import json
import re
import time
import urllib.request
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Any


BREAKING_KEYWORDS_PATTERN = re.compile(
    r"\b("
    r"emergency rate|rate cut|rate hike|fomc|powell|cpi|nonfarm|non-farm|nfp|payroll|"
    r"flash crash|black swan|missile|airstrike|fresh strikes|military strike|strikes on|war escalat|nuclear|bank run|bank collapse|"
    r"sec approves|sec rejects|sec sues|binance halt|tether depeg|usdt depeg|exchange hack|"
    r"tariff shock|fed interven|surprise hike|surprise cut"
    r")\b",
    re.IGNORECASE,
)

RSS_FEEDS: tuple[str, ...] = (
    "https://www.forexlive.com/feed/news",
    "https://www.fxstreet.com/rss/news",
    "https://www.coindesk.com/arc/outboundfeeds/rss/",
)

FF_CALENDAR_URL = "https://nfs.faireconomy.media/ff_calendar_thisweek.json"


@dataclass(frozen=True)
class CalendarEvent:
    title: str
    country: str
    impact: str  # "High" or "Medium"
    event_utc: int


@dataclass(frozen=True)
class NewsGuardState:
    blackout_active: bool
    blackout_until_utc: int
    trigger_headline: str
    recent_headlines: list[str]


class BreakingNewsGuard:
    """Combines live macro/crypto RSS breaking-news guard with ForexFactory USD calendar backup."""

    def __init__(
        self,
        blackout_minutes: int = 45,
        cache_ttl_sec: int = 90,
        *,
        high_cal_window_min: int = 30,
        med_cal_window_min: int = 15,
        calendar_cache_ttl_sec: int = 1800,
    ) -> None:
        self.blackout_sec = max(60, int(blackout_minutes) * 60)
        self.cache_ttl_sec = max(15, int(cache_ttl_sec))
        self.high_cal_sec = max(60, int(high_cal_window_min) * 60)
        self.med_cal_sec = max(60, int(med_cal_window_min) * 60)
        self.calendar_cache_ttl_sec = max(300, int(calendar_cache_ttl_sec))

        self._last_fetch_ts: float = 0.0
        self._last_cal_fetch_ts: float = 0.0
        self._blackout_until: int = 0
        self._trigger_headline: str = ""
        self._recent_headlines: list[str] = []
        self._calendar_events: list[CalendarEvent] = []

    @staticmethod
    def parse_ff_calendar_json(raw_items: list[dict[str, Any]]) -> list[CalendarEvent]:
        """Parse FairEconomy/ForexFactory JSON into strictly UTC USD High/Medium CalendarEvents."""
        events: list[CalendarEvent] = []
        for item in raw_items:
            if not isinstance(item, dict):
                continue
            country = str(item.get("country", "")).strip().upper()
            impact = str(item.get("impact", "")).strip().capitalize()
            if country != "USD" or impact not in ("High", "Medium"):
                continue
            title = " ".join(str(item.get("title", "")).split())
            date_str = str(item.get("date", "")).strip()
            if not title or not date_str:
                continue
            try:
                dt = datetime.fromisoformat(date_str)
                if dt.tzinfo is None:
                    dt = dt.replace(tzinfo=timezone.utc)
                ev_utc = int(dt.astimezone(timezone.utc).timestamp())
            except Exception:
                continue
            events.append(CalendarEvent(title=title[:100], country=country, impact=impact, event_utc=ev_utc))
        events.sort(key=lambda e: e.event_utc)
        return events

    def evaluate_calendar_events(
        self,
        events: list[CalendarEvent],
        now_utc: int | None = None,
    ) -> tuple[bool, int, str, list[str]]:
        """Pure deterministic check over scheduled USD High (+-30m) & Medium (+-15m) calendar events."""
        now_ts = int(now_utc if now_utc is not None else time.time())
        cal_active = False
        cal_until = 0
        cal_reason = ""
        upcoming_notes: list[str] = []

        for ev in events:
            win = self.high_cal_sec if ev.impact == "High" else self.med_cal_sec
            diff = abs(now_ts - ev.event_utc)
            if diff <= win:
                until_ts = ev.event_utc + win
                if not cal_active or ev.impact == "High" or until_ts > cal_until:
                    cal_active = True
                    cal_until = max(cal_until, until_ts)
                    tag = f"USD {ev.impact.upper()} (+-{win // 60}m)"
                    cal_reason = f"FF {tag}: {ev.title}"[:140]
            elif 0 < (ev.event_utc - now_ts) <= 6 * 3600:
                mins_away = max(1, (ev.event_utc - now_ts) // 60)
                upcoming_notes.append(f"[FF CALENDAR] USD {ev.impact} in {mins_away}m: {ev.title}"[:140])

        return cal_active, cal_until, cal_reason, upcoming_notes[:2]

    def evaluate_headlines(self, headlines: list[tuple[str, int]], now_utc: int | None = None) -> NewsGuardState:
        """Pure deterministic check over `(title, published_utc)` tuples (unit-testable)."""
        now_ts = int(now_utc if now_utc is not None else time.time())
        recent_titles: list[str] = []
        latest_trigger_ts = 0
        latest_trigger_title = ""

        for title, pub_ts in headlines:
            clean = " ".join(title.split())
            if not clean:
                continue
            recent_titles.append(clean[:140])
            age = now_ts - int(pub_ts)
            if 0 <= age <= self.blackout_sec and BREAKING_KEYWORDS_PATTERN.search(clean):
                if int(pub_ts) >= latest_trigger_ts:
                    latest_trigger_ts = int(pub_ts)
                    latest_trigger_title = clean[:140]

        if latest_trigger_ts > 0:
            until_ts = latest_trigger_ts + self.blackout_sec
            if until_ts > self._blackout_until:
                self._blackout_until = until_ts
                self._trigger_headline = latest_trigger_title

        active = now_ts < self._blackout_until
        if not active:
            self._trigger_headline = ""
        self._recent_headlines = recent_titles[:6]
        return NewsGuardState(
            blackout_active=active,
            blackout_until_utc=self._blackout_until if active else 0,
            trigger_headline=self._trigger_headline if active else "",
            recent_headlines=list(self._recent_headlines),
        )

    def _refresh_calendar_if_due(self, now_mono: float) -> None:
        if self._last_cal_fetch_ts > 0.0 and (now_mono - self._last_cal_fetch_ts) < self.calendar_cache_ttl_sec:
            return
        self._last_cal_fetch_ts = now_mono
        try:
            req = urllib.request.Request(FF_CALENDAR_URL, headers={"User-Agent": "AuraQuant-NewsGuard/1.0"})
            with urllib.request.urlopen(req, timeout=5.0) as resp:
                raw = json.loads(resp.read().decode("utf-8"))
            if isinstance(raw, list):
                self._calendar_events = self.parse_ff_calendar_json(raw)
        except Exception:
            # Fail-safe: retain previous cached calendar events on transient network error
            pass

    def _combine_with_calendar(self, rss_state: NewsGuardState, now_utc: int) -> NewsGuardState:
        cal_active, cal_until, cal_reason, upcoming_notes = self.evaluate_calendar_events(
            self._calendar_events, now_utc=now_utc
        )
        merged_headlines = (upcoming_notes + list(rss_state.recent_headlines))[:6]
        if cal_active:
            return NewsGuardState(
                blackout_active=True,
                blackout_until_utc=max(rss_state.blackout_until_utc, cal_until),
                trigger_headline=cal_reason,
                recent_headlines=merged_headlines,
            )
        return NewsGuardState(
            blackout_active=rss_state.blackout_active,
            blackout_until_utc=rss_state.blackout_until_utc,
            trigger_headline=rss_state.trigger_headline,
            recent_headlines=merged_headlines,
        )

    def poll_live(self, *, allow_network: bool = True) -> NewsGuardState:
        now_mono = time.monotonic()
        now_utc = int(time.time())

        if allow_network:
            self._refresh_calendar_if_due(now_mono)

        if not allow_network or (self._last_fetch_ts > 0.0 and (now_mono - self._last_fetch_ts) < self.cache_ttl_sec):
            active = now_utc < self._blackout_until
            base = NewsGuardState(
                blackout_active=active,
                blackout_until_utc=self._blackout_until if active else 0,
                trigger_headline=self._trigger_headline if active else "",
                recent_headlines=list(self._recent_headlines),
            )
            return self._combine_with_calendar(base, now_utc)

        self._last_fetch_ts = now_mono
        collected: list[tuple[str, int]] = []
        for url in RSS_FEEDS:
            try:
                req = urllib.request.Request(url, headers={"User-Agent": "AuraQuant-NewsGuard/1.0"})
                with urllib.request.urlopen(req, timeout=4.0) as resp:
                    xml_bytes = resp.read()
                root = ET.fromstring(xml_bytes)
                for item in root.findall(".//item")[:8]:
                    title_el = item.find("title")
                    pub_el = item.find("pubDate")
                    if title_el is None or not title_el.text:
                        continue
                    pub_ts = 0
                    if pub_el is not None and pub_el.text:
                        try:
                            dt = email.utils.parsedate_to_datetime(pub_el.text.strip())
                            if dt.tzinfo is None:
                                dt = dt.replace(tzinfo=timezone.utc)
                            pub_ts = int(dt.timestamp())
                        except Exception:
                            pub_ts = 0
                    collected.append((title_el.text, pub_ts))
            except Exception:
                continue

        rss_state = self.evaluate_headlines(collected, now_utc=now_utc)
        return self._combine_with_calendar(rss_state, now_utc)
