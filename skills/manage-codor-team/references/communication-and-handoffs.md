# Codor communication, monitoring, and handoffs

## Contents

- Communication model
- CLI patterns
- Mentions and references
- Assignment and handoff formats
- Monitoring strategy
- Silent completion and failures
- Member lifecycle
- Worktree closure
- Security

## Communication model

Codor routes explicit messages between independent sessions. A mentioned member receives the whole message plus explicit `#message` and ledger references; it does not receive ambient shared context. A message with multiple mentions creates multiple deliveries.

This has two operational consequences:

1. `@handle` is an execution instruction, not decoration.
2. A handoff must contain or reference every fact the recipient needs.

## CLI patterns

```bash
codor members -r cxc
codor post -r cxc '@opus review #123 and route the next dependency'
codor tail -r cxc --once
codor search -r cxc --runs --limit 50 'HANDOFF'
codor status -r cxc opus
```

`tail --once` terminates, but it can still emit the full channel history. Prefer the status script or `search --limit` when output volume must be bounded. `tail --follow` is appropriate only for an intentional live monitor with a timeout.

Join a live terminal session:

```bash
codor join cxc --as reviewer
```

Joining creates a mirrored member. The terminal retains custody, and inbound deliveries queue. Adopt only when the operator explicitly ends the live TUI:

```bash
codor adopt -r cxc reviewer
```

Use `scripts/codor-team-status.sh cxc` for a compact read-only snapshot. It reads the local SQLite store and never mutates messages, members, or deliveries.

## Mentions and references

- Mention a worker to create a turn.
- Mention the coordinator in a final handoff to trigger the next transition.
- Do not mention members in ordinary status lists; use backticks or plain names.
- Use `#message-id` to attach the authoritative prior decision or gate.
- Do not assume the coordinator saw a commit merely because the branch changed.

## Assignment format

```text
@worker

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

Tu respuesta final debe comenzar con:
@opus HANDOFF — COMPLETED | BLOCKED | FAILED
```

When the task changes a business mutation or recovery path in `migrate`, add
the complete parity card from
`.agents/skills/enforce-ui-mcp-service-parity/SKILL.md`. Mention the skill by
path even for Service-only work; do not rely on automatic skill discovery.

## Handoff format

```text
@opus HANDOFF — COMPLETED

CARRIL:
BRANCH/WORKTREE:
SHA: <sha> | SIN SHA — READ-ONLY
ARCHIVOS:
VALIDACIÓN:
BLOQUEOS:
SUBAGENTS_RUNNING: no
SIGUIENTE DEPENDENCIA:
```

For work longer than the task-card checkpoint interval (normally 30 minutes):

```text
@opus CHECKPOINT — <carril>
HITO:
EVIDENCIA:
BLOQUEO:
SUBAGENTS_RUNNING: yes | no
SIGUIENTE HITO:
```

Internal subagents are allowed. The parent does not need to expose their names
or transcripts; it only reports `SUBAGENTS_RUNNING: yes` while any are active
and `no` otherwise. The parent remains the visible owner and must finish with
`no` after collecting their results.

An `ACK_OK` is not a deliverable.

## Monitoring strategy

Use event-driven coordination first. Correct handoffs mention Opus and wake it immediately. The installed user timer is a watchdog:

- script: `/home/vale/.local/bin/codor-opus-watch`;
- unit: `/home/vale/.config/systemd/user/codor-opus-watch.timer`;
- interval: 2 hours;
- policy: `skills/manage-codor-team/references/coordination-policy.md`.

The script skips a cycle when Opus is already `running` or `queued`, preventing duplicate turns.

Useful commands:

```bash
systemctl --user list-timers codor-opus-watch.timer --all
systemctl --user start codor-opus-watch.service
systemctl --user disable --now codor-opus-watch.timer
```

## Silent completion and failures

If a worker becomes idle without a handoff:

1. Inspect its last run and expected branch read-only.
2. Recover the SHA or explicit read-only result.
3. Mark the lane `COMPLETED-SILENT`.
4. Trigger the next dependency.
5. Add the handoff footer to its next assignment.

If a run fails:

1. Preserve branch and worktree.
2. Classify provider/infrastructure failure versus task failure.
3. Retry the same owner only when safe and resumable.
4. Do not start a duplicate writer on the same files.
5. Escalate repeated failure with evidence.

## Member lifecycle

- `idle`: no active turn.
- `running`: adapter turn is executing.
- `queued`: a delivery is waiting.
- `dead`: session failed or was killed.
- `removed_ts`: member is tombstoned and absent from the active roster; history remains attributed.

Use official Codor lifecycle acts or UI controls. Never edit the SQLite database directly. Before removing a member, verify its exact id, active lease, queued deliveries, branch/worktree ownership, and unique commits. Removal may drain queued work and preserve only historical attribution.

## Worktree closure

Before removing a worktree or branch, record:

- path and branch;
- clean/dirty status including untracked files;
- commits exclusive to the authoritative branch;
- patch equivalence or replacement SHA;
- active process/CWD evidence;
- owner and handoff;
- disposition: integrate, archive, superseded, preserve, or explicit discard;
- recoverable bundle/tag/patch when content is unique.

Never run `reset`, `clean`, forced branch deletion, or worktree removal against dirty or ambiguous work without explicit authorization.

## Security

- Do not print `/home/vale/.config/codor/token`, `CODOR_TOKEN`, member credentials, API keys, or bearer headers.
- Use read-only SQLite queries for diagnostics.
- Keep the switchboard local or behind an authenticated private tunnel.
- Report destructive effects, including drained queued deliveries and whether history remains recoverable.
