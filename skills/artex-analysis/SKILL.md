# Skill: ARTEX Authorized-Engagement Analysis

**When to use:** Authorized engagements where ARTEX (BaaRai/ARTEX) is in scope — client pentest, signed red-team RoE, or isolated lab you own.

**When NOT:** Never without explicit written authorization.

## Authorization
- Confirm written authorization explicitly covers ARTEX use.
- Confirm egress allowlist matches engagement scope.
- Confirm data-handling terms for proof bundles and captured traffic.

## Platform summary
- Multi-agent autonomous pentest platform (Go + Next.js + PostgreSQL)
- Fork: BaaRai/ARTEX v0.7.3 (AGPL-3.0)

## Engagement steps
1. Deployment hygiene (bind panel internal, rotate token, egress allowlist, audit logging)
2. Proof-bundle replay (run repro.py/repro.sh, record deterministic verdict)
3. AuthMatrix / Stateful Twin (authorized test accounts only)
4. Detection-rule authoring (blue-team deliverable)
5. ATT&CK mapping (T1595, T1588.002, T1190, T1087, T1078, T1552)

## Output
- ATT&CK mapping layer
- Detection rule set (Sentinel/Splunk/Sigma)
- Gap analysis report
