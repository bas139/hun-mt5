"""Live Breaking News Guard (45-minute Hard Blackout on high-impact macro/crypto headlines)."""

from __future__ import annotations

import email.utils
import re
import time
import urllib.request
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from datetime import datetime, timezone


BREAKING_KEYWORDS_PATTERN = re.compile(
    r"\b("
    r"emergency rate|rate cut|rate hike|fomc|powell|cpi|nonfarm|non-farm|nfp|payroll|"
    r"flash crash|black swan|missile|airstrike|war escalat|nuclear|bank run|bank collapse|"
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


@dataclass(frozen=True)
class NewsGuardState:
    blackout_active: bool
    blackout_until_utc: int
    trigger_headline: str
    recent_headlines: list[str]


class BreakingNewsGuard:
    """Fetches public macro/crypto RSS feeds and enforces a 45-minute breaking-news blackout."""

    def __init__(self, blackout_minutes: int = 45, cache_ttl_sec: int = 90) -> None:
        self.blackout_sec = max(60, int(blackout_minutes) * 60)
        self.cache_ttl_sec = max(15, int(cache_ttl_sec))
        self._last_fetch_ts: float = 0.0
        self._blackout_until: int = 0
        self._trigger_headline: str = ""
        self._recent_headlines: list[str] = []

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

    def poll_live(self, *, allow_network: bool = True) -> NewsGuardState:
        now_mono = time.monotonic()
        now_utc = int(time.time())
        if not allow_network or (now_mono - self._last_fetch_ts) < self.cache_ttl_sec:
            active = now_utc < self._blackout_until
            return NewsGuardState(
                blackout_active=active,
                blackout_until_utc=self._blackout_until if active else 0,
                trigger_headline=self._trigger_headline if active else "",
                recent_headlines=list(self._recent_headlines),
            )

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
                    pub_ts = now_utc
                    if pub_el is not None and pub_el.text:
                        try:
                            dt = email.utils.parsedate_to_datetime(pub_el.text.strip())
                            if dt.tzinfo is None:
                                dt = dt.replace(tzinfo=timezone.utc)
                            pub_ts = int(dt.timestamp())
                        except Exception:
                            pub_ts = now_utc
                    collected.append((title_el.text, pub_ts))
            except Exception:
                continue

        return self.evaluate_headlines(collected, now_utc=now_utc)
