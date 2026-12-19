# Roadmap

Use the roadmap to define milestone order and completion outcomes. The [game design](GAME_DESIGN.md) defines intended behavior. The [task register](TASKS.md) tracks work and verification.

When part of a milestone is playable, add a **Current build** note that links to its verification and calls out remaining criteria. Keep the completion criteria as the target for the milestone.

## M01 · First playable core loop

**Outcome** — A player can complete one pass through the game's main experience.

**Scope boundary** — Include the interactions and feedback needed to complete that pass. Identify which related features can be scheduled for a later milestone.

**Completion criteria**

- The player can enter the game and reach the main interaction.
- The game responds to that interaction with a meaningful result.
- The player reaches a clear end, continuation, or repeat point.

**Tasks** — [GAME-001 · Build a playable core loop](TASKS.md#game-001--build-a-playable-core-loop)

## Storefront release readiness

Use the distribution plan recorded in the [game design](GAME_DESIGN.md#project-overview). If a release is planned, schedule [release verification](TASKS.md#game-002--verify-storefront-release-readiness) when a candidate for the chosen distribution method is available.

## Adding a milestone

Copy this block and place it in delivery order. Keep the completion criteria observable and link each task to its record.

```markdown
## MNN · Milestone name

**Outcome** — What will be possible once this milestone is complete?

**Scope boundary** — What must be included to reach the outcome, and which related work can wait?

**Completion criteria**

- Observable condition.

**Tasks** — Links to task records.
```
