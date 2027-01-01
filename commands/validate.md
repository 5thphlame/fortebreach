# /validate [id]

**Purpose:** Run 6-gate quality filter on UNVALIDATED findings.

## Gates
1. Reproducible PoC?
2. HTTP evidence captured?
3. Impact verified (not theoretical)?
4. Target in scope?
5. Real vulnerability (not informational)?
6. Client can reproduce independently?

## Statuses
- VALIDATED — all 6 pass
- REJECTED — any fail
- NEEDS-WORK — fixable; return to /hunt

Only /validate promotes to VALIDATED.
