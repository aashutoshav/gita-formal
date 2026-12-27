import json
from collections import defaultdict
from pathlib import Path

DATA_DIR = Path("data")
OUT_PATH = DATA_DIR / "gita.json"
AUTHOR_ID = 19  # Swami Gambirananda (most literal English translation of the Sanskrit verses)


def main() -> None:
    with open(DATA_DIR / "chapters.json", encoding="utf-8") as f:
        chapters = json.load(f)
    with open(DATA_DIR / "verse.json", encoding="utf-8") as f:
        verses = json.load(f)
    with open(DATA_DIR / "translation.json", encoding="utf-8") as f:
        translations = json.load(f)

    # Map chapter_number -> chapter metadata
    chapter_meta = {
        c["chapter_number"]: {
            "name": c.get("name", ""),
            "name_transliterated": c.get("name_transliterated", ""),
            "name_translated": c.get("name_translated", ""),
        }
        for c in chapters
    }

    # Map verse_id -> Swami Gambirananda translation
    trans_by_verse_id = {}
    for t in translations:
        if t.get("author_id") == AUTHOR_ID:
            trans_by_verse_id[t["verse_id"]] = t.get("description", "").strip()

    gita = []
    missing = []
    counts_by_ch = defaultdict(int)

    for v in verses:
        vid = v["id"]
        ch = v["chapter_number"]
        vn = v["verse_number"]
        sanskrit = v.get("text", "").strip()
        translit = v.get("transliteration", "").strip()
        trans = trans_by_verse_id.get(vid, "")

        if not sanskrit or not trans:
            missing.append((ch, vn, vid))

        gita.append(
            {
                "id": vid,
                "chapter": ch,
                "verse": vn,
                "sanskrit": sanskrit,
                "transliteration": translit,
                "translation": trans,
            }
        )
        counts_by_ch[ch] += 1

    gita.sort(key=lambda x: (x["chapter"], x["verse"]))

    output = {
        "metadata": {
            "source": "github.com/gita/gita",
            "translator": "Swami Gambirananda",
            "author_id": AUTHOR_ID,
            "total_verses": len(gita),
            "total_chapters": len(counts_by_ch),
        },
        "chapters": chapter_meta,
        "verses": gita,
    }

    with open(OUT_PATH, "w", encoding="utf-8") as f:
        json.dump(output, f, ensure_ascii=False, indent=2)

    print(f"Wrote {len(gita)} verses across {len(counts_by_ch)} chapters -> {OUT_PATH}")
    if missing:
        print(
            f"WARNING: {len(missing)} verses missing sanskrit/translation: {missing[:10]}"
        )
    else:
        print("OK: All verses have non-empty sanskrit and translation.")

    print("\nPer-chapter counts:")
    for ch in sorted(counts_by_ch):
        print(f"  Ch {ch:2d}: {counts_by_ch[ch]:2d} verses")

    print("\nSample entries:")
    for ch, vn in [(2, 13), (2, 47)]:
        match = next((x for x in gita if x["chapter"] == ch and x["verse"] == vn), None)
        print(f"\n--- BG {ch}.{vn} ---")
        print(json.dumps(match, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
