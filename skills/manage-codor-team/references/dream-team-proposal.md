# Approved dream-team design for `cxc`

**Status:** approved by the operator on 2026-07-25 and promoted into the active coordination policy. Initial pilot: 2026-07-25 through 2026-08-08.

## Contents

- Executive recommendation
- Reserves
- Why these roles
- Operating flow
- Work-in-progress limits
- OKF documentation ownership
- Three operating modes
- Proposed changes
- Pilot measures
- External evidence and limits
- Approval record

## Executive recommendation

Keep a stable product cell of eight LLM members plus the human product owner, but never run all of them as product-code writers. Set the initial writer WIP limit to **four concurrent slots total: three non-overlapping product-code lanes plus one isolated OKF documentation lane**. Read-only pre-flight, coordination, and event-driven review do not consume writer slots. The main improvement is role separation and flow control, not adding another model.

The proposed cell is:

| Accountability | Owner | Writes product code? | Activation |
| --- | --- | --- | --- |
| Product owner | Vale | No | Sets product goal, priority, acceptance, and business decisions |
| Delivery lead and architect | Opus | No | Coordinates dependencies, seals task cards, and records decisions |
| Analyst and test-contract designer | GLM | No by default | Pre-flight, repository contracts, risks, and acceptance tests before implementation |
| Backend/domain implementer | Sol2 | Yes | Services, DB, transactions, concurrency, infrastructure |
| Product/UI implementer | Opus2 | Yes | Filament, UI, MCP, and end-to-end product surfaces |
| Junior mechanical implementer | Mini | Yes | Easy, repetitive, fully specified changes, normally one to three files |
| OKF documentation operator | Qwen | Documentation only | Bounded OKF classification, frontmatter, links, indices, and documentation maintenance from sealed facts |
| Independent verification gate | Terra | No | SHA-specific code review, test evidence, regression and concurrency scrutiny |
| Integrator and release owner | Sol | Shared files only | Integrates gated SHAs, resolves conflicts, verifies the authoritative branch |

This is nine accountabilities, not nine continuously active agents: Vale is the human decision owner; Opus, GLM, and Terra are normally read-only; Sol activates only after a gate. The four writer slots are Sol2, Opus2, Mini, and Qwen. Qwen's reserved docs-only slot does not reduce the three implementation slots, but its files still must not overlap another lane.

## Reserves

| Member | Reserve purpose | Entry condition |
| --- | --- | --- |
| Claude | Delivery-lead continuity | Only after an explicit current-state handoff from Opus or the operator |
| Terra3 | Second independent specialist gate | Only for a distinct high-risk question: security, accounting integrity, concurrency, migration, or destructive rollout |
| Kimi | None while dead | Audit unique work before safe retirement; do not place on the critical path |

Reserves do not receive speculative work merely to stay busy. Their value is resilience without adding routine coordination load.

## Why these roles

1. **One product owner.** Models must not invent business priority or acceptance. The human owns product value and irreversible decisions.
2. **One delivery lead.** An orchestrator-worker pattern gives one place for dependency state and synthesis, but the lead must delegate implementation instead of becoming the busiest coder.
3. **Test intent before code.** Separating test-contract design, programming, and execution/review reduces self-confirming implementations. GLM defines observable acceptance; implementers build; Terra challenges the resulting SHA.
4. **Independent review.** The implementation author never provides the final gate. Review examines the exact SHA and evidence, not the author's narrative.
5. **Single integration owner.** Sol alone owns shared-file conflict resolution and authoritative-branch verification. This prevents every implementer from becoming an ad hoc integrator.
6. **A bounded junior lane.** Mini absorbs mechanical code throughput without consuming senior capacity.
7. **A visible documentation lane.** Qwen maintains OKF mechanically from sealed facts. It does not choose architecture, invent provenance, or decide that a document is superseded.

## Operating flow

```text
Vale: approved product outcome and acceptance boundary
  -> GLM: read-only repository contract + proposed tests + risks
  -> Opus: seal one or more independent task cards
  -> Sol2 | Opus2 | Mini: isolated implementation by specialty
  -> Qwen: bounded OKF/documentation update when the slice has documentation impact
  -> Terra: independent SHA-specific verification
  -> author: bounded remediation if required
  -> Sol: integrate gated SHA and verify authoritative branch
  -> Opus: consume result and unlock the next dependency
```

No handoff is complete without an artifact, evidence, and a next transition. A coordinator status report that does not consume or create a transition is not a coordination cycle.

## Work-in-progress limits

- **Total writer WIP: four.** Three slots are for product code and one is reserved for OKF documentation.
- Product-code slots: backend (Sol2), UI/product (Opus2), and junior mechanical code (Mini).
- Documentation slot: Qwen uses a docs-only worktree and never overlaps another lane's Markdown or generated index.
- Qwen may keep reducing the existing OKF backlog while the three product-code lanes advance. Its lane is not a prerequisite for starting unrelated code.
- Sol uses the product-code slot released by a completed implementer while integrating that lane; integration never creates a fifth writer.
- Maximum one writer per file set and one worktree per lane.
- Internal subagents are allowed inside a parent lane. They do not create a
  separate Codor lane; the parent reports `SUBAGENTS_RUNNING: yes|no` and
  remains responsible for the lane's files, worktree, evidence and handoff.
- GLM may prepare only the next approved slice; it does not build an unbounded speculative backlog.
- Terra activates as soon as a reviewable SHA exists. Review should not wait for a large batch.
- Sol activates only after a green gate or for an explicitly assigned conflict.
- A tightly coupled or single-file change uses one implementer, not a multi-agent team.
- A second reviewer is justified only by a different risk question, never by duplicating the same generic review.

## OKF documentation ownership

OKF is a pipeline with separated responsibility, not a single person's vague duty:

| Step | Owner | Contract |
| --- | --- | --- |
| Identify documentation impact | Opus | Every material task card names canonical docs, required updates, or `SIN IMPACTO DOCUMENTAL` with a reason |
| Resolve semantic ambiguity | GLM | Read-only evidence for `type`, `status`, provenance, relationships, and whether a document is genuinely superseded |
| Apply and maintain OKF | Qwen | Small docs-only batches, exact paths, no invented facts, one commit |
| Verify documentation against artifact | Terra | Exact SHA, links, status, claims, commands, and implementation state |
| Integrate shared indices | Sol | Regenerate/check indices after gated documentation and resolve shared-index conflicts |

Qwen's normal batch is approximately ten documents. Each card must specify allowed paths and require:

```text
php artisan docs:validate <paths>
php artisan okf:lint <paths>
php artisan okf:index --check
```

If `type`, `status`, `related`, `derived_from`, `supersedes`, `replaced_by`, or the source timestamp cannot be established from repository evidence, Qwen reports `BLOCKED`; it does not guess. Global index regeneration is serialized through Sol when another documentation lane is active.

### Evidence from this repository

- Mini implemented the OKF tooling in `dc5713d6` and delivered the first classification batches `a367c963`, `448c8be4`, and `65ad0962`.
- Claude's Codor message `#5110` shows that Claude coordinated the lane and explicitly reassigned it to Qwen; it did not author the batches.
- Qwen's messages `#5666` and `#5732` report batches 1–19, 232 classified documents, reproducible validation per batch, and 75 documents then remaining.
- The current main snapshot is not equivalent to that historical worktree: `okf:stats` reports 658 non-reserved Markdown files, 157 compliant (23.9%), and 501 without compliant metadata. `okf:lint` reports 501 errors, while six generated indices are absent or stale.
- `contable-okf-classify-3` is clean at `6e7bf870` but that SHA is not an ancestor of current main. `contable-okf-classify-2` is dirty with untracked files. These worktrees must be audited for patch equivalence and unique work before assigning new batches; blindly merging or redoing them risks conflicts and lost work.

This evidence makes Qwen a good specialist for bounded OKF execution. It does not make Qwen the knowledge architect or final documentation reviewer.

## Three operating modes

### Normal feature

GLM specifies the repository and test contract, Opus seals the card, one principal implementer owns the files, Terra gates the SHA, and Sol integrates it.

### Independent feature slices

Sol2 and Opus2 may work concurrently only when the API/schema boundary is already sealed and their file sets, databases, and worktrees do not overlap. Mini may take a third mechanical slice with the same isolation.

### High-risk change

For accounting integrity, permissions, tenancy, concurrency, destructive migrations, or security-sensitive code, use Sol2 as implementer, Terra as the primary gate, and Terra3 for one explicitly different adversarial question. Vale approves any irreversible rollout decision.

## Approved changes

1. Rename GLM's responsibility from generic research to **analyst and test-contract designer**.
2. Remove high-risk review from Opus's standing responsibilities; Opus may perform architecture analysis, but Terra owns the acceptance gate.
3. Make the four-writer WIP limit explicit: three product-code slots plus Qwen's isolated OKF slot. Research, coordination, and review are not write lanes.
4. Require a test contract before any material implementation card: behavior, negative cases, concurrency/security cases when relevant, and exact commands.
5. Maintain at most two sealed `READY` cards beyond current WIP so Opus can refill capacity without creating a speculative planning factory.
6. Give Qwen the isolated OKF lane, with GLM resolving semantic ambiguity and Sol serializing shared indices.
7. Measure flow and accepted quality, not raw run count or apparent busyness.

## Measures for a two-week pilot

Record these per accepted task:

- assignment-to-gated-SHA lead time;
- first-pass gate acceptance rate;
- remediation cycles before acceptance;
- time waiting for coordinator, reviewer, or integrator;
- merge-conflict and overlapping-file incidents;
- silent/malformed handoffs;
- provider failures by member;
- accepted integrated SHAs per week;
- escaped regressions after integration.

The experiment succeeds if accepted throughput improves without increasing conflicts, escaped regressions, or coordinator/reviewer wait time. Raw token count, messages, and completed runs are diagnostic inputs, not success metrics.

## Evidence and limits

- Anthropic's production write-up supports an orchestrator-worker pattern, but also reports that multi-agent systems consume substantially more tokens and that coding has fewer truly parallel tasks than research. This supports a coordinator plus strict WIP limits, not an unrestricted swarm: [How we built our multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system).
- Anthropic recommends simple, transparent systems and adding agentic complexity only when evaluation shows an improvement: [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents).
- AgentCoder experimentally separates programmer, test designer, and test executor. Its benchmark is code generation rather than a long-lived business repository, so the proposal applies the separation principle without assuming its benchmark gains transfer directly: [AgentCoder](https://arxiv.org/abs/2312.13010).
- MetaGPT reports better coherence from specialized roles and standardized operating procedures. Codor's task cards and handoffs are the equivalent control surface here: [MetaGPT](https://arxiv.org/abs/2308.00352).
- DORA associates small, independent, testable batches with faster feedback and safer AI-assisted delivery: [Working in small batches](https://dora.dev/capabilities/working-in-small-batches/).
- Google's case study describes lightweight tool-based review as a mature engineering practice and analyzes millions of reviews: [Modern Code Review](https://research.google/pubs/modern-code-review-a-case-study-at-google/).
- NIST's SSDF argues for integrating secure-development practices throughout the lifecycle and tailoring them by risk, which supports activating a specialist second gate only for high-risk changes: [Secure Software Development Framework](https://csrc.nist.gov/projects/ssdf).
- Team Topologies recommends stable stream-aligned teams and using enabling/specialist capabilities to reduce cognitive load. LLM sessions are not human teams, so the proposed mapping is an operational analogy rather than a direct organizational claim: [Team Interaction Modeling](https://teamtopologies.com/key-concepts-content/team-interaction-modeling-with-team-topologies).

## Approval record

The operator approved all of the following on 2026-07-25:

1. Terra as the sole normal acceptance gate, removing review responsibility from Opus.
2. GLM as test-contract designer before material implementation.
3. Qwen as the dedicated bounded OKF operator instead of Mini's quota-only backup.
4. The initial writer WIP limit of four: three concurrent product-code writers plus Qwen's non-overlapping docs-only lane.
5. Terra3 only as a risk-specific second gate.
6. A two-week pilot using the measures above.
