# OWASP WSTG Quick Reference

Condensed from OWASP WSTG v4.2. Use alongside `engagements/<target>/coverage.md`.

## WSTG-INFO — Information Gathering
- WSTG-INFO-01 Search engine discovery
- WSTG-INFO-02 Fingerprint web server
- WSTG-INFO-03 Review webserver metafiles
- WSTG-INFO-04 Enumerate applications
- WSTG-INFO-05 Review webpage content
- WSTG-INFO-06 Identify entry points
- WSTG-INFO-07 Map execution paths
- WSTG-INFO-08 Fingerprint web app framework
- WSTG-INFO-09 Fingerprint web app
- WSTG-INFO-10 Map application architecture

## WSTG-CONF — Configuration
- WSTG-CONF-01 Network infrastructure config
- WSTG-CONF-02 Application platform config
- WSTG-CONF-03 File extensions handling
- WSTG-CONF-04 Backup files
- WSTG-CONF-05 HTTP methods
- WSTG-CONF-06 HTTP headers
- WSTG-CONF-07 HSTS
- WSTG-CONF-08 CORS
- WSTG-CONF-09 File permissions
- WSTG-CONF-10 Subdomain takeover
- WSTG-CONF-11 Cloud storage

## WSTG-IDNT — Identity Management
- WSTG-IDNT-01 Role definitions
- WSTG-IDNT-02 User registration
- WSTG-IDNT-03 Account provisioning
- WSTG-IDNT-04 Account enumeration
- WSTG-IDNT-05 Account policies

## WSTG-ATHN — Authentication
- WSTG-ATHN-01 Credentials over HTTPS
- WSTG-ATHN-02 Default credentials
- WSTG-ATHN-03 Lockout mechanism
- WSTG-ATHN-04 Bypass authentication
- WSTG-ATHN-05 Remember password
- WSTG-ATHN-06 Browser cache
- WSTG-ATHN-07 Password policy
- WSTG-ATHN-08 Security question
- WSTG-ATHN-09 Password change
- WSTG-ATHN-10 MFA

## WSTG-ATHZ — Authorization
- WSTG-ATHZ-01 Directory traversal
- WSTG-ATHZ-02 Bypass authorization
- WSTG-ATHZ-03 Privilege escalation
- WSTG-ATHZ-04 IDOR

## WSTG-SESS — Session Management
- WSTG-SESS-01 Session token
- WSTG-SESS-02 Cookie attributes
- WSTG-SESS-03 Session fixation
- WSTG-SESS-04 Exposed session variables
- WSTG-SESS-05 CSRF
- WSTG-SESS-06 Logout
- WSTG-SESS-07 Session timeout
- WSTG-SESS-08 Session puzzling
- WSTG-SESS-09 Session hijacking
- WSTG-SESS-10 JWT

## WSTG-INPV — Input Validation
- WSTG-INPV-01 Reflected XSS
- WSTG-INPV-02 Stored XSS
- WSTG-INPV-03 HTTP verb tampering
- WSTG-INPV-04 HTTP parameter pollution
- WSTG-INPV-05 SQL injection
- WSTG-INPV-06 LDAP injection
- WSTG-INPV-07 XXE
- WSTG-INPV-08 SSI injection
- WSTG-INPV-09 XPath injection
- WSTG-INPV-10 IMAP/SMTP injection
- WSTG-INPV-11 Code injection
- WSTG-INPV-12 Command injection
- WSTG-INPV-13 Format string
- WSTG-INPV-14 Incubated vulnerabilities
- WSTG-INPV-15 HTTP splitting/smuggling
- WSTG-INPV-16 HTTP inbound request
- WSTG-INPV-17 Host header injection
- WSTG-INPV-18 SSTI
- WSTG-INPV-19 SSRF

## WSTG-ERRH — Error Handling
- WSTG-ERRH-01 Improper error handling
- WSTG-ERRH-02 Stack traces

## WSTG-CRYP — Cryptography
- WSTG-CRYP-01 Weak TLS
- WSTG-CRYP-02 Padding oracle
- WSTG-CRYP-03 Sensitive info in URL
- WSTG-CRYP-04 Weak encryption

## WSTG-BUSL — Business Logic
- WSTG-BUSL-01 Business logic data validation
- WSTG-BUSL-02 Ability to forge requests
- WSTG-BUSL-03 Integrity checks
- WSTG-BUSL-04 Process timing
- WSTG-BUSL-05 Number of times function used
- WSTG-BUSL-06 Circumvent workflows
- WSTG-BUSL-07 Defenses against application misuse
- WSTG-BUSL-08 Upload unexpected file types
- WSTG-BUSL-09 Race conditions
- WSTG-BUSL-10 Payment functionality
