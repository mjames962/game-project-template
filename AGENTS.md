# Project instructions

## Start here

Read this file at the start of any implementation or review. Use the table to find the source for each question you need to resolve. Search for the relevant task ID, heading, or term and read the matching section. Follow a link only when it provides context needed to implement or verify the change.

| Document | Consult when you need |
| --- | --- |
| [Game design](docs/GAME_DESIGN.md) | Intended player experience or behavior affected by the work |
| [Roadmap](docs/ROADMAP.md) | Milestone scope, sequencing, or completion criteria |
| [Tasks](docs/TASKS.md) | Task scope, status, acceptance criteria, verification, or the template for adding a task |
| [Decision records](docs/decisions/) | The rationale or constraints behind a lasting choice |
| This file | Repository workflow and verification commands |

Consult the relevant project docs for design decisions. Agents must not make design decisions on their own. If the intended behavior is unclear, missing, or disputed after checking the docs, ask the user to clarify before proceeding with the affected work. Record the clarified decision in the document that owns it.

Verify that relevant docs accurately describe the game and clearly identify planned behavior. When you find an inconsistency, check the game and the documented intent. Correct stale or inaccurate docs and fix implementation that diverges from confirmed intent when the fix is in scope. Report inconsistencies you cannot fix within the scope of the task, including during read-only reviews.

Link to the document that owns a fact. When two records disagree, check the relevant history and task context. Surface any unresolved conflict and keep affected tasks open until their criteria can be verified.

## Make a change or run a review

For game work with independent assignments, delegate by default and run assignments in parallel where practical. Handle small edits and tightly coupled changes directly. For each delegate, specify the scope, files they own and expected verification. Choose an available model and reasoning effort suited to the task. The lead coordinates shared dependencies, integrates the work and verifies the combined result.

1. Find the task by ID. For new project work, create a task with a clear outcome and observable acceptance criteria. For a read-only review, use an existing task or identify the relevant design sections in the review.
2. Read the relevant design and decision records. Use the task's verification commands and the baseline checks below where applicable.
3. Implement within the task's scope, or review the implementation against the same criteria. Check the behavior through the normal player or developer workflow where practical.
4. Record the checks and outcomes in the task when updating project files. Record unverified criteria and their blockers. A read-only review reports this evidence in its findings.
5. Update the design alongside any change to intended behavior. Use **Current build** and **Planned** labels in design sections that mix the two. Keep play instructions in the player guide and record the rationale for lasting choices in decision records.
6. Mark the task done once its acceptance criteria are verified. Include the relevant documentation updates with the implementation when committing or opening a pull request.

## Code quality and performance

- Prefer simple, readable implementations with clear responsibilities and data ownership. Reuse existing code where it fits, and structure changes so foreseeable growth or new features can be handled without rewriting unrelated systems. Add abstractions when they solve a concrete need.
- Consider how work grows with player count, world size, or content volume. Pay particular attention to per-frame work, physics, and network updates. Measure suspected bottlenecks under representative conditions when practical, and verify that significant optimizations preserve expected behavior.

## Third-party tools and assets

- Before using a third-party tool, dependency, or asset, check the applicable terms from the publisher or rights holder. Check the version and source you are using, and confirm the terms cover the intended use. Include fonts, audio, reference material, and assets made or modified with external tools. Check terms for the tool, input assets, and generated output where they apply.
- Record the source, version or asset identifier, license or terms, permitted use, and any restrictions in the task or a linked third-party notice. Preserve required license texts and attribution. Satisfy applicable obligations for modifications, source availability, and redistribution when sharing source or packaging builds.
- Before committing third-party material, including to a private repository, or sharing it in a build, confirm that the intended recipients and distribution are permitted. If terms are missing or unclear, pause the affected use or sharing and ask the user to clarify. Use a confirmed alternative where the task allows it.

## Handoff

For longer tasks, start this block in the task record once the approach and next step are clear. Refresh it after meaningful implementation progress, when verification produces results, and when a blocker or decision changes the next step. Save the current state before starting a long-running check or waiting on a dependency, and refresh it before passing unfinished work to another agent or session. Keep one current block so work can resume even if the session stops unexpectedly.

```markdown
**Handoff**
- **Task** — ID, current status and remaining acceptance criteria.
- **Changes** — Completed work and files touched in this pass.
- **Existing edits** — Relevant changes already in the worktree and any overlap to check.
- **Verification** — Commands run and outcomes, plus checks still pending.
- **Next step** — The first concrete action to resume.
- **Blockers or decisions** — What is needed, from whom, and which work depends on it.
```

Check the worktree and linked task when resuming.

## Project commands

Fill in the shared commands when the project chooses a toolchain. Include prerequisites or manual steps needed to reproduce a check. Put feature-specific procedures in the applicable [task record](docs/TASKS.md) and state what each procedure verifies.

| Purpose | Command or procedure |
| --- | --- |
| Set up the project | _To fill in_ |
| Run or play the game locally | _To fill in_ |
| Run baseline checks | _To fill in_ |
| Build a playable version | _To fill in_ |

Run the task's checks and select baseline checks for the shared behavior affected. For multiplayer games, run the relevant multiplayer checks when networked behavior changes or the acceptance criteria require multiplayer evidence. Record commands and outcomes in the task. For manual checks, record the steps, environment and observed result.
