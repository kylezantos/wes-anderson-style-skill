# Wes Anderson Skill - Smoke Test Report

**Date:** 2026-02-14
**Scope:** Contract validation + scenario readiness for `/wes-anderson`
**Result:** PASS

## Automated Structural/Contract Tests

- Command: `./scripts/smoke-test.sh`
- Result: `54 passed, 0 failed`

## 9-Case Scenario Matrix

1. **Single film, all axes, brief mode**
- Input: `/wes-anderson grand budapest brief`
- Expected: Structured brief written to `.wes-anderson/brief.md` with all required sections.
- Contract status: PASS

2. **Single film, color axis only**
- Input: `/wes-anderson moonrise color brief`
- Expected: Color-focused brief and dissonance advisory for partial axis.
- Contract status: PASS

3. **Two-film blend, all axes**
- Input: `/wes-anderson grand budapest + moonrise 70/30 brief`
- Expected: Two-film blend with per-axis rules and primary precedence.
- Contract status: PASS

4. **Meta-style (no specific film)**
- Input: `/wes-anderson wes anderson dna brief`
- Expected: Meta references loaded (`references/meta/*`) plus synthesis guidance.
- Contract status: PASS

5. **Apply mode on Tailwind project**
- Input: `/wes-anderson apply`
- Expected: Tailwind detection via `tailwind.config.*` and theme/token patch guidance.
- Contract status: PASS

6. **Apply mode on CSS project**
- Input: `/wes-anderson apply`
- Expected: CSS custom property flow via `.css` detection and `:root` token output.
- Contract status: PASS

7. **Audit mode output shape**
- Input: `/wes-anderson audit`
- Expected: Structured diff brief with current state, gap table by axis, prioritized recommendations.
- Contract status: PASS

8. **No arguments interactive flow**
- Input: `/wes-anderson`
- Expected: Interactive film selection -> axis selection -> mode resolution; default mode `brief`.
- Contract status: PASS

9. **Apply without existing brief**
- Input: `/wes-anderson apply` with missing `.wes-anderson/brief.md`
- Expected: Auto-generate inline brief, request approval, then continue.
- Contract status: PASS

## Notes

- This report validates skill contract readiness and reference completeness.
- Runtime behavior still depends on host model invocation, but all required workflow and routing logic is present in `SKILL.md` and backing references.
