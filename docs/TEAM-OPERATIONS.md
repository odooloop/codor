# Operating a multi-LLM team with Codor

This runbook documents the local `cxc` operating model: why Codor is used, how agents communicate, how work is divided, how progress is monitored, and how members and worktrees are retired safely.

## Objective

Codor is the private, local-first communication wire between independent harness sessions. It replaces manual copy/paste handoffs with addressable members, explicit messages, durable run evidence, and visible lifecycle state. It does not merge model contexts or decide the engineering plan.

The team's operating objective is to advance one approved product milestone through specialized, non-conflicting lanes whose outputs are tested, reviewed, integrated, and auditable.

See:

- [Objective and strategy](../skills/manage-codor-team/references/objective-and-strategy.md)
- [Model/member profiles](../skills/manage-codor-team/references/model-profiles.md)
- [Approved dream-team design](../skills/manage-codor-team/references/dream-team-proposal.md)
- [Coordination policy](../skills/manage-codor-team/references/coordination-policy.md)
- [Communication and handoffs](../skills/manage-codor-team/references/communication-and-handoffs.md)

## Current roles

| Member | Responsibility |
| --- | --- |
| Opus | Delivery coordinator and architecture synthesizer |
| Sol2 | Principal backend/DB implementer |
| Opus2 | Principal UI/Filament/MCP implementer |
| Mini | Junior mechanical code implementer |
| Qwen | Dedicated bounded OKF documentation operator |
| GLM | Analyst, pre-flight, and test-contract designer |
| Terra | Sole normal independent acceptance gate |
| Sol | Integration, conflicts, shared files |
| Claude | Reserve; not a route-critical dependency |
| Terra3 | Risk-specific second gate only |

The detailed evidence, constraints, reserve members, and re-evaluation rules live in the [profiles](../skills/manage-codor-team/references/model-profiles.md).

## Coordination strategy

The initial writer WIP limit is four when the approved plan provides safe work:

1. backend/DB;
2. UI/product;
3. junior mechanical code;
4. OKF documentation.

GLM performs read-only pre-flight and test-contract design without consuming a writer slot. Terra activates when a lane reaches review. Sol integrates using the product-code slot released by the implementer; it never creates a fifth writer. Every lane has one goal, one owner, one worktree, non-overlapping files, a binary completion criterion, tests, and a next event.

The source policy used by the watchdog is [coordination-policy.md](../skills/manage-codor-team/references/coordination-policy.md).

## Communication

Mentions route work. A status line containing `@mini` or `@qwen` is not cosmetic: it can start a turn. Mention agents only when assigning work, requesting a checkpoint, or handing off a dependency.

Normal flow:

```text
Opus assigns @worker with a complete task card
    → worker executes in a visible Codor run
    → worker posts @opus HANDOFF — COMPLETED|BLOCKED|FAILED
    → Opus consumes the result and activates Terra or Sol
    → the accepted artifact unlocks the next lane
```

For changes to business mutations or recovery paths in `migrate`, the task
card must name `.agents/skills/enforce-ui-mcp-service-parity/SKILL.md` and map
the shared Service, UI caller, MCP caller, recovery paths, parity tests, and any
intentional product gap. This applies even when the implementer only edits a
Service. Terra verifies that matrix before acceptance.

Use `#message-id` for the exact plan, gate, or decision a worker must receive. Codor transfers explicit context only; do not rely on ambient channel history.

## Monitoring

Correct handoffs wake Opus immediately. A user-level systemd timer wakes Opus every 2 hours only as a recovery watchdog:

```bash
systemctl --user list-timers codor-opus-watch.timer --all
systemctl --user start codor-opus-watch.service
systemctl --user disable --now codor-opus-watch.timer
```

Installed runtime files:

- `/home/vale/.local/bin/codor-opus-watch`
- `/home/vale/.config/systemd/user/codor-opus-watch.service`
- `/home/vale/.config/systemd/user/codor-opus-watch.timer`

The watchdog skips posting when Opus is already `running` or `queued`. It reads the versioned policy in this repository.

For a compact read-only snapshot:

```bash
skills/manage-codor-team/scripts/codor-team-status.sh cxc 25
```

`codor tail -r cxc --once` terminates, but it may still print the complete channel history. Prefer the limited status script above or `codor search -r cxc --runs --limit <n> '<pattern>'` for periodic inspection. Never run a following/unbounded tail as a one-time status check.

## Handoffs and silent completion

Every task must require one of:

```text
@opus HANDOFF — COMPLETED
@opus HANDOFF — BLOCKED
@opus HANDOFF — FAILED
```

If a member becomes idle without a handoff, Opus inspects the expected branch read-only, marks it `COMPLETED-SILENT`, recovers the artifact, activates the next dependency, and reinforces the contract in that member's next task.

## Safety boundaries

- One writer per file set or worktree.
- No shared test DB for implementation lanes.
- Internal subagents are allowed. The parent reports
  `SUBAGENTS_RUNNING: yes|no` in visible checkpoints/status and remains
  responsible for the lane; subagent names and transcripts are not required.
- No duplicate writer after a slow or failed run.
- No worktree deletion without status, unique-commit analysis, owner/handoff, process evidence, and recoverable disposition.
- No direct mutation of `switchboard.sqlite`.
- Never expose Codor credentials, provider API keys, or bearer tokens in docs or channel reports.

## Member lifecycle

A Codor member is a harness session. `idle` means no active turn; it does not mean silent work. A joined live terminal is `mirrored`: its terminal retains custody and inbound deliveries queue until adoption.

Removing a member uses the official Codor act, tombstones its identity, removes it from the active roster, drains queued work, and preserves historical attribution. Before removal, verify its exact identity, leases, queued deliveries, unique commits, and worktree ownership.

On 2026-07-25, the temporary `coordinador-interino` member was officially removed after Opus assumed coordination. Its message history remains attributed. Opus is now the only coordinator defined by policy.

## Current operating decisions

- Opus coordinates proactively and is awakened by both handoffs and a 2-hour watchdog.
- Terra is the sole normal acceptance gate, not the standing coordinator.
- Terra3 activates only for a distinct high-risk review question.
- Sol integrates but does not coordinate the team.
- Sol2 and Opus2 receive substantive implementation work by specialty.
- Mini owns junior mechanical code.
- Qwen owns bounded OKF documentation in a non-overlapping docs-only worktree.
- GLM prepares evidence-backed pre-flight and test contracts before material implementation.
- Claude remains outside the route critical path until explicitly restored with a current handoff.
- Agent summaries avoid `@handles` unless a new turn is intended.
- The approved operating pilot runs from 2026-07-25 through 2026-08-08.

## Maintaining this runbook

Update the profiles after repeated material delivery evidence, provider/model replacement, a role change, or a coordination incident. Update the skill and this runbook in the same project-scoped change. Validate the skill and its scripts before changing the installed watchdog policy path.
