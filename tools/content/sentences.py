"""Example sentences from Tatoeba (https://tatoeba.org).

Sentences are (c) Tatoeba contributors, CC BY 2.0 FR. Each one is stored with
its Tatoeba id so it can be linked back to its page and author.

Input (downloaded once into .cache/tatoeba/, see docs/engineering/DATA_SOURCES.md):
  jpn_sentences.tsv        id <tab> jpn <tab> text
  jpn-eng_links.tsv        jpn id <tab> eng id
  eng_sentences.tsv        id <tab> eng <tab> text
  jpn_transcriptions.tsv   id <tab> jpn <tab> Hrkt <tab> user <tab> furigana

Picking rule, per kanji: prefer sentences a learner at that level can read
(no kanji harder than the target's level, none outside our N5-N1 set), that
use one of the kanji's common words, of a comfortable length, and that are not
yet another "Tom" sentence.
"""
import re
from pathlib import Path

DIR = Path(__file__).resolve().parent / ".cache" / "tatoeba"
RANK = {"N5": 1, "N4": 2, "N3": 3, "N2": 4, "N1": 5}
UNKNOWN_RANK = 9
KANJI = re.compile(r"[一-鿿]")
BRACKET = re.compile(r"\[([^\]]+)\]")
NAMES = ("トム", "メアリー", "ジョン")

_data = None  # lazily loaded


def _tsv(name):
    with open(DIR / name, encoding="utf-8") as f:
        for line in f:
            yield line.rstrip("\n").split("\t")


def _plain_reading(furigana: str) -> str:
    """'[俺|おれ]が[場所|ば|しょ]' -> 'おれがばしょ'."""
    return BRACKET.sub(lambda m: "".join(m.group(1).split("|")[1:]), furigana)


def _base_text(furigana: str) -> str:
    """'[俺|おれ]が' -> '俺が' (to check it matches the sentence)."""
    return BRACKET.sub(lambda m: m.group(1).split("|")[0], furigana)


def _load():
    global _data
    if _data is not None:
        return _data
    jpn = {int(i): t for i, _, t in _tsv("jpn_sentences.tsv")}

    links = {}
    for j, e in _tsv("jpn-eng_links.tsv"):
        links.setdefault(int(j), []).append(int(e))
    needed_eng = {e for j, es in links.items() if int(j) in jpn for e in es}
    eng = {}
    for i, _, t in _tsv("eng_sentences.tsv"):
        if int(i) in needed_eng:
            eng[int(i)] = t

    furi = {}
    for row in _tsv("jpn_transcriptions.tsv"):
        if len(row) >= 5 and row[2] == "Hrkt":
            sid = int(row[0])
            if sid in jpn and sid not in furi and _base_text(row[4]) == jpn[sid]:
                furi[sid] = row[4]

    index = {}  # kanji -> [sentence id]
    for sid, text in jpn.items():
        if sid in furi and any(e in eng for e in links.get(sid, [])):
            for ch in set(KANJI.findall(text)):
                index.setdefault(ch, []).append(sid)
    _data = (jpn, links, eng, furi, index)
    return _data


def _score(text, target_rank, level_of, words):
    kanji = KANJI.findall(text)
    harder = sum(1 for c in kanji if RANK.get(level_of.get(c), UNKNOWN_RANK) > target_rank)
    n = len(text)
    score = -50 * harder
    score -= 2 * max(0, n - 18) + max(0, 8 - n)
    score += 8 if any(w in text for w in words) else 0
    score -= 6 * sum(text.count(name) for name in NAMES)
    score += 2 if text.endswith("。") else 0
    return score, harder


def pick(kanji, level, level_of, words, count=3):
    """Up to `count` example sentences for one kanji."""
    jpn, links, eng, furi, index = _load()
    target = RANK[level]
    scored = []
    for sid in index.get(kanji, []):
        text = jpn[sid]
        if not (6 <= len(text) <= 40) or re.search(r"[A-Za-z0-9０-９]", text):
            continue
        s, harder = _score(text, target, level_of, words)
        if harder == 0:  # only sentences readable at this level
            scored.append((s, sid))
    scored.sort(key=lambda t: (-t[0], t[1]))

    out, seen = [], set()
    for _, sid in scored:
        text = jpn[sid]
        if text[:6] in seen:  # avoid near-duplicates
            continue
        seen.add(text[:6])
        translation = next(eng[e] for e in links[sid] if e in eng)
        out.append({
            "id": sid,
            "japanese": text,
            "reading": _plain_reading(furi[sid]),
            "furigana": furi[sid],
            "translation": translation,
        })
        if len(out) == count:
            break
    return out
