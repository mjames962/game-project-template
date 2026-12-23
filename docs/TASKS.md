# Tasks

This register owns task status and verification. Use stable IDs such as `GAME-001`. Link each task to its [milestone](ROADMAP.md) and relevant [design](GAME_DESIGN.md). If this register grows, move records to individual files and keep an index here.

| Status | Meaning |
| --- | --- |
| Planned | Work is queued. |
| In progress | Work has started and can continue. |
| Blocked | Work or verification is waiting on a named dependency. |
| Done | All acceptance criteria have been verified. |

## Active task index

_When work starts or becomes blocked, link to its task record here and remove the link when the work closes. Keep detailed status and verification in the task record. When moving older records to individual files, keep the task IDs and update incoming links or leave a link at the original section._

## Starter tasks

The two planned tasks below are starting points. Adapt them to the game and omit any that do not apply. When omitting or renaming a starter task, update or remove its incoming links, including references from the roadmap and agent instructions.

## GAME-001 · Build a playable core loop

- **Milestone** — [M01 · First playable core loop](ROADMAP.md#m01--first-playable-core-loop)
- **Status** — Planned
- **Dependencies** — Define the [core loop](GAME_DESIGN.md#core-loop) and choose a toolchain.

**Acceptance criteria**

- [ ] A playthrough using the normal game entry point meets the linked milestone's completion criteria.

**How to verify** — Start the game using its normal setup or entry point. Play through the core loop and check each milestone criterion. Record the exact setup and verification steps for the game.

**Verification** — Pending.

**Blockers** — None recorded.

## GAME-002 · Verify storefront release readiness

- **Status** — Planned
- **Dependencies** — A release candidate and access from the authorized publisher.

Use this starter task when a release is planned. The criteria below apply to Steam. For another storefront or direct distribution, adapt them to the agreements, packaging, distribution tests, and review process that apply.

**Acceptance criteria**

- [ ] Record the applicable Valve agreements and requirements reviewed with the publisher, including terms for any Steam APIs and redistributables the candidate uses. Record and resolve any open items.
- [ ] Verify store claims, disclosures and supported features against the actual candidate and Valve's current [review checklist](https://partner.steamgames.com/doc/store/review_process).
- [ ] Verify that each language advertised on the storefront is available and usable in the candidate. Check the [localization guidance](../AGENTS.md#localization) for text, layouts, and fallback behavior.
- [ ] Reconcile the [AI provenance records](../AGENTS.md#ai-content-and-storefront-disclosure) with the release candidate and store materials. Have the publisher verify the required disclosures against the chosen storefront's current policy. For Steam, check the [Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey), including shipped pre-generated content and any live generation and its safeguards.
- [ ] Follow the [release candidate verification guidance](../AGENTS.md#release-candidate-verification). Install the candidate through Steam on a clean test system, launch it from the Steam library, and exercise each advertised mode and integrated Steam feature. Record the source revision, build, environment, and results.
- [ ] Record Valve's store page and build review outcomes and resolve any findings before release.

**How to verify** — Use the [Steam development and release instructions](../AGENTS.md#steam-development-and-release), then follow the current storefront's review checklist and record the results against the criteria above.

**Verification** — Pending an authorized release candidate.

## GAME-010 · Clarify decision timing for unattended work

- **Status** — Done
- **Scope** — Clarify the [return-time rules](../AGENTS.md#defer-decisions-until-the-developer-returns) and scheduled task records.
- [x] Require the specified return date, time and named zone in the task, handoff and every prompt. Preserve the run's hard stop independently of the return time.
- [x] Make routine decisions within scope, defer only decisions requiring the developer, and continue independent work while preserving approval requirements and immediate incident reporting.
- **Verification** — Reviewed the documentation edits on main `fc151c0`. Confirmed identical return-time rules across the template and game and inspected the scheduled-work blocks and approval references. Walked through routine tuning, an unresolved design choice with independent work available, and a report due before the developer returns. `git diff --check` passed for the documentation edits. Codex assisted with drafting and verification of the internal guidance.

## GAME-011 · Keep commits focused and self-contained

- **Status** — Done
- **Scope** — Add practical [commit guidance](../AGENTS.md#version-control-and-test-passes) for mixed worktrees and destination branches.
- **Acceptance** — Document staging only intended files and hunks, reviewing the staged diff, and checking links and dependencies on the intended base.
- **Verification** — Reviewed the new instructions on template main at `3ec3b16`. Walked through a file containing unrelated edits and a documentation link pointing to an uncommitted change. Checked the staged diff and its whitespace. Codex assisted with internal documentation.

## GAME-012 · Attribute commits to the maintainer

- **Status** — Done
- **Scope** — At the developer's request, rewrite `main` so commits link to their GitHub account under their username and private address.
- **Acceptance** — Rewritten commits carry that identity and a Codex co-author line, file contents are unchanged, and cited hashes are updated.
- **Verification** — Compared trees, dates and subjects of the 17 rewritten commits with the originals (identical) and updated the hashes cited in this file and the changelog. Claude Code performed the rewrite.

## Adding a task

Copy this block. Use criteria that someone can check through a test, a playthrough, or inspection of the deliverable.

For exploratory work, use a separate task when the answer will determine whether to implement a change. Record the question, time limit, and evidence needed to decide. Close the task with a decision and its evidence, or record the specific unresolved question and what would answer it. Track implementation separately once the direction is confirmed.

```markdown
## GAME-NNN · Task title

- **Milestone** — Link to the milestone, if applicable.
- **Status** — Planned
- **Dependencies** — Task IDs, design links, or prerequisites.

**Scope** — What this task delivers.

**Acceptance criteria**

- [ ] Observable outcome.

**How to verify** — List feature-specific commands or manual steps with the behavior they check. Link to shared commands or existing procedures where applicable.

**Verification** — Follow the [evidence guidance](TESTING.md#recording-evidence). Record what was checked, the version, the result, and any pending criteria. Link prior results when they support the current change and explain why they apply.

**Test passes** — When comparing iterations, follow the [version control guidance](../AGENTS.md#version-control-and-test-passes). Record the question, comparison conditions, and what would justify adopting a pass. For each pass, record its ID, baseline, changes, verified active versions, how to run or select it, results, and status. Record any limits on what the comparison shows and which pass the developer selected once decided.

**Closing test passes** — Follow the [retention guidance](TESTING.md#closing-and-retaining-test-passes). Record the latest and previous verified builds, replacement checks, and each named comparison baseline's purpose and retirement condition. For cleanup, list retired copies, recovery instructions for retained versions and post-cleanup checks.

**Blockers** — Record what is blocked and what would unblock it.

**Known limitations** — If the task leaves a workaround, temporary asset, or deferred issue, record who or what it affects and what should trigger a revisit. Link to the owning task or decision when it is tracked separately.

**Handoff** — Keep the [handoff block](../AGENTS.md#handoff) current during longer tasks and when passing unfinished work to another agent or session. For a [budget-related pause](../AGENTS.md#work-within-the-available-budget), record the warning or limit and the reset time if known.

**Scheduled work** — Follow the [scheduling guidance](../AGENTS.md#scheduling-and-unattended-work). Record the run type, scope, budget, dates and time zone. For unattended work, include the developer's specified return date, time and named time zone in the task, handoff and every scheduled prompt. Record any queued decisions in the handoff. For time-budgeted work, list start, continuation triggers, wrap-up, report time and hard stop. Keep a cycle log and link the handoff and final report. Explain any unused time.
```
