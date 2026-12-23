# Roadmap

Use the roadmap to define milestone order and completion outcomes. The [game design](GAME_DESIGN.md) defines intended behavior. The [task files](tasks/) track work and verification, as [Tasks](TASKS.md) describes.

When part of a milestone is playable, add a **Current build** note that links to its verification and calls out remaining criteria. Keep the completion criteria as the target for the milestone.

## M01 · First playable core loop

**Outcome** — A player can complete one pass through the game's main experience.

**Scope boundary** — Include the interactions and feedback needed to complete that pass. Identify which related features can be scheduled for a later milestone.

**Completion criteria**

- The player can enter the game and reach the main interaction.
- The game responds to that interaction with a meaningful result.
- The player reaches a clear end, continuation, or repeat point.

**Tasks** — [Build a playable core loop](tasks/playable-core-loop.md)

## Storefront release readiness

Use the distribution plan recorded in the [game design](GAME_DESIGN.md#project-overview). If a release is planned, schedule [release verification](tasks/storefront-release-readiness.md) when a candidate for the chosen distribution method is available.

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
