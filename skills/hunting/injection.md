# Hunting: Injection
**Classes:** SQLi, NoSQLi, CMDi, SSTI, XXE

## Methodology
1. Identify input vectors (params, headers, body, cookies).
2. Test each vector with baseline probes from `payloads/<class>.md`.
3. Log each payload BEFORE sending.
4. Capture HTTP evidence for any anomaly.
5. Record findings as UNVALIDATED.
6. Update `coverage.md`.
