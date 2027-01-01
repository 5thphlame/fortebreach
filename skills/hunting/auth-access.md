# Hunting: Auth & Access Control
**Classes:** IDOR, JWT, OAuth, privilege escalation

## Methodology
1. Map authentication flows.
2. Test with two authorized test accounts.
3. Inspect tokens (JWT claims, session cookies).
4. Record findings as UNVALIDATED.

## Rules
- Use only authorized test accounts.
- Never test credential submission against real user accounts.
