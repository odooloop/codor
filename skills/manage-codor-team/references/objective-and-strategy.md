# Codor objective and team strategy

## Contents

- Product objective
- Operating objective
- Control loop
- Productivity model
- Operating principles
- Failure patterns

## Product objective

Codor is the local-first channel that makes independent harness sessions addressable, persistent, visible, and auditable. The switchboard routes explicit mentions and references between Claude Code, Codex, Pi, and other harnesses while each member retains its own bounded native context.

Codor is the wire, not the agent framework. It does not invent plans or merge model contexts. Cross-agent knowledge moves through explicit messages, `#` references, and ledger references. This replaces the operator's clipboard with a durable channel without placing plaintext in a hosted service.

## Operating objective

Use the available models as a productive engineering team:

- advance one approved product milestone;
- exploit parallelism only across independent files and dependencies;
- specialize work by demonstrated strengths;
- preserve visibility from the Codor UI;
- make every handoff and gate auditable;
- prevent lost work, shared-DB contamination, duplicate implementation, and unsafe worktree cleanup.

Success is measured by accepted, tested artifacts integrated into the authoritative branch, not by how many agents appear busy.

## Control loop

```text
approved goal
    → ready lane with one owner
    → visible execution and checkpoint
    → explicit handoff with evidence
    → independent gate
    → integration
    → next dependency becomes ready
```

Use event-driven mentions for normal transitions. A periodic watchdog is a recovery mechanism, not the main scheduler.

## Productivity model

Maintain four writer slots when the approved plan has safe, non-overlapping work:

1. Backend/DB implementation.
2. UI/product implementation.
3. Junior mechanical work.
4. OKF documentation maintenance.

Research/test-contract pre-flight is read-only and does not consume a writer slot. Review and integration are transition roles: Terra activates when an artifact is ready, and Sol uses the product-code slot released by its implementer rather than creating a fifth writer.

Do not fill capacity with unrelated busywork. When the route critical path is blocked, prepare the next approved delivery read-only, add already-specified tests, audit independent worktrees, or document decisions.

## Operating principles

- **Live state over memory.** Refresh roster and messages before reporting status.
- **One goal per lane.** Every lane has a product goal, deliverable, owner, base SHA, file boundary, test, and next event.
- **Specialization over convenience.** Do not route every task to the easiest model to wake.
- **One writer per file set.** Research and review may be parallel; writes may not overlap.
- **Evidence over narration.** SHA, paths, tests, DB isolation, and exact gate criteria are required.
- **Event first, watchdog second.** A correct handoff wakes the coordinator immediately; the timer catches missing handoffs.
- **Recoverable cleanup.** Archive, bundle, patch, or tag unique work before retiring a worktree or member.

## Failure patterns observed

- Persisted state reported completed agents as still running.
- A worker committed successfully but mentioned an obsolete coordinator, leaving a silent completion.
- Broad assignments sent architecture and concurrency decisions to a junior mechanical model.
- A coordinator performed implementation instead of keeping lanes supplied.
- An undisclosed subagent overlapped the parent's files; internal subagents are
  now allowed but their parent reports `SUBAGENTS_RUNNING` and owns the lane.
- A worker touched a shared test database instead of an isolated environment.
- A malformed `git worktree` search reported dirty worktrees as absent.
- An unbounded `codor tail` command waited indefinitely.
- Status summaries containing `@handles` woke agents merely to acknowledge.
- OKF batches were produced across multiple worktrees without a durable documentation owner or complete reconciliation into current main.

The coordination policy directly guards against each pattern.
