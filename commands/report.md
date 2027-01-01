# /report [--full]

**Purpose:** Generate deliverable from VALIDATED findings only.

## Steps
1. Filter findings to VALIDATED. If none, stop.
2. Generate markdown: exec summary, scope, methodology, findings, coverage.
3. Redact credentials.
4. If --full, convert to PDF via `tools/md2pdf.py`.
5. Write to `engagements/<target>/report.md` (.pdf).
