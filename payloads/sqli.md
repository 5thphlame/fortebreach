# SQL Injection Payload Reference
> Log every payload BEFORE sending.
- Detection: `'`, `''`, `' AND '1'='1` vs `' AND '1'='2`, `' AND SLEEP(5)--`
- Sub-classes: Union, blind, time-based, error-based, auth bypass
- References: PayloadsAllTheThings; OWASP WSTG-INPV-05
- Tooling: Manual first. SQLMap only after a manual hit.
