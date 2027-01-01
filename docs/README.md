
docs/
Quick reference sheets.

File	Covers
wstg-quickref.md	OWASP WSTG v4.2 test IDs
attck-quickref.md	MITRE ATT&CK tactics + web-relevant techniques
EOF	
git add docs/
git commit -m "docs: add wstg and attck quick reference sheets"
git push
echo "Batch 4 pushed."

── BATCH 5: provenance + README docs link ───────────────────────────────
cat > PROVENANCE.md <<'EOF'

Provenance
Record of third-party components referenced or bundled. Never strip upstream
attribution. Re-review on every sync.

Bundled skill packages
Component	Source	Version	License	Notes
artex-analysis (methodology only)	BaaRai/ARTEX	v0.7.3	AGPL-3.0	Methodology notes only — no ARTEX code vendored. ARTEX used only under written authorization.
mitre-attack-mapping	Original to this repo	—	MIT	References MITRE ATT&CK (© The MITRE Corporation).
External references (not bundled)
MITRE ATT&CK — https://attack.mitre.org

OWASP WSTG — https://owasp.org/www-project-web-security-testing-guide/

PayloadsAllTheThings — https://github.com/swisskyrepo/PayloadsAllTheThings

MITRE Caldera — https://github.com/mitre/caldera

ATT&CK Navigator — https://mitre-attack.github.io/attack-navigator/

Security scan note
This repository contains methodology, payload references, and quick reference
sheets only. No executable third-party code is bundled. Review any tool before
running it.

The artex-analysis skill package references BaaRai/ARTEX for authorized
engagement use. It contains no ARTEX code. If you choose to deploy ARTEX,
review its SECURITY.md and follow its authorized-use terms — written
permission required.

License
Repository content © 2027 Prince Amah, licensed under MIT (see LICENSE).
Referenced upstream projects retain their own licenses.
