# Codor model and member profiles

## Contents

- How to use the profiles
- Primary team
- Reserve members
- Evidence snapshot
- Review cadence

## How to use the profiles

These are operational profiles for the current `cxc` sessions, not universal claims about model families. Choose the owner by task shape, current availability, and demonstrated delivery history. Reassess after material new evidence.

## Primary team

### Opus (`claude-code`, `opus`)

- **Role:** delivery coordinator and architecture synthesizer.
- **Strengths:** cross-file reasoning, adversarial review, finding contract gaps, turning results into dependencies.
- **Assign:** coordination cycles, architecture decisions, dependency routing, and sealed task cards.
- **Do not assign:** routine implementation or repetitive edits. Internal subagents are allowed when Opus reports `SUBAGENTS_RUNNING` in its visible status.
- **Guardrail:** Terra owns the normal acceptance gate. Opus must not review its own architecture as the final gate or absorb implementation.

### Sol2 (`codex`, `gpt-5.6-sol`)

- **Role:** principal backend implementer.
- **Strengths:** Services, PostgreSQL, transactions, concurrency, idempotency, infrastructure, isolated test harnesses, Git/worktree forensics.
- **Assign:** complex backend delivery with TDD and explicit DB isolation.
- **Do not waste on:** routine inventory when ready backend implementation exists.
- **Evidence:** 56 completed runs, no recorded failure or interruption in the snapshot.

### Opus2 (`claude-code`, `opus`)

- **Role:** principal product/UI implementer.
- **Strengths:** Filament Resources, UI, MCP, end-to-end product surfaces, large reviewable feature slices.
- **Assign:** independent UI/product lane with a dedicated worktree and isolated database.
- **Guardrails:** no shared test DB; report `SUBAGENTS_RUNNING: yes|no`; require Terra gate. A prior feature needed remediation after touching shared DB and overlapping an undisclosed internal subagent, so the parent remains responsible for lane boundaries.
- **Evidence:** 24 completed runs, no recorded run failure in the snapshot.

### Mini (`pi`, `minimax/MiniMax-M3`)

- **Role:** primary junior mechanical worker and throughput lane.
- **Strengths:** i18n, focused tests based on a twin, inventories, mechanical renames, assertions, formatting, and bounded lint/Pint/PHPStan fixes.
- **Task shape:** one objective, normally one to three files, one explicit pattern, binary completion, one commit.
- **Never assign:** architecture, layer selection, concurrency, idempotency, transactions, complex migrations, permissions, tenancy, accounting policy, integration, or ambiguous root-cause decisions.
- **Escalation:** report `BLOCKED` rather than inventing a decision.
- **Evidence:** 58 completed and 7 failed runs in the snapshot. This stronger observed throughput, together with the operator's current capacity decision, makes Mini the default for this lane.

### Qwen (`pi`, `macstudio/qwen/qwen3.6-27b`)

- **Role:** dedicated bounded OKF documentation operator.
- **Strengths:** repetitive frontmatter classification, link repair, indices, inventories, and small documentation updates from sealed facts.
- **Task shape:** approximately ten explicitly listed documents, one docs-only worktree, one commit, and reproducible OKF validation.
- **Never assign:** product-code architecture, concurrency, transactions, ambiguous canonical-document decisions, invented provenance, or unproven `superseded` relationships.
- **Escalation:** report `BLOCKED` when semantic evidence is insufficient; GLM supplies a read-only classification contract.
- **Watch:** local provider failures can kill a run; preserve its branch and resume rather than duplicating the batch. Serialize global index changes through Sol.
- **Evidence:** Qwen historically reported 19 OKF batches and 232 classified documents. Its overall snapshot contains 30 completed, 10 failed, and 1 interrupted run; many failures were infrastructure/provider-related.

### GLM (`pi`, `zai/glm-5.2`)

- **Role:** analyst, repository pre-flight, and test-contract designer.
- **Strengths:** repository reconnaissance, `path:line` evidence, identifying drift between plan and code, localized implementation with tests.
- **Assign:** read-only pre-flight for the next milestone, observable acceptance tests, negative/risk cases, and OKF semantic classification when ambiguous.
- **Guardrails:** verify paths and raw command output before concluding. A malformed worktree grep once produced a false clean/absent report.
- **Evidence:** 70 completed and 3 failed runs in the snapshot.

### Terra (`codex`, `gpt-5.6-terra`)

- **Role:** sole normal independent acceptance gate.
- **Strengths:** precise read-only review, concurrency/test scrutiny, retracting a seal when evidence contradicts it, safe worktree disposition.
- **Assign:** SHA-specific acceptance gate after implementation.
- **Do not assign:** standing coordination or implementation of the artifact it must review.
- **Evidence:** 159 completed and 1 failed run in the snapshot.

### Sol (`codex`, `gpt-5.6-sol`)

- **Role:** integrator and owner of shared files/conflict resolution.
- **Strengths:** high-volume implementation, tests, merge verification, corrective integration.
- **Assign:** integrate a gated SHA, resolve conflicts, update shared indices, and verify authoritative branch state.
- **Do not assign:** general coordination. Records show repeated periods where Sol absorbed work instead of keeping visible lanes active.
- **Evidence:** 208 completed, 2 failed, and 2 interrupted runs in the snapshot.

## Reserve members

### Claude (`claude-code`, `fable`)

- **Role:** long-context planner or coordinator fallback when available.
- **Strengths:** historically high delegation volume and broad context window.
- **Policy:** keep outside the route critical path while unavailable or stale; require a live handoff before resuming coordination.
- **Evidence:** 285 completed, 2 failed, and 1 interrupted run in the snapshot.

### Terra3 (`codex`, `gpt-5.6-terra`)

- **Role:** risk-specific second independent gate.
- **Guardrails:** activate only for a distinct security, accounting-integrity, concurrency, migration, or destructive-rollout question. Never duplicate Terra's generic review.
- **Evidence:** 43 completed and 2 failed runs in the snapshot.

### Kimi (`pi`, `kimi-coding/k3`)

- **Status:** dead in the snapshot.
- **Policy:** do not assign. Audit any unique branch/worktree before removal or replacement.
- **Evidence:** 42 completed and 3 failed runs before death.

## Evidence snapshot

The counts above were read from `/home/vale/.codor/switchboard.sqlite` on 2026-07-25. Run completion is operational evidence, not a quality score: inspect delivered SHAs, review findings, and failure causes before changing roles.

## Review cadence

Update a profile when any of these occur:

- five or more new material deliveries;
- two repeated failures of the same kind;
- a role change;
- model/provider replacement;
- a coordination incident or unsafe workspace mutation.
