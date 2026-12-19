<img src="assets/icon.svg" width="64" height="64" alt="">

# Game Project Template

A starter documentation set for planning, building, and reviewing a game in a shared Git repository.

## Start a new game

1. Create a Git repository for the game. If you use T3 Code, open the repository as a project.
2. Copy [AGENTS.md](AGENTS.md) and the [docs](docs) directory into the new project's root, keeping the folder structure.
3. Fill in the [game design](docs/GAME_DESIGN.md), label current and planned behavior, and add baseline setup, play, test, and build commands to [AGENTS.md](AGENTS.md). Use the new game's README or player guide for play instructions. Steam is the default storefront when a storefront is needed. Record the game's distribution plan and tailor the [release verification task](docs/TASKS.md#game-002--verify-storefront-release-readiness) to it.
4. Adapt the starter milestone in the [roadmap](docs/ROADMAP.md) and the [starter tasks](docs/TASKS.md) to fit the game. Put feature-specific checks in the owning task and use the [handoff block](AGENTS.md#handoff) during longer work. Follow the [licensing guidance](AGENTS.md#third-party-tools-and-assets) when choosing tools and assets.
5. Commit the customized documentation in the new game's repository. Use the [decision record template](docs/decisions/TEMPLATE.md) when a lasting choice needs its reasoning recorded.

Keep this project as the reusable master copy. Record each game's design, tasks, and verification in that game's own repository.

## License

The template files are available under the [MIT License](LICENSE), except for the repository icon (`assets/icon.svg`). Keep the MIT copyright and license notices with copies or substantial portions of the template. Choose the license for your own game code and assets separately.
