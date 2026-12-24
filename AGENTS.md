# Project instructions

## Start here

Read this file at the start of any implementation or review. Use the table to find the source for each question you need to resolve. Search for the relevant task ID, heading, or term and read the matching section. Follow a link only when it provides context needed to implement or verify the change.

| Document | Consult when you need |
| --- | --- |
| [Game design](docs/GAME_DESIGN.md) | Intended player experience or behavior affected by the work |
| [Optional item and interaction catalogue](docs/catalogue/README.md) | Cross-system item uses, actions and related checks when the game uses a catalogue |
| [3D assets](docs/3D_ASSETS.md) | Models, rigs, animations and their textures, when the game uses 3D assets |
| [2D art](docs/2D_ART.md) | Sprites, tiles, backgrounds, UI art and 2D animation, when the game uses 2D art |
| [Roadmap](docs/ROADMAP.md) | Milestone scope, sequencing, or completion criteria |
| [Tasks](docs/TASKS.md) and [task files](docs/tasks/) | Task ownership, scope, status, acceptance criteria, verification, or the template for adding a task |
| [Testing](docs/TESTING.md) | Which shared checks to run, what verification establishes, and how to compare test passes and retain builds |
| [Decision records](docs/decisions/) | The rationale or constraints behind a lasting choice |
| [Scheduling](docs/SCHEDULING.md) | Scheduled, overnight or unattended runs |
| [Release](docs/RELEASE.md) | Release candidates, Steam integration and storefront disclosure |
| This file | Repository workflow and verification commands |

Consult the relevant project docs for design decisions. Agents must not make design decisions on their own. If the intended behavior is unclear, missing, or disputed after checking the docs, ask the user to clarify before proceeding with the affected work. During unattended work, follow the [return-time rules](docs/SCHEDULING.md#defer-decisions-until-the-developer-returns). Record the clarified decision in the document that owns it.

Verify that relevant docs accurately describe the game and clearly identify planned behavior. When you find an inconsistency, check the game and the documented intent. Correct stale or inaccurate docs and fix implementation that diverges from confirmed intent when the fix is in scope. Report inconsistencies you cannot fix within the scope of the task, including during read-only reviews.

Link to the document that owns a fact. When two records disagree, check the relevant history and task context. Surface any unresolved conflict and keep affected tasks open until their criteria can be verified.

Use the catalogue when item uses or interacting systems become difficult to track in the design and tasks alone. An empty index needs no upkeep. When active, search by item, action or ID before adding a scenario. Update only affected rows, cite IDs in the owning task and [check catalogue edits](docs/catalogue/README.md#check-edits). Starter examples are not design decisions.

## Make a change or run a review

Do the work directly unless delegating clearly saves time or adds a needed check. Delegation uses extra budget. Run independent assignments in parallel where practical. For each delegate, specify the scope, files they own and expected verification. [Choose the provider, model and reasoning effort](#choose-models-and-reviewers) for each assignment. The lead coordinates shared dependencies, integrates the work and verifies the combined result.

1. Find the task by ID, its file name in [docs/tasks/](docs/tasks/), and [claim it](docs/TASKS.md#ownership). For new project work, create a task with a clear outcome and observable acceptance criteria. Small fixes that do not change behavior, such as typos and broken links, need no task file. Put the check you ran in the commit message or completion summary. The co-author trailer is enough AI record unless the fix changes shipped content. For a read-only review, use an existing task or identify the relevant design sections in the review.
2. Read the relevant design and decision records. Use the task's verification commands and the baseline checks below where applicable.
3. Implement within the task's scope, or review the implementation against the same criteria. Check the behavior through the normal player or developer workflow where practical.
4. Record [verification evidence](docs/TESTING.md#recording-evidence) in the task when updating project files. Record unverified criteria and their blockers. A read-only review reports this evidence in its findings.
5. Update the design alongside any change to intended behavior. Use **Current build** and **Planned** labels in design sections that mix the two. Keep play instructions in the player guide and record the rationale for lasting choices in decision records.
6. Mark the task done once its acceptance criteria are verified. For [time-budgeted work](docs/SCHEDULING.md#choose-the-run-type), continue the run across completed tasks. Publish player-facing docs with the implementation they describe. For a docs-only commit or pull request, verify descriptions of playable behavior and commands against the destination branch and what the change will include.

### Choose models and reviewers

- The lead may use any model the runner makes available, including models from other providers. Use only providers the developer has enabled, and follow the [software approval rules](#software-access-and-approvals) before adding one. Share only what the assignment needs, under the [security and personal data rules](#security-and-personal-data).
- For each assignment, consider which provider and model suit the job, and how much reasoning effort it needs. Weigh the task's difficulty and risk, the model's strengths and tool access, and the [available budget](#work-within-the-available-budget). Use lighter models and lower effort for routine work, and stronger ones where mistakes are costly or hard to detect.
- Review consequential changes with a model from a different provider than the author's when one is available, to catch what the author may have missed. Small, low-risk edits do not need a separate review. Give the reviewer the requirements and the change, not the author's conclusions. The lead checks each finding before acting on it. If no other provider is available, say so and use the best reviewer there is.
- Record the providers and models used for delegated work and reviews with the task's verification evidence.

### Work within the available budget

- For every task, check any developer-set run budget and any remaining provider usage the runner makes available. Recheck at meaningful checkpoints on longer tasks, especially before starting a costly step.
- For work that may outlast the run, save a [handoff](#handoff) early and update it as you finish each stage. When remaining usage is unknown, work in small steps so an abrupt cutoff leaves a usable checkpoint. Brief tasks need a handoff only if interrupted with work remaining.
- If a warning or the remaining allowance suggests the next step may exceed a limit, pause and save the handoff in the owning task while you still can. Record the limit or warning, the reset time and time zone if known, what was verified, and the first step to take after capacity returns. Keep the task open and use the handoff on the next authorized run.

### Challenge consequential assumptions

If a request depends on an assumption that conflicts with the current build, confirmed design, or available evidence, flag the assumption and explain how it affects the outcome. Suggest an alternative when you have one. If resolving the issue requires a design decision, ask the developer and continue any independent work.

## Version control and test passes

Git is part of the expected [project toolchain](#software-access-and-approvals) but needs the developer's approval in each project. While its entry there is pending, ask before using it, then record who approved it, the date and the duration. Once approved, use it for authorized project work without asking again. The approval covers status, diffs, history, branches, worktrees, staging, commits and remote operations within the task's scope. The approval does not itself authorize publishing changes, rewriting shared history or discarding another contributor's work.

- Before editing, check the current branch or worktree, the base revision, and any existing changes. Preserve other contributors' edits, coordinate overlapping work, and keep commits focused with messages that describe the change. Get the developer's approval before rewriting shared history or discarding someone else's work.
- Commit under the identity of the developer responsible for the work, using the name they choose and their private GitHub address (`ID+username@users.noreply.github.com`). Before the first commit in a clone, check `git config user.name` and `git config user.email`. If either is missing or names a tool or another person, ask the developer and set it for that repository. Never commit a personal email address unless the developer asks for it.
- When AI helped with a commit, add one trailer per tool to the end of its message, in the form `Co-Authored-By: <tool and model> <address>`, for example `Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>`. Name the model when known. Use the provider's attribution address, or `<tool>@local.invalid` if there is none. Add no AI trailer to work done without AI. This does not replace the [AI contribution records](#ai-content-and-storefront-disclosure).
- Commit sources and the metadata the engine needs, such as Godot `.import` and `.uid` files or Unity `.meta` files. Leave out engine caches, build output and local settings. When choosing the toolchain, add a `.gitignore` for them and a `.gitattributes` that sets line endings and marks binary types.
- Stage only the files and hunks that belong to the commit. Use `git add -p` when a file contains both in-scope and unrelated edits. Leave unrelated work and existing staged changes intact.
- Before committing, review `git diff --cached` to confirm the staged content matches the intended scope. Run `git diff --cached --check` for whitespace errors.
- Verify that the proposed commit works with the destination branch and any earlier commits it depends on. Check that referenced files, documentation links and required changes are present in that combined revision. For behavior changes, verify from that revision when unrelated local edits could affect the result.
- Before creating, comparing or retiring test passes or local builds, follow the [test pass guidance](docs/TESTING.md#test-passes). Verify a replacement before retiring an older build.
- Keep experimental changes isolated during [whitebox playtesting](docs/TESTING.md#whitebox-playtesting). Get explicit developer approval before integrating any of those changes into the main game. Record the approved pass and scope in the owning task.

## Organizing files

- Follow the engine's or toolchain's conventions first.
- Group files by the feature or area they belong to when a folder becomes hard to scan. Keep files that change together close to each other.
- Keep project-wide documents directly in `docs/`, and notes about a single feature or trial in `docs/features/`.
- Record where new files belong when you add or reorganize a folder.
- Move files as their own task. Use the engine's tools where moving by hand can break references, then check links and paths and run the affected tests. Don't reorganize as part of an unrelated task.

## Code quality and performance

- Prefer simple, readable implementations with clear responsibilities and data ownership. Reuse existing code where it fits, and structure changes so foreseeable growth or new features can be handled without rewriting unrelated systems. Add abstractions when they solve a concrete need.
- Consider how work grows with player count, world size, or content volume. Pay particular attention to per-frame work, physics, and network updates. Measure suspected bottlenecks under representative conditions when practical, and verify that significant optimizations preserve expected behavior.
- In multiplayer games with hidden information, send each client only what its player is allowed to know. Hiding it in the interface is not enough. After changing what is sent, [check what each recipient receives](docs/TESTING.md#hidden-information).
- When changing save formats, settings, or identifiers stored in persistent data, check what happens to data from the previous build. Where practical, test loading representative older saves or settings and verify any migration preserves player progress and preferences. Flag a planned compatibility break to the developer before implementing it.

## Asset sources and exports

When creating or updating an exported asset, record the editable source and revision, the export command or settings, and the imported file or resource the game actually loads. After re-exporting, verify the updated asset through the relevant scene or normal game entry point.

Binary files such as art, models and audio usually cannot be merged. Record who is editing a source file in its [task](docs/TASKS.md#ownership) before changing it. Choose storage for large binary files before committing them, since moving them out of Git history later means rewriting it. Record the choice in a [decision record](docs/decisions/). Git LFS and other storage tools need [approval](#software-access-and-approvals) first.

## Localization

- Plan for multiple languages by default, even if early builds use one language. Record the source language, fallback, and any confirmed release languages in the [game design](docs/GAME_DESIGN.md#project-overview). The developer decides which languages to ship.
- For software games, put localizable player-facing text in the project's localization resources using stable keys. For printed or other static materials, keep editable text available for each language. Give translators complete messages and clear placeholders. Use locale-aware formatting and plural rules where applicable. Keep translated text separate from gameplay identifiers, saved data keys, and network fields.
- Allow layouts to wrap and expand. Check font coverage, character shaping, and text direction for the intended languages. Keep text in artwork and video editable or provide a way to replace or subtitle it.
- When changing player-facing UI, check for missing translations and clipped text using a secondary locale or pseudolocalization where practical. Before release, verify that advertised languages are available and usable in the build.

## Third-party tools and assets

- When you identify a recurring bottleneck, manual step, or quality issue, suggest a plugin or tool if it offers a clear improvement. Include free and open-source options where they fit. Explain which step the tool would improve, the setup and maintenance it requires, and any licensing, data access, or redistribution implications. Keep working with the approved toolchain where practical and follow the [software approval rules](#software-access-and-approvals) before installing, connecting, or using a tool outside it.
- Before using a third-party tool, dependency, or asset, check the applicable terms from the publisher or rights holder. Check the version and source you are using, and confirm the terms cover the intended use. Include fonts, audio, reference material, and assets made or modified with external tools. Check terms for the tool, input assets, and generated output where they apply.
- Record the source, version or asset identifier, license or terms, permitted use, and any restrictions in the task or a linked third-party notice. Preserve required license texts and attribution. Satisfy applicable obligations for modifications, source availability, and redistribution when sharing source or packaging builds.
- Before committing third-party material, including to a private repository, or sharing it in a build, confirm that the intended recipients and distribution are permitted. If terms are missing or unclear, pause the affected use or sharing and ask the user to clarify. Use a confirmed alternative where the task allows it.

## Security and personal data

- Treat user and playtester data as confidential. Access and use only what is needed for the authorized task, restrict who can see it, and retain it only as long as needed for that purpose. Use synthetic data for tests and examples where practical.
- Before committing, pushing, or sharing files, check the staged changes or deliverable and confirm the destination and who can access it. Review logs, screenshots, recordings, test fixtures, and builds for personal data and secrets. Keep credentials and unauthorized personal data out of repositories, including private ones. Use the approved secret-entry mechanism or an existing credential helper for credentials.
- If you are unsure how to handle personal data, consult the [EU General Data Protection Regulation (GDPR)](https://eur-lex.europa.eu/legal-content/ENG/ALL/?uri=celex%3A32016R0679) and the [European Commission's GDPR guidance](https://commission.europa.eu/law/law-topic/data-protection/information-business-and-organisations/principles-gdpr_en). If the permitted purpose, access, sharing, or retention remains unclear, pause that part of the task and ask the user to clarify.
- If personal data or credentials may have been exposed, pause further sharing and promptly alert the user. Report what category of data was involved and where it appeared without reproducing the sensitive contents.

## Release and storefront

Before preparing a release candidate, storefront materials or Steam integration, follow the [release checks](docs/RELEASE.md). Leave agreement acceptance and store submission to the authorized publisher. Confirm design changes with the developer before adding a Steam dependency.

## AI content and storefront disclosure

- Record AI contributions in the owning task or a linked asset record as the work happens. Identify the asset or feature, tool and model or version where known, how AI contributed, relevant input sources and usage terms, and whether the output is local-only, intended for the release or store materials, or generated during play.


## Software access and approvals

- Use software on the developer's machine only for authorized development work on this project. The documented project toolchain may be used for its stated project purposes. Leave unrelated applications, services, accounts, and data alone.
- Ask the developer for permission before accessing or using any software outside the project toolchain, even if it would help with the task. State which software you need, why you need it, and what it would access or change. Wait for explicit approval before using it. Installation or availability alone does not grant permission.
- Record each explicit approval below with the software name, permitted use, access scope, approval date, and any time limit. A one-time approval applies only to the named task. Ask again for a new use outside the recorded scope or after approval expires. Mark expired or revoked entries accordingly.

### Developer-approved additional software

| Software | Approved purpose and access scope | Approved by and date | Duration or status |
| --- | --- | --- | --- |
| [Git](https://git-scm.com/), including Git for Windows | Version control for this repository, its worktrees and configured remotes. GPL-2.0, no redistribution. | _Pending_ | Pending developer approval |

## Scheduling and unattended work

Before scheduling, starting or resuming an unattended run, follow the [scheduling guidance](docs/SCHEDULING.md). Get the developer's approval before changing OS settings. Never work past a run's hard stop.

## Handoff

For longer tasks, start this block in the task record once the approach and next step are clear. Refresh it after meaningful implementation progress, when verification produces results, and when a blocker or decision changes the next step. Save the current state before starting a long-running check or waiting on a dependency, and refresh it before passing unfinished work to another agent or session. Keep one current block so work can resume even if the session stops unexpectedly.

In the handoff and completion summary, report delivery status for each affected repository.

```markdown
**Handoff**
- **Task** — ID, current status and remaining acceptance criteria.
- **Changes** — Completed work and files touched in this pass.
- **Delivery** — Repository and branch or revision. State whether the changes are local and uncommitted, committed locally, or pushed. If pushed, identify the destination branch.
- **Existing edits** — Relevant changes already in the worktree and any overlap to check.
- **Verification** — Commands run and outcomes, plus checks still pending. For comparison work, name the active test pass and link to the recorded versions and results.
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
| Run baseline checks | Fill in and use the [test index](docs/TESTING.md). |
| Build a playable version | _To fill in_ |

Run the task's required checks and use the [test-selection guidance](docs/TESTING.md#selecting-checks) to cover the behavior affected by the change. For multiplayer games, run the relevant multiplayer checks when networked behavior changes or the acceptance criteria require multiplayer evidence. Record commands and outcomes in the task. For manual checks, record the steps, environment and observed result.

### Verify the first setup

Once the template has been adapted to a game, use a fresh checkout to verify that someone following only the project docs can find the intended design, complete the available setup, start the game, and run or follow the first documented check. Make any missing prerequisites, assets, settings, or steps explicit. If the game has no playable build or check yet, verify what is available and record the remaining steps as pending in the owning task.
