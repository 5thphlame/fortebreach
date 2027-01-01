# Skill: MITRE ATT&CK Mapping

**When to use:** Map findings or simulation logs to ATT&CK techniques; emit a Navigator layer; identify detection coverage gaps.

**When NOT:** Offensive execution — this is mapping and defensive analysis only.

## Authorization
Read-only analysis of findings already collected. No active testing.

## Steps
1. Read `engagements/<target>/findings.md` and `notes.md`.
2. Identify ATT&CK technique IDs (T1595, T1190, T1078, T1087, T1552, etc.).
3. Write `engagements/<target>/attack-map.json` (Navigator layer format).
4. Identify techniques with no detection rule → gap list.
5. Summarize mapping and gaps for the blue-team deliverable.

## References
- MITRE ATT&CK — https://attack.mitre.org
- ATT&CK Navigator — https://mitre-attack.github.io/attack-navigator/
