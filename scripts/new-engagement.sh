#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-}"
[ -n "$TARGET" ] || { echo "Usage: $0 <target>" >&2; exit 1; }
SAFE=$(echo "$TARGET" | sed 's|https\?://||; s|/|_|g; s|[^a-zA-Z0-9._-]|_|g')
DIR="engagements/${SAFE}"
[ -d "$DIR" ] && { echo "Already exists: $DIR"; exit 1; }
mkdir -p "$DIR"
DATE=$(date +%Y-%m-%d)

cat > "$DIR/scope.md" <<SCOPE
# Scope: ${TARGET}

- Authorized by: <name / role>
- Authorization date: ${DATE}
- Time window: <start> → <end>
- Constraints: <rate limits, hours, destructive policy>

## In scope
- ${TARGET}

## Out of scope
- <domains/paths>

> Confirm written authorization before running any active command.
SCOPE

cat > "$DIR/findings.md" <<FIND
# Findings: ${TARGET}

| ID | Title | Class | Severity | Status | Evidence | Notes |
|---|---|---|---|---|---|---|
| — | — | — | — | — | — | — |
FIND

cat > "$DIR/payload-log.md" <<PL
# Payload Log: ${TARGET}

> Log every payload BEFORE reading response. Redact credentials.

| Timestamp | Command | Target | Payload (redacted) | Response |
|---|---|---|---|---|
PL

cat > "$DIR/coverage.md" <<COV
# Coverage: ${TARGET}

| WSTG ID | Test | Status |
|---|---|---|
| WSTG-INFO-01 | Search engine discovery | ⬜ |
| WSTG-INFO-02 | Fingerprint web server | ⬜ |
| WSTG-CONF-01 | Network infra config | ⬜ |
| WSTG-INPV-01 | Reflected XSS | ⬜ |
| WSTG-INPV-05 | SQL injection | ⬜ |
| WSTG-ATHZ-01 | Directory traversal | ⬜ |
| WSTG-ATHZ-04 | IDOR | ⬜ |
COV

cat > "$DIR/tech-stack.md" <<TS
# Tech Stack: ${TARGET}

| Component | Value | Source |
|---|---|---|
| Server | | |
| Framework | | |
| JS libs | | |
| Database | | |
| CDN/WAF | | |
| Auth | | |
TS

cat > "$DIR/notes.md" <<NOTES
# Notes: ${TARGET}

## Observations
-

## Hypotheses
-

## Revisit list
-
NOTES

echo "Engagement created: $DIR"
echo "Next: edit scope.md, confirm authorization, then /recon ${TARGET}"
