# Tasks

This register owns task status and verification. Use stable IDs such as `GAME-001`. Link each task to its [milestone](ROADMAP.md) and relevant [design](GAME_DESIGN.md). If this register grows, move records to individual files and keep an index here.

| Status | Meaning |
| --- | --- |
| Planned | Work is queued. |
| In progress | Work has started and can continue. |
| Blocked | Work or verification is waiting on a named dependency. |
| Done | All acceptance criteria have been verified. |

## GAME-001 · Build a playable core loop

- **Milestone** — [M01 · First playable core loop](ROADMAP.md#m01--first-playable-core-loop)
- **Status** — Planned
- **Dependencies** — Define the [core loop](GAME_DESIGN.md#core-loop) and choose a toolchain.

**Acceptance criteria**

- [ ] A playthrough using the normal game entry point meets the linked milestone's completion criteria.

**How to verify** — From the normal game entry point, play through the core loop and check each milestone criterion. Add the exact launch and feature verification steps once the toolchain is chosen.

**Verification** — Pending.

**Blockers** — None recorded.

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

**Blockers** — Record what is blocked and what would unblock it.

**Handoff** — Keep the [handoff block](../AGENTS.md#handoff) current during longer tasks and when passing unfinished work to another agent or session.
```
