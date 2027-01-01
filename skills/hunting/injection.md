# Hunting: Injection

**Classes covered:** SQLi, NoSQLi, CMDi, SSTI, XXE

**Playbooks:** `payloads/sqli.md`, `payloads/nosqli.md`, `payloads/cmdi.md`,
`payloads/ssti.md`, `payloads/xxe.md`

## Preconditions
- `/scope` done — target in `scope.md`
- `/recon` recommended — input vectors mapped in `tech-stack.md`
- `payload-log.md` open for logging

## Methodology

### Step 1 — Enumerate input vectors
- URL query parameters
- POST body (form, JSON, XML)
- Headers (`User-Agent`, `Referer`, `X-Forwarded-For`)
- Cookies
- Path segments
- File upload content / filenames

### Step 2 — Fingerprint the backend
- Error messages → DB/framework hints
- Response timing → time-based probes
- Status codes → boolean differentials
- Tech stack from `/recon` → `tech-stack.md`

### Step 3 — Probe each vector
For each vector, one class at a time:
1. **Confirm the vector reaches a backend** — baseline request, note response.
2. **Send detection probe** from `payloads/<class>.md`.
3. **Log the payload BEFORE reading the response** (Rule 4).
4. **Compare** — status, length, timing, error text.
5. **Escalate** — if differential, send confirmation probes.
6. **Capture evidence** — full request + response, save to `findings.md`.

### Step 4 — Per-class quick reference
| Class | First probe | Confirm with |
|---|---|---|
| SQLi | `'` | `' AND '1'='2` differential, then `SLEEP` |
| NoSQLi | `{"$ne": null}` | `$regex` blind, `$where` |
| CMDi | `; id` | time-based `; sleep 5` |
| SSTI | `{{7*7}}` | `{{7*'7'}}` → 49 vs 7777777 |
| XXE | external entity in XML | OOB callback via DTD |

### Step 5 — Record findings
- Add row to `findings.md` with status `UNVALIDATED`
- Save full request/response evidence
- Note the vector, payload, and observed behavior
- Update `coverage.md` with WSTG ID tested

## Stop conditions
- Target out of scope → stop (Rule 2)
- Destructive payload (DROP, DELETE, writes) → ask first (Rule 6)
- Rate limit reached → stop and report
- Uncertain scope → ask (Rule 5)

## Common mistakes
- Sending SQLMap before confirming a manual hit
- Not logging before reading the response
- Testing only GET parameters, skipping JSON/headers
- Ignoring timing differentials (blind injection)
- Skipping the baseline request

## References
- OWASP WSTG: WSTG-INPV-05 (SQLi), WSTG-INPV-11 (deserialization),
  WSTG-INPV-12 (CMDi), WSTG-INPV-18 (SSTI), WSTG-INPV-07 (XXE)
- PayloadsAllTheThings — Injection section
