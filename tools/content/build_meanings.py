#!/usr/bin/env python3
"""Builds apps/mobile/assets/meanings/<lang>.json: kanji meanings in the
languages of the app.

Spanish and Portuguese come from KANJIDIC2 (Electronic Dictionary Research and
Development Group, CC BY-SA 4.0). It has no Chinese, Hindi or Arabic, so those
are hand written in tools/content/curated/meanings.json, which also fills the
gaps of the other two. Hand-written entries win.

Usage:  python tools/content/build_meanings.py path/to/kanjidic2.xml.gz
Get the file from http://www.edrdg.org/kanjidic/kanjidic2.xml.gz
"""
import gzip
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ASSETS = ROOT / "apps/mobile/assets"
CURATED = Path(__file__).resolve().parent / "curated" / "meanings.json"
LANGS = ["es", "pt", "zh", "hi", "ar"]
MAX_MEANINGS = 4


def shipped():
    """Every kanji of the app, in level order."""
    return [
        k["kanji"]
        for level in (5, 4, 3, 2, 1)
        for k in json.loads(
            (ASSETS / f"kanji/n{level}.json").read_text(encoding="utf-8"))
    ]


def from_kanjidic(path, wanted):
    found = {"es": {}, "pt": {}}
    with gzip.open(path) as f:
        for _, el in ET.iterparse(f):
            if el.tag != "character":
                continue
            kanji = el.findtext("literal")
            if kanji in wanted:
                for lang, table in found.items():
                    words = [
                        m.text.strip() for m in el.iter("meaning")
                        if m.get("m_lang") == lang and m.text
                    ]
                    words = list(dict.fromkeys(words))[:MAX_MEANINGS]
                    if words:
                        table[kanji] = words
            el.clear()
    return found


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    kanji = shipped()
    found = from_kanjidic(sys.argv[1], set(kanji))
    curated = json.loads(CURATED.read_text(encoding="utf-8"))
    out = ASSETS / "meanings"
    out.mkdir(exist_ok=True)
    for lang in LANGS:
        table = dict(found.get(lang, {}))
        for k, by_lang in curated.items():
            if lang in by_lang:
                table[k] = by_lang[lang]
        ordered = {k: table[k] for k in kanji if k in table}
        (out / f"{lang}.json").write_text(
            json.dumps(ordered, ensure_ascii=False, separators=(",", ":")),
            encoding="utf-8")
        print(f"{lang}: {len(ordered)} of {len(kanji)} kanji")


if __name__ == "__main__":
    main()
