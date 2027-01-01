# /hunt <vuln-class>

**Purpose:** Test one vulnerability class with curated payloads.

## Loads
1. `agents/hunter-agent.md`
2. `skills/hunting/<class>.md`
3. `payloads/<class>.md`

## Steps
1. Confirm class maps to a playbook.
2. For each test vector:
   - Check target against `scope.md`
   - Log payload BEFORE sending
   - Redact credentials
   - Send request, capture evidence
   - Record finding as UNVALIDATED
3. Update `coverage.md`.
4. Report findings; do not promote to VALIDATED.
