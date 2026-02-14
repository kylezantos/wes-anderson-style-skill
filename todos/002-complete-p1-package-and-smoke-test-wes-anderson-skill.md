---
status: complete
priority: p1
issue_id: "002"
tags: [skill, packaging, testing]
dependencies: ["001"]
---

## Problem Statement
Package the implemented `wes-anderson` skill into the local Codex skills directory and verify behavior through structured smoke tests.

## Findings
- Skill implementation exists in workspace root with full `references/` corpus.
- Destination skill path `/Users/kylezantos/.codex/skills/wes-anderson` does not yet exist.

## Proposed Solutions
- Create repeatable smoke test script to validate file coverage and required behavior contracts.
- Run smoke tests, then install by copying the skill package to the Codex skills directory.
- Produce a testing report for manual verification.

## Recommended Action
Automate structural tests and a behavior-contract smoke suite, then install and verify destination content.

## Acceptance Criteria
- [x] Smoke test script created
- [x] Smoke tests pass locally
- [x] Skill installed at `~/.codex/skills/wes-anderson`
- [x] Manual 9-case test checklist documented
- [x] Todo marked complete with work log

## Work Log
### 2026-02-14 - Packaging Start

**By:** Codex

**Actions:**
- Initialized packaging/testing todo.

**Learnings:**
- Need explicit install + verification for local skill runner.

### 2026-02-14 - Packaging Complete

**By:** Codex

**Actions:**
- Added repeatable smoke test script at `scripts/smoke-test.sh`.
- Ran smoke tests: `54 passed, 0 failed`.
- Created scenario report: `docs/testing/2026-02-14-wes-anderson-skill-smoke-report.md`.
- Installed skill to `/Users/kylezantos/.codex/skills/wes-anderson`.
- Verified source and installed package parity (`36` files each).

**Learnings:**
- A contract-focused smoke suite catches integration regressions quickly for skill-only repositories.
