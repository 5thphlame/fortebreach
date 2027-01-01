# /recon <target>

**Purpose:** Map attack surface. Passive-first.

## Loads
1. `agents/recon-agent.md`
2. `skills/recon.md`
3. `engagements/<target>/scope.md`

## Steps
1. Confirm target in scope.
2. Passive recon: subdomains, cert transparency, Wayback, tech fingerprint.
3. Active recon (in-scope only): ports, endpoints, input vectors, WAF/CDN.
4. Write `tech-stack.md`, seed `coverage.md`.
5. Log every request to `payload-log.md`.
6. Report findings; do not exploit.
