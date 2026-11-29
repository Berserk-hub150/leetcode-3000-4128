# Completing 4000–4128 in 19 languages

The requested target is 129 problems × 19 languages = 2,451 nonempty, native solutions. The Python and Python3 editor entries are distinct. See [LANGUAGE_COVERAGE.md](LANGUAGE_COVERAGE.md) for the actual inventory; no missing solution is counted as complete.

## Reproduce JavaScript conversions

Install Node.js and Python, then run from the repository root:

```sh
npm install --no-save --no-package-lock --ignore-scripts typescript@5.9.3
node scripts/import_javascript_variants.cjs
node scripts/import_javascript_variants.cjs --write
python scripts/validate.py
python scripts/report_language_coverage.py --check
```

The first invocation is read-only. The second uses the official compiler to erase TypeScript types and generate standalone JavaScript, preserving existing solutions and provenance. It checks syntax, not LeetCode acceptance. Review and test generated solutions before publishing. Refresh the README counts if additional files are committed.

Other missing variants require a native implementation matching the official editor signature, correct integer precision and complexity bounds, and behavioral testing. No placeholder, foreign-language wrapper, or unverified submission is counted as judge-accepted.

## Completion gate

```sh
python scripts/require_full_language_coverage.py
```

This returns a nonzero exit code until all 2,451 requested implementations exist. The gate is deliberately separate from structural validation, so it remains clear when coverage is incomplete.
