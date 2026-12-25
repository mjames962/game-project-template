# Template changelog

Use these entries to decide which changes to apply to an existing game. See [how to update a game](README.md#update-an-existing-game).

## Recent changes

- Add asset checks for common mistakes to the [3D asset](docs/3D_ASSETS.md#check-an-asset) and [2D art](docs/2D_ART.md#check-an-asset) guidance, and a [3D performance](docs/3D_ASSETS.md#performance) section. Existing games can add them to the files they already have, keeping their recorded conventions.

- Add rules for [what to commit](AGENTS.md#version-control-and-test-passes), including `.gitignore` and `.gitattributes`. Existing games should check line ending changes before applying them to tracked files.

- [Pin tool versions](docs/TESTING.md#tool-versions) and upgrade them as separate, verified tasks.

- Protect [hidden information](docs/TESTING.md#hidden-information) in multiplayer games and check what each recipient receives. Games with their own procedure can keep it.

- Add optional [3D asset](docs/3D_ASSETS.md) and [2D art](docs/2D_ART.md) conventions covering project choices and asset checks, with budgets for 3D. Games should copy the files they need and their rows in AGENTS.md, keeping any conventions they have already recorded.

- Add rules for [editing and storing binary files](AGENTS.md#asset-sources-and-exports). They apply to all games, including audio files.

- [Check provider and model budget](docs/SCHEDULING.md) before scheduling a run or delegating part of it, and put a time limit on waiting for delegated work to start. Add both rules to the scheduling guidance.

- Add guidance on [organizing files](AGENTS.md#organizing-files) for any engine or toolchain. Feature and trial notes go in `docs/features/`. Existing games can move their notes, or record where they keep them.

- Shorten AGENTS.md by moving [scheduling](docs/SCHEDULING.md), [release](docs/RELEASE.md) and [test pass](docs/TESTING.md#test-passes) rules into documents read when needed. Copy these files with the new AGENTS.md. Agents now delegate only when it helps, small fixes need no task file, and hourly continuation checks run only on request.

- Keep [one file per task](docs/TASKS.md) in `docs/tasks/`, named after its outcome, with an owner. Existing games can keep their current IDs as file names or leave completed records where they are; update links to any task you move.

- [Choose providers, models and reviewers](AGENTS.md#choose-models-and-reviewers) to suit each assignment, with cross-provider review of consequential changes where available.

- [Attribute commits](AGENTS.md#version-control-and-test-passes) to the responsible developer's private GitHub identity and record the AI tool and model in a co-author trailer.

- [Keep commits focused and self-contained](AGENTS.md#version-control-and-test-passes) by staging only the intended edits, reviewing the staged diff, and checking links and dependencies against the destination revision.

- List [Git as part of the toolchain](AGENTS.md#version-control-and-test-passes), pending approval in each project. When adopting this guidance, keep any approval the receiving project has already recorded.

- [Plan time-budgeted runs](docs/SCHEDULING.md#choose-the-run-type) with optional continuation checks, repeated development cycles, explicit early-stop criteria and an end-of-run time and coverage report.

- Account for the [available budget](AGENTS.md#work-within-the-available-budget) on every task. Checkpoint longer work and save a handoff before a limit interrupts unfinished work.

- Keep the latest and previous verified local builds plus named comparison baselines. Verify replacements before retiring older exports. Periodically review duplicate assets and installer archives while preserving reproducible builds. See the [version control guidance](AGENTS.md#version-control-and-test-passes) and [test pass retention guidance](docs/TESTING.md#closing-and-retaining-test-passes).

- Add an optional [item and interaction catalogue](docs/catalogue/README.md) for games with many interacting items or actions. Existing games can adopt the directory and the catalogue guidance in AGENTS.md and docs/TESTING.md independently of other template changes.

- Document time zone preferences, machine checks, temporary OS setting changes, and status reports for scheduled work. Continue independent work while the developer is away and defer only critical decisions that require their input.
- Document how to isolate whitebox playtests and require explicit developer approval before integrating experimental changes into the main game.
- Select checks based on the change and affected behavior. Run the full suite when the project workflow or release criteria require it.
- Check incoming links when tailoring starter sections and verify the first game setup from a fresh checkout.
- Confirm the active version before comparing passes, distinguish current checks from earlier evidence, and report delivery status per repository. Keep maintenance history outside the files copied into new games.
- Define milestone scope boundaries, time-box exploratory tasks, capture regression checks, and record what should trigger a review of known limitations.
- Add a test index with separate smoke, multiplayer, and packaging checks. Label the evidence from each kind of run.
- Record how to rebuild retained test passes and how to identify the exact package used in an external playtest.
- Keep the starter milestone and tasks optional. Keep template maintenance history out of the game's tasks.
- Document accessibility questions, compatibility checks for existing saves and settings, and verification from editable asset through packaged build.
