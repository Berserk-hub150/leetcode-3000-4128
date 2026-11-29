# LeetCode 3000–4128

A multi-language archive targeting **1,129 problem IDs**, with **1,128 covered** and **5,335 canonical solution files**. All 1,054 covered algorithm problems have C++ implementations; 1028 also have Java. The 74 SQL/database tasks retain their SQL/Pandas implementations.

The 4001–4128 extension adds 127 problems and 536 solution files. Problem **4124** is still pending; 26 new Java variants remain to be added. No placeholder solutions are counted.

The 4000–4128 range targets all 19 editor languages (including legacy Python separately). Native implementations have been added for 10 problems (4000, 4001, 4006, 4030, 4034, 4038, 4061, 4088, 4092, 4120); these additions are not judge-verified. See [language coverage](LANGUAGE_COVERAGE.md) for missing variants.

[Browse all solutions](INDEX.md) · [Exact coverage](COVERAGE.md) ·
[Verification evidence](VERIFICATION.md) · [Contributing](CONTRIBUTING.md)

## What is included

Each `problems/<number>/` directory contains minimal problem metadata, an official
LeetCode link and real implementations. [languages.json](languages.json) defines
the canonical filenames: `cpp.cpp`, `java.java`, `python.py`, `csharp.cs`, and so on.
Full LeetCode problem statements are not mirrored.

Before the 4001–4128 extension, the pre-release additions comprise 134 attributed Java imports and 48 Java
adaptations. The existing C++ collection already covered all 927 algorithm tasks;
two C++ files also received documented correctness/undefined-behavior fixes.

## Verification, without inflated claims

Source identity, grammar parsing, compilation, behavioral tests and LeetCode
judge acceptance are distinct checks. **This archive does not claim that every
file has an authenticated Accepted submission.** See [VERIFICATION.md](VERIFICATION.md)
for the scope and limitations of each check. The previous verification results cover 3000–4000; the new files are not yet judge-verified.

Automatic validation is read-only and checks the documented coverage, canonical names,
generated-document freshness, source integrity and regression tests. Every source
repository is pinned to a full commit SHA in [sources.lock.json](sources.lock.json).
Workflows that modify the archive can run only by manual dispatch on `main`.

Quick structural checks:

```sh
python scripts/validate.py
python scripts/generate_index.py --check
python scripts/report_coverage.py --check
python -m unittest discover -s tests
```

Java additions can be checked with `python scripts/compile_java.py --new-only`.
Run `python scripts/test_java_translations.py` with JDK 17+ and a C++20 compiler
to reproduce deterministic differential tests for all 48 adaptations.

## Multiple licenses — not MIT for everything

Original repository material uses [MIT](LICENSE). Third-party files retain their
own licenses: **doocs-derived code is CC BY-SA 4.0**, while Kamyu, LeetCode-in-Java
and walkccc imports use their respective MIT notices. Java adaptations retain
the license of their identified source, including CC BY-SA for problem 3930.

Read [LICENSE_SCOPE.md](LICENSE_SCOPE.md), [NOTICE.md](NOTICE.md), the complete
texts in [LICENSES](LICENSES/), and adjacent per-language metadata before reuse.
No affiliation with LeetCode or the upstream authors is implied.
