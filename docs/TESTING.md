# Test index

Use the [project commands](../AGENTS.md#project-commands) to set up the toolchain. List shared checks here by the kind of change they cover. Keep scenario-specific steps and results in the [owning tasks](TASKS.md).

Once shared checks are available, document one command here for a short, repeatable smoke suite. Identify which checks it runs, where it saves each result, and how it reports failure. Document longer multiplayer rehearsals and packaging checks separately when they apply.

| When a change affects | Shared check or procedure |
| --- | --- |
| Game rules or persistent data | _Add the quick rules, save, or settings checks that apply._ |
| Controls, layout, or player feedback | _Add interaction, localization, and accessibility checks that apply._ |
| Item and interaction catalogue, if used | [Check edited rows and links](catalogue/README.md#check-edits). Verify changed gameplay separately and record scenario IDs in the owning task. |
| Multiplayer behavior | _If applicable, add local peer rehearsals and external playtest procedures._ |
| Packaging or release | [Release candidate verification](../AGENTS.md#release-candidate-verification). Add the package checks for each supported distribution method. |

## Selecting checks

Run the task's required checks and the tests relevant to the change, including behavior that depends on what changed. Broaden coverage when the change affects shared systems or its impact is uncertain. Run the full suite when required by the project's workflow or release criteria. Record what you ran and any relevant checks you couldn't run.

For example, a documentation link fix calls for a link check. A change to shared input handling calls for checks of the gameplay actions and menus that depend on it.

## Whitebox playtesting

Use a rough playable scene, level, or prototype to evaluate questions about layout, pacing, or mechanics before investing in final content. In the owning task, record the question, what would justify adopting the change, the baseline and pass ID, how to run the pass, and what you observed.

Use a separate test scene or equivalent isolation. If an experiment changes shared code or assets that the main game loads, isolate those edits in a branch or worktree. Follow the [developer approval rule](../AGENTS.md#version-control-and-test-passes) before integrating the experiment. Approval to run a playtest covers the test session. After integrating the approved changes, verify them through the normal game entry point and record the revision and result in the task.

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

In the owning task, keep the decision, results, and the revisions or rebuild steps for the selected pass and baseline. For superseded passes, retain the result and decision and keep large exports only while needed and permitted. Before retiring a worktree, confirm that retained versions can be retrieved or rebuilt and that irreplaceable editable sources are in approved storage. Respect the project's licensing and data retention rules.
