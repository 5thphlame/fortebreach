# Provenance

Record of third-party components referenced or bundled in this repository.
Never strip upstream attribution. Re-review on every sync.

## Bundled skill packages

| Component | Source | Version | License | Notes |
|---|---|---|---|---|
| `artex-analysis` (methodology only) | `BaaRai/ARTEX` (GitHub) | v0.7.3 | AGPL-3.0 | Methodology notes only — no ARTEX code vendored. ARTEX used only under written authorization. |
| `mitre-attack-mapping` | Original to this repo | — | MIT | References MITRE ATT&CK® (© The MITRE Corporation). ATT&CK is a registered trademark of The MITRE Corporation. |

## External references (not bundled)

- MITRE ATT&CK — https://attack.mitre.org
- OWASP WSTG — https://owasp.org/www-project-web-security-testing-guide/
- PayloadsAllTheThings — https://github.com/swisskyrepo/PayloadsAllTheThings
- MITRE Caldera — https://github.com/mitre/caldera
- ATT&CK Navigator — https://mitre-attack.github.io/attack-navigator/

## Security scan note

This repository contains methodology, payload **references**, and quick
reference sheets only. No executable third-party code is bundled. Review any
tool before running it.

The `artex-analysis` skill package references `BaaRai/ARTEX` for authorized
engagement use. It contains **no ARTEX code**. If you choose to deploy ARTEX,
review its `SECURITY.md` and follow its authorized-use terms — written
permission required.

## License

Repository content © 2027 Prince Amah, licensed under MIT (see `LICENSE`).
Referenced upstream projects retain their own licenses.
