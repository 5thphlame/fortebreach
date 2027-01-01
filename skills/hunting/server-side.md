# Hunting: Server-Side
**Classes:** SSRF, path traversal, file upload, deserialization

## Methodology
1. Identify server-side input vectors.
2. Test with baseline probes from `payloads/`.
3. Capture OOB callbacks (listener within scope).
4. Record findings as UNVALIDATED.
