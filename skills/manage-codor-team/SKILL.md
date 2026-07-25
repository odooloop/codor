---
name: manage-codor-team
description: Coordinate and operate a visible multi-LLM team in Codor. Use when Codex needs to inspect a Codor channel, assign specialized agent lanes, define goals and handoffs, monitor progress, recover silent completions, manage reviewer/integrator transitions, clean up members or worktrees safely, document model roles, or diagnose why agents are idle, conflicting, stale, or invisible.
---

# Manage Codor Team

Operate Codor as an explicit coordination channel, not as shared ambient context. Derive every decision from the live roster, messages, deliveries, repository state, and approved plan.

## Route the request

- For team purpose, operating principles, or productivity design, read [objective-and-strategy.md](references/objective-and-strategy.md).
- For assignments or current roster design, read [model-profiles.md](references/model-profiles.md) and [coordination-policy.md](references/coordination-policy.md).
- For the approved team design, rationale, and pilot measures, read [dream-team-proposal.md](references/dream-team-proposal.md).
- For joining, posting, mentions, handoffs, timers, lifecycle, or worktree closure, read [communication-and-handoffs.md](references/communication-and-handoffs.md).
- For a current-state audit, run `scripts/codor-team-status.sh <channel>` before relying on prior messages.

Read every selected reference completely before acting.

## Core workflow

1. Snapshot the live channel and target repository. Do not use a persisted handoff as current state.
2. State the product goal, current milestone, gate, and authoritative base SHA.
3. Classify every lane as `READY`, `RUNNING`, `COMPLETED`, `COMPLETED-SILENT`, `BLOCKED`, `FAILED`, or `IDLE`.
4. Consume completed work before opening more work. Verify branch/worktree, SHA or read-only status, files, tests, and next dependency.
5. Assign ready work by the profiles, with one owner, one worktree, non-overlapping files, a binary completion criterion, and an explicit `@coordinator` handoff.
6. Route accepted artifacts through an independent gate and then a designated integrator. Do not let the coordinator absorb implementation.
7. Keep event-driven handoffs primary. Use a periodic watchdog only to recover silent completion, stale state, or abandoned capacity.
8. Document material role, policy, timer, lifecycle, and cleanup changes.

## Invariants

- Mentions wake agents. Mention a handle only to assign work or request a checkpoint; write plain names in summaries.
- A visible `idle` state means no turn is executing. Do not describe idle agents as working silently.
- Internal subagents are allowed. While any are active, the parent must report
  `SUBAGENTS_RUNNING: yes` in its next visible checkpoint/status; otherwise it
  reports `no`. The parent remains accountable for the lane and its boundaries.
- Do not duplicate a running task or interrupt a healthy process merely because it is slow.
- Do not delete a dirty worktree, unique commit, or queued handoff without a recoverable disposition and explicit authority.
- Do not print tokens, API keys, bearer credentials, or full sensitive process arguments.
- Joined sessions are mirrored and remain owned by their terminal until explicitly adopted or removed.
- Keep Claude or any unavailable member outside the route critical path unless the operator explicitly changes that policy.

## Handoff contract

Every assignment must include the task card in [coordination-policy.md](references/coordination-policy.md). Require the final response to begin with exactly one of:

```text
@coordinator HANDOFF — COMPLETED
@coordinator HANDOFF — BLOCKED
@coordinator HANDOFF — FAILED
```

Replace `@coordinator` with the actual coordinator handle. Require checkpoints for tasks lasting longer than the task-card checkpoint interval (normally 30 minutes); this is independent of the watchdog timer.

## Validation

After changing this skill:

1. Run the skill validator.
2. Run `bash -n` on bundled shell scripts.
3. Execute the status script against a real channel and confirm it performs read-only inspection.
4. Confirm any installed timer references the versioned coordination policy.
