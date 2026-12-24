# Test index

Use the [project commands](../AGENTS.md#project-commands) to set up the toolchain. List shared checks here by the kind of change they cover. Keep scenario-specific steps and results in the [owning tasks](TASKS.md).

Once shared checks are available, document one command here for a short, repeatable smoke suite. Identify which checks it runs, where it saves each result, and how it reports failure. Document longer multiplayer rehearsals and packaging checks separately when they apply.

| When a change affects | Shared check or procedure |
| --- | --- |
| Game rules or persistent data | _Add the quick rules, save, or settings checks that apply._ |
| Controls, layout, or player feedback | _Add interaction, localization, and accessibility checks that apply._ |
| Item and interaction catalogue, if used | [Check edited rows and links](catalogue/README.md#check-edits). Verify changed gameplay separately and record scenario IDs in the owning task. |
| Multiplayer behavior | _If applicable, add local peer rehearsals and external playtest procedures._ |
| Packaging or release | [Release candidate verification](RELEASE.md#release-candidate-verification). Add the package checks for each supported distribution method. |

## Selecting checks

Run the task's required checks and the tests relevant to the change, including behavior that depends on what changed. Broaden coverage when the change affects shared systems or its impact is uncertain. Run the full suite when required by the project's workflow or release criteria. Record what you ran and any relevant checks you couldn't run.

For example, a documentation link fix calls for a link check. A change to shared input handling calls for checks of the gameplay actions and menus that depend on it.

## Hidden information

Use this when a multiplayer game keeps information from some players, such as roles, hands or unseen positions. Record who may know what, and when, in the [game design](GAME_DESIGN.md).

Run a session with a recipient who should have the information and one who should not. Inspect what each client receives or stores, not only what it displays. Include indirect clues such as identifiers, counts, sounds and message timing. Cover joining late, reconnecting, spectating and the point where information is revealed, where the game supports them. Check logs, replays and debug tools in player builds too. If a player hosts the game, record what the host can access.

## Tool versions

Record the exact versions of the engine, plugins and build tools where the [project setup](../AGENTS.md#project-commands) is described. Upgrade them in a separate task. Before upgrading, read the release notes, keep a verified build and isolate the change in a branch or worktree. Afterwards, rebuild, run the affected checks and test loading older saves and settings. Follow the [software approval rules](../AGENTS.md#software-access-and-approvals) for new versions.

## Whitebox playtesting

Use a rough playable scene, level, or prototype to evaluate questions about layout, pacing, or mechanics before investing in final content. In the owning task, record the question, what would justify adopting the change, the baseline and pass ID, how to run the pass, and what you observed.

Use a separate test scene or equivalent isolation. If an experiment changes shared code or assets that the main game loads, isolate those edits in a branch or worktree. Follow the [developer approval rule](../AGENTS.md#version-control-and-test-passes) before integrating the experiment. Approval to run a playtest covers the test session. After integrating the approved changes, verify them through the normal game entry point and record the revision and result in the task.

## Test passes

- Give each test pass a stable, descriptive ID tied to its task, such as `player-dash-pass-02-short`. Keep code variants on separate branches or in separate worktrees when they need to coexist. Give asset variants distinct paths or revision IDs and record which variant the scene or build uses.
- For local testing, keep the latest verified playable build and the previous verified build by default. Preserve any additional baselines explicitly selected for comparison. Verify a replacement before retiring older builds. Follow the [retention and cleanup guidance](#closing-and-retaining-test-passes) when rotating builds and periodically reviewing duplicate assets and installer archives.
- In the owning [task record](TASKS.md#adding-a-task), record each pass's baseline, what changed, and the exact code revision, asset revisions, or build tested. If a pass uses uncommitted edits, identify the worktree and the edits. Record how to run or select the pass, its results, and its status. Use the pass ID in feedback and handoffs.
- Before running a comparison, record the question it should answer and what result would justify adopting the pass. Confirm the active build, rules, and asset versions that affect the test, and record what was actually used with the result. Keep relevant test conditions consistent across variants. If several changes are tested together, record which conclusions the comparison supports and which would need a separate test.
- When the developer selects a pass, record the decision and verify that the active scene or build uses the selected versions. Mark the other passes as retained for comparison, superseded, or archived so the next agent can tell which version to use.

## Recording evidence

State what you ran, played, or inspected, which revision or game version you checked, and what the result establishes. Record checks still pending and any blockers. When relying on earlier evidence, link it, identify the version it covers, and explain why it applies to the current change. Treat findings inferred from inspection as such until the relevant behavior is exercised.

- **Local development** — Record whether the check used an automated test, manual play, or scripted local peers. Name the scenario and environment.
- **Packaged build** — Record the build ID or source revision, installation or unpacking method, and what was exercised through the normal player entry point.
- **External player playtest** — Record the build, player count, connection or install method where applicable, and scenarios covered. Track unmet criteria in the owning task.

### External playtest record

Before the session, identify the exact game version and scenario. In the owning task, record the version or package ID, source revision when available, player count, relevant setup or connection method, and outcome. For each finding, ask for the scenario, steps, expected and observed results, and whether it repeated. Keep any participant information and raw logs in approved storage and link only to evidence the task's readers may access.

## Regression checks

Record the affected version, shortest steps to reproduce the regression, and expected and observed behavior in the owning task. After the fix, verify those steps and record the version checked and the result. Add a focused automated check where practical. For regressions that need human judgment, keep a short repeatable playtest or inspection with the relevant conditions and a reference where helpful.

When a check fails and the cause is unclear, compare with the relevant baseline under the same conditions where practical. Record whether the failure also occurred on that baseline or whether its origin remains unverified.

## Closing and retaining test passes

Apply the [two-build default](#test-passes) to local test packages. Count each complete runnable build, including its executable and required files, as one copy. Keep generated builds out of Git and ignore local output directories inside the worktree. Published builds and packages needed for release verification or rollback follow the project's release retention requirements.

1. Export the candidate to a separate location. Launch that package through the normal player entry point and run the relevant checks. Record the build ID, source and asset revisions, and results in the owning task. If verification fails, keep the existing verified builds in place.
2. After verification, keep the new build and its verified predecessor. Retire older local copies only after checking for shared dependencies and named comparison baselines. Keep each selected baseline until its recorded comparison ends or the developer releases it. Record its pass ID, purpose and retirement condition.
3. Periodically review duplicate assets, generated outputs and installer archives, especially after a series of test passes. Compare contents by checksum and check which projects, worktrees and rebuild steps depend on each copy. Preserve independent editing of active variants. Before removing an archive, verify that the required version can be recovered, including for offline builds where applicable. Leave uncertain copies in place.

Before retiring a variant or worktree, confirm that active scenes, builds and tests have switched away from it. Preserve useful source revisions in Git and irreplaceable editable assets in approved storage. Verify that retained versions can be retrieved or rebuilt. Follow the project's licensing, data retention and approval rules. Record what was retired, where retained versions live, how to restore them and which checks passed after cleanup.
