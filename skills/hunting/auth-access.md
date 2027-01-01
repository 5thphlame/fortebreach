# Hunting: Auth & Access Control

**Classes covered:** IDOR, JWT, OAuth, privilege escalation

**Playbooks:** `payloads/idor.md`, `payloads/jwt.md`, `payloads/oauth.md`

## Preconditions
- `/scope` done
- Two authorized test accounts (low-priv + higher-priv) — **required** for
  IDOR/access-control testing
- Confirmed authorization to test authentication endpoints

## Methodology

### Step 1 — Map authentication flows
- Login (form, API, SSO)
- Registration
- Password reset
- MFA
- Session refresh / token issuance
- Logout

### Step 2 — IDOR (Insecure Direct Object Reference)
1. Identify object identifiers (IDs, UUIDs, filenames).
2. Log in as User A. Capture request for an object.
3. Log in as User B (authorized). Replay the same request.
4. Compare access.
5. **Never test against real user accounts** — only your authorized test accounts.
6. Record horizontal (same-priv) and vertical (higher-priv) findings.

**Probes:**
- Sequential IDs (1, 2, 3)
- UUID harvesting from public sources
- GraphQL node IDs
- HTTP Parameter Pollution (`?id=1&id=2`)

### Step 3 — JWT
1. Decode token (jwt.io or `jwt_tool`).
2. Check algorithm — try `alg:none`.
3. Algorithm confusion — RS256 → HS256 with public key as secret.
4. `kid` injection — path traversal in key ID.
5. Claim tampering — `sub`, `role`, `email`.
6. Expiry / replay — does a revoked token still work?

**Never modify tokens for real users.** Use test accounts only.

### Step 4 — OAuth / OIDC
1. Map flows (authorization code, implicit, PKCE).
2. Redirect-URI bypass — `https://allowed.com.evil.com`,
   `https://allowed.com@evil.com`, path traversal.
3. Missing `state` → CSRF.
4. PKCE downgrade.
5. Token leakage in Referer, logs, fragment.
6. Scope escalation — request broader scopes.

### Step 5 — Privilege escalation
- **Horizontal** — access another user's data
- **Vertical** — gain higher privileges (admin, role change)
- Test with authorized low-priv account → target higher-priv function
- Check role parameters, headers (`X-User-Role`), GraphQL mutations

## Record findings
- Row in `findings.md`, status `UNVALIDATED`
- Evidence: full request/response, both accounts
- Redact all credentials (Rule 7)
- Note impact: what data/action was accessible

## Stop conditions
- No written authorization to test auth → stop (Rule 3)
- Only one test account available → IDOR testing needs two; ask for a second
- Credentials for a real user → never use; ask for test accounts
- Destructive action (delete, role change on production) → ask (Rule 6)

## Common mistakes
- Testing IDOR with only one account (can't confirm)
- Modifying a real user's token or session
- Skipping `alg:none` on JWT
- Not testing `redirect_uri` variants
- Logging raw tokens (redact them)

## References
- OWASP WSTG: WSTG-ATHN-05 (OAuth), WSTG-ATHZ-01 (IDOR),
  WSTG-ATHZ-04 (access control), WSTG-SESS-10 (JWT)
- PayloadsAllTheThings — JWT, OAuth, IDOR
- PortSwigger access control labs
