#!/usr/bin/env python3
"""Fail unless every target problem has all 19 declared, nonempty solutions."""
from archive import inventory

languages, problems = inventory()
required = set(languages) - {"mysql", "postgresql", "pandas"}
if len(required) != 19:
    raise SystemExit(f"Expected 19 editor languages, found {len(required)}")
matrix = {p["metadata"]["number"]: p for p in problems}
missing = 0
for n in range(4000, 4129):
    p = matrix.get(n, {"metadata": {}, "files": {}})
    absent = required - (set(p["files"]) & set(p["metadata"].get("languages", {})))
    missing += len(absent)
    if absent:
        print(f"{n}: {', '.join(sorted(absent))}")
print(f"Coverage: {2451-missing}/2451; missing {missing}")
if missing:
    raise SystemExit(1)
print("All 19 languages present for all 129 IDs. File coverage is not judge acceptance.")
