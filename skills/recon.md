# Recon Methodology
Passive-first. Scope-check every target.

## Passive
- Subdomain enumeration (CT, passive DNS)
- Wayback URL extraction
- Tech fingerprinting from public sources
- WAF/CDN identification

## Active (in-scope only)
- Port scanning (rate-limited)
- Endpoint discovery (directory/API)
- Input vector mapping
- Header analysis

## Outputs
- `tech-stack.md`, `coverage.md` seeded, `payload-log.md` entries
