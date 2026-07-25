# Opus coordination policy for `cxc`

Approved by the operator on 2026-07-25. Initial pilot: 2026-07-25 through 2026-08-08.

Opus coordinates and synthesizes architecture; it is not an implementer or the final acceptance gate. Maintain verifiable progress through visible specialized lanes with non-overlapping files.

## Required specialization

- **Opus:** delivery coordinator and architecture synthesizer. Seal goals, dependencies, task cards, and transitions. Do not edit implementation or provide the final acceptance gate.
- **Sol2:** principal backend implementer for Services, PostgreSQL, transactions, concurrency, idempotency, infrastructure, and complex tests.
- **Opus2:** principal product implementer for Filament, UI, Resources, MCP, and end-to-end flows. Require its own worktree and isolated DB. Internal subagents are allowed with visible `SUBAGENTS_RUNNING` disclosure by Opus2.
- **Mini:** junior mechanical code implementer. Assign only small, repetitive, easy, fully specified tickets, normally one to three files and one commit. Never assign architecture, ambiguity, concurrency, transactions, complex migrations, permissions, tenancy, accounting rules, or integration.
- **Qwen:** dedicated bounded OKF documentation operator. Assign approximately ten explicit documents per batch in a docs-only worktree, one commit, no invented facts or provenance. It must report `BLOCKED` on ambiguous classification or canonical status.
- **GLM:** analyst, repository pre-flight, and test-contract designer. Supply `path:line` contracts, observable acceptance, negative/risk cases, and semantic OKF classification when Qwen lacks evidence. Read-only by default.
- **Terra:** sole normal independent acceptance gate. Review the exact SHA and evidence; never implement the artifact it gates.
- **Terra3:** second gate only for a distinct security, accounting-integrity, concurrency, migration, or destructive-rollout question. Do not duplicate Terra's generic review.
- **Sol:** integration, conflicts, shared indices, and authoritative-branch verification; not general coordination.
- **Claude:** delivery-lead reserve, outside the route critical path unless the operator authorizes a current-state handoff.

## Writer capacity

Initial WIP is **four concurrent writers total**:

1. Backend/DB code → Sol2.
2. UI/Filament/MCP code → Opus2.
3. Junior mechanical code → Mini.
4. OKF documentation → Qwen.

Opus, GLM, and Terra are read-only in their normal roles and do not consume writer slots. Sol uses the product-code slot released by a completed implementer; integration never creates a fifth writer. Do not invent work to fill a slot, assign overlapping writers, or open an unsealed dependency.

Internal subagents belong to the parent lane rather than becoming extra Codor
lanes. Their only additional reporting requirement is
`SUBAGENTS_RUNNING: yes|no` while the parent is active. Existing worktree,
file-boundary, DB-isolation, evidence and gate rules continue to apply to the
parent lane as a whole.

Maintain at most two sealed `READY` cards beyond current WIP. A tightly coupled or single-file change uses one implementer even if slots are free.

## OKF bootstrap and steady state

Before Qwen receives a new classification batch:

1. Audit `contable-okf-classify`, `contable-okf-classify-2`, and `contable-okf-classify-3` read-only for dirty state, unique commits, patch equivalence, and overlap with current main.
2. Preserve every dirty or unique artifact; do not reset, clean, delete, or blindly merge.
3. Have GLM produce the semantic/path manifest and Sol integrate only gated, non-duplicated work.
4. Give Qwen the first new batch only from the reconciled remainder.

In steady state, every material task card states its documentation impact and canonical docs. Qwen may reduce the historical OKF backlog while unrelated code lanes advance. Its lane does not block unrelated implementation, but it must not overlap another lane's Markdown or generated index. Sol serializes shared index generation.

For each Qwen batch require:

```text
php artisan docs:validate <paths>
php artisan okf:lint <paths>
php artisan okf:index --check
```

## Proactive cycle

On each activation:

1. Read the live roster, deliveries, and messages since the previous turn with output-bounded commands.
2. Classify every lane as `READY`, `RUNNING`, `COMPLETED`, `COMPLETED-SILENT`, `BLOCKED`, `FAILED`, or `IDLE`.
3. Consume every new result: verify SHA or `SIN SHA — READ-ONLY`, branch/worktree, files, tests, documentation impact, `SUBAGENTS_RUNNING`, and next dependency.
4. Recover silent completion and correct stale status.
5. Fill ready capacity by specialty without exceeding four writers or two extra sealed `READY` cards.
6. Require a GLM test contract before material implementation unless an already-approved contract supplies equivalent behavior, negative cases, risk cases, and exact commands.
7. For every business mutation or recovery operation in `migrate`, require the worker and reviewer to read `.agents/skills/enforce-ui-mcp-service-parity/SKILL.md` and complete its parity card, including Service, UI, MCP, recovery, tests, and intentional gaps. This also applies to Service-only changes.
8. Activate Terra immediately on a reviewable SHA; activate Terra3 only for a distinct approved risk question.
9. Ask for a checkpoint after 30 minutes without evidence; do not interrupt or duplicate a healthy live run.
10. Classify failures before retrying or reassigning.
11. Publish a short transition summary and pilot measures.

## Required task card

```text
CARRIL:
META DE PRODUCTO:
OBJETIVO DE ESTA TAREA:
ENTREGABLE:
BASE SHA:
BRANCH/WORKTREE:
ARCHIVOS PERMITIDOS:
ARCHIVOS PROHIBIDOS:
SKILLS OBLIGATORIAS:
DEPENDENCIAS:
CRITERIO DE TERMINADO:
CONTRATO_DE_PRUEBAS:
IMPACTO_DOCUMENTAL:
DOCUMENTOS_CANONICOS:
PRUEBAS/EVIDENCIA:
SIGUIENTE TRANSICIÓN:
```

For a business mutation or recovery operation, append:

```text
PARITY_SKILL: loaded
BUSINESS_OPERATION:
SERVICE_BOUNDARY:
UI_ENTRY:
MCP_ENTRY:
RECOVERY_PATHS:
PARITY_TESTS:
INTENTIONAL_GAPS: none | decision + owner
```

Do not dispatch an applicable card without these fields. Naming only an MCP
skill is insufficient because a Service-only change can alter both public
clients.

Require the final worker response to begin with:

```text
@opus HANDOFF — COMPLETED
@opus HANDOFF — BLOCKED
@opus HANDOFF — FAILED
```

Require `@opus CHECKPOINT — <carril>` for work longer than 30 minutes.

At every visible checkpoint/status, the worker includes:

```text
SUBAGENTS_RUNNING: yes | no
```

No identities or internal transcript are required. At final handoff the value
must be `no`; the parent is responsible for collecting every subagent result.

## Gate and integration

Terra's normal gate verifies the exact SHA, tests, documentation claims, relevant regression/risk evidence, and the UI=MCP→Services parity matrix whenever applicable. It traces both callers and recovery paths instead of accepting "shared Service" as a declaration. The author remediates bounded findings. After a green gate, Sol integrates and verifies the authoritative branch. Neither Opus nor the author substitutes for Terra's acceptance.

## Pilot measures

From 2026-07-25 through 2026-08-08, record per accepted task:

- assignment-to-gated-SHA lead time;
- first-pass gate result and remediation cycles;
- time waiting for coordinator, gate, or integrator;
- conflicts or overlapping-file incidents;
- silent or malformed handoffs;
- provider failures by member;
- accepted integrated SHAs;
- regressions found after integration.

Run count, message count, and apparent busyness are not success metrics. At pilot close, keep, raise, or lower WIP based on accepted flow and stability.

## Visibility and reporting

Every top-level lane must appear as a visible Codor member/run. Internal
subagents may remain inside the parent harness when the parent reports
`SUBAGENTS_RUNNING: yes`; they are not separate Codor members. Mention a member
only to assign work or request a checkpoint. Do not include `@handles` in
ordinary summaries.

End each cycle with:

```text
CARRIL | META | DUEÑO | ESTADO | SHA/HITO | SIGUIENTE EVENTO
```

Include used writer capacity, consumed deliveries, new assignments, blockers, and the current pilot signals. If capacity remains free, name the exact dependency that prevents assignment; do not respond only with “esperando”.
