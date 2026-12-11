#!/usr/bin/env python3
"""Builds apps/mobile/assets/kanji/n*.json from kanjiapi.dev.

kanjiapi.dev serves KANJIDIC2 (kanji) and JMdict (words), both published by
the Electronic Dictionary Research and Development Group under CC BY-SA 4.0.
We call the API once, at build time, and ship the result inside the app, so
the app itself never needs a server.

Usage:  python3 tools/content/build_kanji.py [N5 N4 ...]
Responses are cached in tools/content/.cache so re-runs are instant.
Stroke order comes from KanjiVG (see strokes.py), embedded as "stroke_paths".
Example sentences come from Tatoeba (see sentences.py), embedded as "examples".
Hand-written entries in tools/content/curated/<level>.json win over
generated data for: examples, mnemonic, radical, words.
"""
import json, re, sys, time, urllib.parse, urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import sentences, strokes

ROOT = Path(__file__).resolve().parents[2]
CACHE = Path(__file__).resolve().parent / ".cache"
CURATED = Path(__file__).resolve().parent / "curated"
OUT = ROOT / "apps/mobile/assets/kanji"
API = "https://kanjiapi.dev/v1"
LEVELS = {"N5": 5, "N4": 4, "N3": 3, "N2": 2, "N1": 1}
MAX_WORDS = 5
MAX_MEANINGS = 4

PRIORITY_POINTS = {"news1": 3, "ichi1": 3, "spec1": 3, "gai1": 2,
                   "news2": 1, "ichi2": 1, "spec2": 1, "gai2": 1}


def fetch(path: str):
    """GET API+path as JSON, cached on disk."""
    CACHE.mkdir(parents=True, exist_ok=True)
    # Cache key: ASCII as-is, everything else as its hex code point, so two
    # different kanji can never share a cache file.
    key = "".join(c if re.fullmatch(r"[0-9A-Za-z.-]", c) else f"_{ord(c):x}_" for c in path)
    f = CACHE / (key + ".json")
    if f.exists():
        return json.loads(f.read_text())
    url = API + urllib.parse.quote(path, safe="/-")
    for attempt in range(4):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "kotoba-content-builder"})
            with urllib.request.urlopen(req, timeout=30) as r:
                data = json.loads(r.read())
            f.write_text(json.dumps(data, ensure_ascii=False))
            return data
        except Exception as e:  # network hiccup / rate limit: back off and retry
            if attempt == 3:
                raise RuntimeError(f"{url}: {e}")
            time.sleep(1.5 * (attempt + 1))


_LEVEL_OF = None


def level_of():
    """kanji -> 'N5'..'N1' for every kanji we ship."""
    global _LEVEL_OF
    if _LEVEL_OF is None:
        _LEVEL_OF = {c: lv for lv, n in LEVELS.items() for c in fetch(f"/kanji/jlpt-{n}")}
    return _LEVEL_OF


def kata_to_hira(s: str) -> str:
    return "".join(chr(ord(c) - 0x60) if "ァ" <= c <= "ヶ" else c for c in s)


def word_score(entry, kanji):
    """Higher = more common. Only variants that really contain the kanji count."""
    best = None
    for v in entry["variants"]:
        w = v["written"]
        if kanji not in w or re.search(r"[０-９]", w):
            continue
        pts = sum(PRIORITY_POINTS.get(p, 0) for p in v["priorities"])
        for p in v["priorities"]:
            m = re.fullmatch(r"nf(\d+)", p)
            if m:
                pts += (50 - int(m.group(1))) / 10  # nf01 = most frequent
        pts -= 0.2 * len(w)  # prefer short words on ties
        if best is None or pts > best[0]:
            best = (pts, v)
    return best


def pick_words(kanji):
    scored = []
    for e in fetch(f"/words/{kanji}"):
        s = word_score(e, kanji)
        # skip words with no frequency evidence at all (mostly rare/obscure)
        if s and any(p in PRIORITY_POINTS or p.startswith("nf") for p in s[1]["priorities"]):
            glosses = e["meanings"][0]["glosses"][:2]
            scored.append((s[0], s[1]["written"], s[1]["pronounced"], "; ".join(glosses)))
    scored.sort(key=lambda t: -t[0])
    seen, words = set(), []
    for _, written, reading, meaning in scored:
        if written in seen:
            continue
        seen.add(written)
        words.append({"word": written, "reading": reading, "meaning": meaning})
        if len(words) == MAX_WORDS:
            break
    return words


def build_entry(kanji, level, curated):
    k = fetch(f"/kanji/{kanji}")
    on = k["on_readings"]
    kun = k["kun_readings"]
    main = kata_to_hira(on[0]) if on else (re.split(r"[.-]", kun[0])[0] if kun else "")
    cur = curated.get(kanji, {})
    words = cur.get("words") or pick_words(kanji)
    return {
        "kanji": kanji,
        "main_reading": cur.get("main_reading") or main,
        "meanings": k["meanings"][:MAX_MEANINGS] or cur.get("meanings", []),
        "onyomi": on,
        "kunyomi": kun,
        "radical": cur.get("radical", ""),
        "strokes": k["stroke_count"],
        "jlpt": level,
        "grade": k.get("grade"),
        "freq": k.get("freq_mainichi_shinbun"),
        "unicode": k["unicode"],
        "stroke_paths": strokes.stroke_paths(k["unicode"]),
        "words": words,
        "examples": cur.get("examples")
        or sentences.pick(kanji, level, level_of(), [w["word"] for w in words]),
        **({"mnemonic": cur["mnemonic"]} if cur.get("mnemonic") else {}),
    }


def build_level(level):
    chars = fetch(f"/kanji/jlpt-{LEVELS[level]}")
    cf = CURATED / f"{level.lower()}.json"
    curated = {e["kanji"]: e for e in json.loads(cf.read_text())} if cf.exists() else {}
    with ThreadPoolExecutor(max_workers=6) as pool:
        entries = list(pool.map(lambda c: build_entry(c, level, curated), chars))
    # teach the most frequent kanji first; unknown frequency goes last
    entries.sort(key=lambda e: (e["freq"] is None, e["freq"] or 0))
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / f"{level.lower()}.json").write_text(
        json.dumps(entries, ensure_ascii=False, indent=1) + "\n")
    no_words = sum(1 for e in entries if not e["words"])
    no_strokes = sum(1 for e in entries if not e["stroke_paths"])
    no_examples = sum(1 for e in entries if not e["examples"])
    bad = sum(1 for e in entries
              if e["stroke_paths"] and len(e["stroke_paths"]) != e["strokes"])
    print(f"{level}: {len(entries)} kanji, {no_words} without words, "
          f"{no_strokes} without stroke data, {bad} stroke-count mismatches, "
          f"{no_examples} without examples, "
          f"{sum(1 for e in entries if e['kanji'] in curated)} curated merged", flush=True)


if __name__ == "__main__":
    for lv in (sys.argv[1:] or list(LEVELS)):
        build_level(lv.upper())
