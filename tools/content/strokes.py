"""Stroke-order data from KanjiVG (https://kanjivg.tagaini.net).

KanjiVG is (c) Ulrich Apel and contributors, licensed CC BY-SA 3.0.
Each kanji is a small SVG with one <path> per stroke, numbered in writing
order, drawn on a 109x109 canvas. We keep only the path data, in order.
"""
import re, time, urllib.error, urllib.request
from pathlib import Path

CACHE = Path(__file__).resolve().parent / ".cache" / "kanjivg"
URL = "https://raw.githubusercontent.com/KanjiVG/kanjivg/master/kanji/{code}.svg"
_PATH = re.compile(r'<path id="kvg:[0-9a-f]+-s(\d+)"[^>]*?\sd="([^"]+)"')


def _svg(unicode_hex: str) -> str:
    """Raw SVG text for a code point like '65E5' ('' if KanjiVG has none)."""
    code = f"{int(unicode_hex, 16):05x}"
    f = CACHE / f"{code}.svg"
    if f.exists():
        return f.read_text()
    CACHE.mkdir(parents=True, exist_ok=True)
    for attempt in range(4):
        try:
            req = urllib.request.Request(
                URL.format(code=code), headers={"User-Agent": "kotoba-content-builder"})
            with urllib.request.urlopen(req, timeout=30) as r:
                text = r.read().decode("utf-8")
            f.write_text(text)
            return text
        except urllib.error.HTTPError as e:
            if e.code == 404:  # KanjiVG doesn't cover this character
                f.write_text("")
                return ""
            if attempt == 3:
                raise
        except Exception:
            if attempt == 3:
                raise
        time.sleep(1.5 * (attempt + 1))
    return ""


def stroke_paths(unicode_hex: str) -> list[str]:
    """SVG path data for each stroke, in writing order."""
    found = _PATH.findall(_svg(unicode_hex))
    return [d for _, d in sorted(found, key=lambda t: int(t[0]))]
