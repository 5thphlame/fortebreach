# Hunting: Business Logic
**Classes:** race conditions, workflow bypass, logic flaws

## Methodology
1. Map business workflows.
2. Test for TOCTOU, coupon reuse, rate-limit bypass, double-spend.
3. Use parallel requests with timing analysis.
4. Record findings as UNVALIDATED.

## Rules
- Destructive tests require explicit approval.
