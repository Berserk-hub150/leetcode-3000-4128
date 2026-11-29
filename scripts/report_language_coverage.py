#!/usr/bin/env python3
"""Regenerate the per-problem 19-language coverage matrix for IDs 4000–4128."""
import argparse
from archive import ROOT, inventory

def render():
    languages, problems = inventory()
    target = [k for k in languages if k not in ("mysql", "postgresql", "pandas")]
    matrix = {p["metadata"]["number"]: p["files"] for p in problems if 4000 <= p["metadata"]["number"] <= 4128}
    lines = ["# Language coverage: 4000–4128", "",
             "Target: all 19 LeetCode editor languages. `python` denotes Python 3; `python2` denotes legacy Python. A check mark means a file exists, not judge acceptance.", "",
             "| Language | Implemented | Target |", "|---|---:|---:|"]
    for k in target:
        lines.append(f"| {k} | {sum(k in files for files in matrix.values())} | 129 |")
    lines += ["", "| Problem | Languages | Missing |", "|---:|---:|---|"]
    for n in range(4000, 4129):
        files = matrix.get(n, {})
        missing = [k for k in target if k not in files]
        lines.append(f"| {n} | {len(target)-len(missing)}/19 | {', '.join(missing) or 'None'} |")
    return "\n".join(lines) + "\n"

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    path = ROOT / "LANGUAGE_COVERAGE.md"
    content = render()
    if args.check:
        if path.read_text(encoding="utf-8") != content:
            raise SystemExit("LANGUAGE_COVERAGE.md is stale")
    else:
        path.write_text(content, encoding="utf-8")
