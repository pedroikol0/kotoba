"""Shrinks ShipporiMincho to the characters the app can show.

Reads the full fonts from tools/fonts_full/ and writes the subsets to
apps/mobile/assets/fonts/. Run again whenever new Japanese text is added:

    python tools/subset_fonts.py

Needs: pip install fonttools brotli
"""
import glob
import json
import pathlib

from fontTools import subset

root = pathlib.Path(__file__).resolve().parent.parent
mobile = root / "apps" / "mobile"

chars = set()

# Every non-ASCII character in the data and in the source code.
for path in glob.glob(str(mobile / "assets" / "kanji" / "*.json")):
    chars.update(pathlib.Path(path).read_text(encoding="utf-8"))
for path in glob.glob(str(mobile / "lib" / "**" / "*.dart"), recursive=True):
    chars.update(pathlib.Path(path).read_text(encoding="utf-8"))

# The Japanese in the guide, the level exams and the module stories. Only the
# fields written in Japanese or Latin letters: the Chinese, Hindi and Arabic
# texts are shown with the device's own fonts.
for path in glob.glob(str(mobile / "assets" / "exams" / "*.json")):
    chars.update(pathlib.Path(path).read_text(encoding="utf-8"))
chars.update(
    (mobile / "assets" / "modules" / "n5.json").read_text(encoding="utf-8")
)
for word, reading, _ in json.loads(
    (mobile / "assets" / "modules" / "n5_glossary.json").read_text(encoding="utf-8")
):
    chars.update(word + reading)
for topic in json.loads(
    (mobile / "assets" / "guide" / "guide.json").read_text(encoding="utf-8")
):
    chars.update(topic["glyph"])
    for lang in ("en", "pt", "es"):
        chars.update(topic["title"][lang] + topic["body"][lang])
    for example in topic["examples"]:
        chars.update(example["ja"] + example["romaji"])

# Plus whole ranges that cheap and may appear in future data.
ranges = [
    (0x0020, 0x024F),  # Latin, with macrons and accents
    (0x2000, 0x206F),  # general punctuation
    (0x3000, 0x30FF),  # CJK punctuation, hiragana, katakana
    (0xFF00, 0xFFEF),  # full-width forms
]
unicodes = {ord(c) for c in chars}
for lo, hi in ranges:
    unicodes.update(range(lo, hi + 1))

out = mobile / "assets" / "fonts"
for src in sorted((root / "tools" / "fonts_full").glob("ShipporiMincho-*.ttf")):
    opts = subset.Options()
    opts.layout_features = ["*"]
    opts.notdef_outline = True
    opts.name_IDs = ["*"]
    opts.flavor = None
    font = subset.load_font(str(src), opts)
    s = subset.Subsetter(opts)
    s.populate(unicodes=unicodes)
    s.subset(font)
    dest = out / src.name
    subset.save_font(font, str(dest), opts)
    print(f"{src.name}: {src.stat().st_size/1e6:.1f} MB -> {dest.stat().st_size/1e6:.2f} MB")
