import json
from collections import Counter

with open("data/gita.json", "r", encoding="utf-8") as f:
    data = json.load(f)

verses = data["verses"]

chaplens = Counter(v["chapter"] for v in verses)
print(dict(sorted(chaplens.items())))
print(sum(chaplens.values()))