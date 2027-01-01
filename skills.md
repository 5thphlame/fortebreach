# skills.md

> Skill inventory for **authorized** security testing only. Each skill is
> mapped to training repositories and a verification method.

## 1. Core Penetration Testing

### 1.1 Reconnaissance

| Skill | Capability | Resources |
|---|---|---|
| Passive recon | Subdomain enum, ASN lookup, CT logs | `amass`, `subfinder`, `assetfinder` |
| Active recon | Port scan, fingerprint, tech stack | `nmap`, `httpx`, `whatweb`, `nuclei` |
| Historical mining | Wayback URLs, params | `waybackurls`, `gau`, `unfurl` |
| Directory discovery | Dir bruteforce, API endpoints | `ffuf`, `dirsearch`, SecLists |

**Verify:** full chain from ASN → live hosts → tech stack → hidden endpoints on an authorized target.

### 1.2 Vulnerability Discovery

| Skill | Capability | Resources |
|---|---|---|
| Web vuln testing | XSS, SQLi, SSRF, XXE, file upload | `PayloadsAllTheThings`, `OWASP/wstg` |
| Param mining | Reflection, DOM XSS | `ParamSpider`, `Gxss`, `dalfox` |
| API testing | REST/GraphQL enum, auth bypass | `ffuf` + api-endpoints |
| Business logic | IDOR, race, OAuth | `KathanP19/HowToHunt` |
| Validation & PoC | Distinguish real vs FP | Beyond Nessus/Qualys output |

**Verify:** 3 lab exercises per OWASP Top 10 category, with writeups.

### 1.3 Reporting

| Skill | Capability |
|---|---|
| Technical report | Vulnerability, steps, impact rating |
| Executive summary | Business risk language |
| Remediation | Actionable fixes |

---

## 2. Bug Bounty

| Skill | Resources |
|---|---|
| Per-class methodology | `KathanP19/HowToHunt` |
| Bypass references | `daffainfo/AllAboutBugBounty` |
| Recon recipes | `KingOfBugbounty/KingOfBugBountyTips` |
| Beginner path | `nahamsec/Resources-for-Beginner-Bug-Bounty-Hunters` |
| Real-time scope | `arkadiyt/bounty-targets-data` |
| Writeups | `devanshbatham/Awesome-Bugbounty-Writeups` |
| Mobile cases | `B3nac/Android-Reports-and-Resources` |
| Tool directories | `vavkamil/awesome-bugbounty-tools` |
| OSINT engines | `edoardottt/awesome-hacker-search-engines` |
| Dorks | `cipher387/Dorks-collections-list` |
| Key validation | `streaak/keyhacks` |

**Verify:** 5 in-scope program submissions, 1 confirmed.

---

## 3. MITRE ATT&CK

### 3.1 Framework Knowledge
- Matrix structure (Enterprise / Cloud / Mobile / ICS)
- Tactic taxonomy (14 Enterprise tactics)
- Technique lookup by ID, name, platform
- Attack paths across tactics

### 3.2 Attack Simulation
- **MITRE Caldera** (Training plugin)
- Atomic Red Team
- Emulation plans (`adversary_emulation_library`)
- C2: Sandcat, Manx

### 3.3 Defense & Detection
- Coverage mapping (rules → ATT&CK)
- Gap identification
- Threat hunting (by tactic/technique)
- Incident mapping
- Mitigation lookup

**Verify:** one Caldera simulation + Navigator coverage layer.

---

## 4. GitHub Training Repositories

### 4.1 Methodology
- `KathanP19/HowToHunt`
- `HolyBugx/HolyTips`
- `daffainfo/AllAboutBugBounty`
- `OWASP/wstg`
- `0xRadi/OWASP-Web-Checklist`

### 4.2 Reports & Writeups
- `devanshbatham/Awesome-Bugbounty-Writeups`
- `ngalongc/bug-bounty-reference`
- `B3nac/Android-Reports-and-Resources`
- `arkadiyt/bounty-targets-data`

### 4.3 Tools & Resources
- `vavkamil/awesome-bugbounty-tools`
- `hahwul/WebHackersWeapons`
- `edoardottt/awesome-hacker-search-engines`
- `swisskyrepo/PayloadsAllTheThings`
- `enaqx/awesome-pentest`
- `joe-shenouda/awesome-cyber-skills`

### 4.4 ATT&CK & Defense
- `mitre/caldera`
- `huddaannaa/Living-Threat`
- `mitre-attack-mcp-server`

### 4.5 General
- `Hack-with-Github/Awesome-Hacking`
- `carpedm20/awesome-hacking`
- `apsdehal/awesome-ctf`

---

## 5. Competency Verification Roadmap

| Stage | Goal | Verification |
|---|---|---|
| Foundation | OWASP WSTG labs | Per-item checklist + screenshots |
| Recon | Full chain on 3 scopes | Subdomains, hosts, tech, endpoints |
| Vulnerabilities | 3 PoCs per Top 10 category | Writeups + impact |
| Bug Bounty | 5 reports | 1 confirmed |
| ATT&CK Red | Caldera simulation | Navigator layer + logs |
| ATT&CK Defense | Map to detection rules | Coverage matrix + gaps |
| Reporting | Dual-version reports | Peer review |
| ARTEX | Authorized engagement | Proof replay + rules + gap analysis |

---

## 6. ARTEX — Authorized Engagement Track

> Authorized-engagement tool only. Written permission required.

### 6.1 Overview
- Multi-agent autonomous pentest platform (Go + Next.js + PostgreSQL)
- Fork: `BaaRai/ARTEX` v0.7.3 (AGPL-3.0)

### 6.2 Skills

| Skill | Capability |
|---|---|
| Architecture | Planner → Workers → Verifiers; two linked graphs |
| Proof bundles | Replayable JSON/ZIP; deterministic Go verifiers |
| Traffic evidence | MITM proxy :8788, HAR, interception |
| AuthMatrix | Multi-account replay, Stateful Twin |
| Attack surface | AD, Cloud, K8s, source, binary, Android APK |
| Isolation | Docker/K8s workers, Landlock, egress allowlist |
| Threat intel | Deployment vectors, TTP tracking |

### 6.3 ATT&CK Mapping
- T1595 Active Scanning
- T1588.002 Obtain Capabilities: Tool
- T1190 Exploit Public-Facing Application
- T1087 Account Discovery
- T1078 Valid Accounts
- T1552 Unsecured Credentials

### 6.4 Detection & Defense
- Detection signals: high-freq scan, anomalous SP sign-ins, port 8787
- Fork tracking: quarterly comparison
- Countermeasures: restrict exposure, MFA, monitor service accounts
- IR playbook: identify exposed consoles, contain egress, analyze proof bundles

### 6.5 Resources
- `BaaRai/ARTEX` (GitHub)
- CERT-EU analysis
- FBI FLASH alert (Nov 13, 2026)
- Upwind technical breakdown
- MITRE ATT&CK Navigator

---

## Progress Summary

| Section | Total Skills | Completed | Last Updated |
|---|---|---|---|
| 1. Core Pentest | 12 | 0 | 2027-01-01 |
| 2. Bug Bounty | 11 | 0 | 2027-01-01 |
| 3. ATT&CK | 13 | 0 | 2027-01-01 |
| 6. ARTEX | 7 | 0 | 2027-01-01 |
