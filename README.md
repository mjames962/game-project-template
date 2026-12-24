<img src="assets/icon.svg" width="64" height="64" alt="">

# Game Project Template

A starter documentation set for planning, building, and reviewing a game in a shared Git repository.

## Start a new game

1. Create a Git repository for the game. If you use T3 Code, open the repository as a project. In that repository, set the name you want on commits with `git config user.name "your-name"` and your private GitHub address with `git config user.email "ID+username@users.noreply.github.com"`. GitHub shows the address under Settings, Emails. When you first ask an agent to work on the game, say whether it may use Git and for how long, so it can record your approval in the [software table](AGENTS.md#developer-approved-additional-software).
2. Copy [AGENTS.md](AGENTS.md) and the [docs](docs) directory into the new project's root, keeping the folder structure. Carry the template's [MIT notice](LICENSE) with those files. If the game has its own license, preserve the template notice separately.
3. Fill in the [game design](docs/GAME_DESIGN.md), label current and planned behavior, and add the applicable setup, play, test, and build procedures to [AGENTS.md](AGENTS.md). Use the new game's README or player guide for play instructions. Steam is the template default for digital storefronts. Record the game's distribution plan and tailor the [release verification task](docs/tasks/storefront-release-readiness.md) to it.
4. Adapt the starter milestone in the [roadmap](docs/ROADMAP.md) and the [starter tasks](docs/TASKS.md) to fit the game. If you omit or rename a starter task, milestone, or release section, update or remove its links and check that the remaining links resolve. Put feature-specific checks in the owning task and use the [handoff block](AGENTS.md#handoff) during longer work. Follow the [licensing guidance](AGENTS.md#third-party-tools-and-assets) when choosing tools and assets.
5. Commit the customized documentation in the new game's repository. Use the [decision record template](docs/decisions/TEMPLATE.md) when a lasting choice needs its reasoning recorded.
6. [Verify the first setup](AGENTS.md#verify-the-first-setup) from a fresh checkout of the new game's repository.

For games with many item uses or interacting systems, consider the [optional item and interaction catalogue](docs/catalogue/README.md). Leave it empty until it helps. The examples add no game requirements.

Fill in the [2D art](docs/2D_ART.md) and [3D asset](docs/3D_ASSETS.md) conventions as the choices are made. Delete any file the game does not need, along with its row in AGENTS.md.

Keep this project as the reusable master copy. Its own approvals are in [MAINTENANCE.md](MAINTENANCE.md). Record each game's design, tasks, and verification in that game's own repository.

Keep the files copied into new games limited to reusable guidance and clearly labeled starter examples. Record template maintenance work, verification results, and one-time approvals in the template repository's history or maintenance records outside the files copied to new games.

## Update an existing game

Review the [template changelog](CHANGELOG.md) and adopt only the entries that fit the game. Compare each change with the game's decisions and procedures. Keep its commands, approval records, task history, and release rules in place when updating reusable guidance. Record what was adopted and verify the affected workflow in the owning game task.

## License

The template files are available under the [MIT License](LICENSE), except for the repository icon (`assets/icon.svg`). Keep the MIT copyright and license notices with copies or substantial portions of the template. Choose the license for your own game code and assets separately.
