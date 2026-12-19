# Tasks

This register owns task status and verification. Use stable IDs such as `GAME-001`. Link each task to its [milestone](ROADMAP.md) and relevant [design](GAME_DESIGN.md). If this register grows, move records to individual files and keep an index here.

| Status | Meaning |
| --- | --- |
| Planned | Work is queued. |
| In progress | Work has started and can continue. |
| Blocked | Work or verification is waiting on a named dependency. |
| Done | All acceptance criteria have been verified. |

The two planned tasks below are starting points. Adapt them to the game and omit any that do not apply.

## GAME-001 · Build a playable core loop

- **Milestone** — [M01 · First playable core loop](ROADMAP.md#m01--first-playable-core-loop)
- **Status** — Planned
- **Dependencies** — Define the [core loop](GAME_DESIGN.md#core-loop) and choose a toolchain.

**Acceptance criteria**

- [ ] A playthrough using the normal game entry point meets the linked milestone's completion criteria.

**How to verify** — From the normal game entry point, play through the core loop and check each milestone criterion. Add the exact launch and feature verification steps once the toolchain is chosen.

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
- [ ] Install the candidate through Steam on a clean test system. Launch it from the Steam library and exercise each advertised mode and integrated Steam feature. Record the build and results.
- [ ] Record Valve's store page and build review outcomes and resolve any findings before release.

**How to verify** — Use the [Steam development and release instructions](../AGENTS.md#steam-development-and-release), then follow the current storefront's review checklist and record the results against the criteria above.

**Verification** — Pending an authorized release candidate.

## Adding a task

Copy this block. Use criteria that someone can check through a test, a playthrough, or inspection of the deliverable.

```markdown
## GAME-NNN · Task title

- **Milestone** — Link to the milestone, if applicable.
- **Status** — Planned
- **Dependencies** — Task IDs, design links, or prerequisites.

**Scope** — What this task delivers.

**Acceptance criteria**

- [ ] Observable outcome.

**How to verify** — List feature-specific commands or manual steps with the behavior they check. Link to shared commands or existing procedures where applicable.

**Verification** — Record the commands or procedures used, their outcomes and any criteria still pending.

**Test passes** — When comparing iterations, follow the [version control guidance](../AGENTS.md#version-control-and-test-passes). For each pass, record its ID, baseline, changes, exact code and asset versions or build ID, how to run or select it, results, and status. Record which pass the developer selected once decided.

**Blockers** — Record what is blocked and what would unblock it.

**Handoff** — Keep the [handoff block](../AGENTS.md#handoff) current during longer tasks and when passing unfinished work to another agent or session.
```
