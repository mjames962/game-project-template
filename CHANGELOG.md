# Template changelog

Use these entries to decide which changes to apply to an existing game. See [how to update a game](README.md#update-an-existing-game).

## Recent changes

- Keep [one file per task](docs/TASKS.md) in `docs/tasks/`, named after its outcome, with an owner. Existing games can keep their current IDs as file names or leave completed records where they are; update links to any task you move.
<!--
One file per task. Status: Done.
Acceptance: Separate files with named owners, optional GitHub issues, no shared index and working links.
Verification: Checked relative links and headings; the only flag is the code-formatted placeholder in the
catalogue guide. The catalogue validator passed. Claude Code made the change.
-->

<!--
GAME-012 · Attribute template commits to the maintainer. Status: Done.
Maintenance only; nothing to adopt. Rewrote main so 17 commits carry the
maintainer's GitHub identity and a Codex co-author line. Trees, dates and
subjects matched the originals, and cited hashes were updated. Claude Code
performed the rewrite.
-->

- [Choose providers, models and reviewers](AGENTS.md#choose-models-and-reviewers) to suit each assignment, with cross-provider review of consequential changes where available.
<!--
GAME-014 · Model and reviewer selection. Status: Done.
Acceptance: Cover provider, model and effort choice, enabled providers, shared data, budget and cross-provider review.
Verification: Reviewed the guidance against the existing approval, security and budget rules and checked the links.
-->

- [Attribute commits](AGENTS.md#version-control-and-test-passes) to the responsible developer's private GitHub identity and record the AI tool and model in a co-author trailer.
<!--
GAME-013 · Default commit attribution. Status: Done.
Acceptance: Cover developer identity, private email, missing configuration and AI co-author trailers.
Verification: Reviewed the guidance against this repository's configuration and checked the links.
-->

- [Keep commits focused and self-contained](AGENTS.md#version-control-and-test-passes) by staging only the intended edits, reviewing the staged diff, and checking links and dependencies against the destination revision.
<!--
GAME-011 · Keep commits focused and self-contained. Status: Done.
Acceptance: Cover staging only intended files and hunks, reviewing the staged
diff, and checking links and dependencies on the intended base.
Verification: Reviewed the instructions on main at 3ec3b16. Walked through a
mixed-edit file and a link to an uncommitted change. Checked the staged diff and
its whitespace. Codex assisted with internal documentation.
-->
<!--
GAME-010 · Clarify decision timing for unattended work. Status: Done.
Acceptance: Require the return date, time and zone in the task, handoff and
prompts, and defer only decisions requiring the developer while other work goes on.
Verification: Reviewed the edits on main at fc151c0. Walked through routine tuning,
an unresolved design choice and a report due before the developer returns.
git diff --check passed. Codex assisted with drafting and verification.
-->

- List [Git as part of the toolchain](AGENTS.md#version-control-and-test-passes), pending approval in each project. When adopting this guidance, keep any approval the receiving project has already recorded.
<!--
GAME-015 · Ship the Git approval as pending. Status: Done.
The developer's approval of Git for this template repository (2026-12-22,
permanent until revoked) still applies here and is recorded only in this note.
Verification: Checked that the toolchain sentence and table row agree.
-->
GAME-009 · Permanent Git approval. Status: Done.
Acceptance: Allow routine Git use without repeated software approval and preserve task-specific permissions.
Verification: Reviewed the approval scope on main at b095ee4 and checked the Git version, links and whitespace.
-->

- [Plan time-budgeted runs](AGENTS.md#choose-the-run-type) with independent continuation checks, repeated development cycles, explicit early-stop criteria and an end-of-run time and coverage report.
<!--
GAME-008 · Prevent premature completion of time-budgeted runs. Status: Done.
Acceptance: Distinguish deadlines and working windows, define recovery checks,
repeat useful work, limit early stops and account for unused time.
Verification: Local main at bc55527. Walked through early completion, idle recovery,
active work, temporary limits and late triggers. PowerShell checked the new
headings, links, task fields and policy consistency. No live run scheduled.
-->

- Account for the [available budget](AGENTS.md#work-within-the-available-budget) on every task. Checkpoint longer work and save a handoff before a limit interrupts unfinished work.
<!--
GAME-007 · Document budget-aware scheduled handoffs. Status: Done.
Acceptance: Cover visible limits, unknown usage, and resuming paused work
across routine and scheduled tasks, with lightweight handling of brief work.
Verification: Inspected local edits on main at ea6fb5f against these cases.
Budget, scheduling and handoff links resolved and git diff --check passed.
-->

- Keep the latest and previous verified local builds plus named comparison baselines. Verify replacements before retiring older exports. Periodically review duplicate assets and installer archives while preserving reproducible builds. See the [version control guidance](AGENTS.md#version-control-and-test-passes) and [test pass retention guidance](docs/TESTING.md#closing-and-retaining-test-passes).
<!--
GAME-006 · Document build and variant retention. Status: Done.
Acceptance: Define the default local build pair, limit extra test builds to
active comparisons, and document safe retirement of superseded variants.
Verification: Inspected the local edits on main at a86bf5d. Confirmed the
retention criteria and release exceptions, resolved all five affected links
to their headings, and checked the four edited files for trailing whitespace
and conflict markers with PowerShell. Git CLI was unavailable.

GAME-006 follow-up · Verify replacements and review storage. Done.
Keep both verified builds if a candidate fails. Protect named baselines and
check recoverability before clearing duplicate assets or installer archives.
Codex assisted with template documentation only, using developer guidance.
Local main a86bf5d with existing GAME-006 edits. PowerShell checked all seven
links to the retention and version control headings across the four edited
files, the policy text, trailing whitespace and conflict markers.
-->

- Add an optional [item and interaction catalogue](docs/catalogue/README.md) for games with many interacting items or actions. Existing games can adopt the directory and the catalogue guidance in AGENTS.md and docs/TESTING.md independently of other template changes.
<!--
GAME-005 · Reusable item and interaction catalogue. Status: Done.
Acceptance: Keep the starter inactive, support category lookup and stable IDs,
and verify the optional checker with empty, populated and invalid examples.
Verification: Local main at f30bf60 with uncommitted edits. Codex GPT-6.3
Astra adapted the developer's existing catalogue workflow and checker for
reusable project documentation. Verified all five incoming links, the
inactive index and a temporary copy using the gardening example (two
scenarios, six local links). Windows PowerShell rejected duplicate IDs,
duplicate categories, missing anchors, invalid states and missing evidence
links. No game-specific content or runtime dependency required.
-->

- Document time zone preferences, machine checks, temporary OS setting changes, and status reports for scheduled work. Continue independent work while the developer is away and defer only critical decisions that require their input.
<!--
GAME-004 · Document scheduling and unattended work. Status: Done.
Acceptance: Ask for the developer's time zone preference, check the execution
machine for interruptions, ask about restoring changed settings, continue
independent work while deferring only critical decisions that need the
developer, and report the outcome with enough detail to resume work.
Verification: Inspected the guidance and both scheduling links in the main
worktree based on 55aa638. Checked that the decision rule preserves required
approvals and directs independent work to continue. git diff --check passed.
No run was scheduled.
-->
- Document how to isolate whitebox playtests and require explicit developer approval before integrating experimental changes into the main game.
<!--
GAME-003 · Document the whitebox playtest approval workflow. Status: Done.
Acceptance: Explain isolation, require explicit developer approval before integration,
and record how to verify the approved change in the main game.
Verification: Inspected the local edits to AGENTS.md and docs/TESTING.md on main,
based on 55aa638. All three criteria were present, both cross-links resolved to
their headings, and git diff --check passed. This template has no playable build.
-->
- Select checks based on the change and affected behavior. Run the full suite when the project workflow or release criteria require it.
- Check incoming links when tailoring starter sections and verify the first game setup from a fresh checkout.
- Confirm the active version before comparing passes, distinguish current checks from earlier evidence, and report delivery status per repository. Keep maintenance history outside the files copied into new games.
- Define milestone scope boundaries, time-box exploratory tasks, capture regression checks, and record what should trigger a review of known limitations.
- Add a test index with separate smoke, multiplayer, and packaging checks. Label the evidence from each kind of run.
- Record how to rebuild retained test passes and how to identify the exact package used in an external playtest.
- Keep the starter milestone and tasks optional. Use the active-task index to find ongoing work without copying template maintenance history.
- Document accessibility questions, compatibility checks for existing saves and settings, and verification from editable asset through packaged build.
