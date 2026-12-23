# Release and storefront checks

Read this before preparing a release candidate, storefront materials or Steam integration. The [AI record and release rules](../AGENTS.md#ai-content-and-storefront-disclosure) also apply.

## Release candidate verification

Prepare the candidate from the recorded revision using the documented production process. Where applicable, install or unpack the actual package in a clean environment. Set up or launch the game as a player would using the supplied materials. Record the revision, package or build ID if applicable, test environment, and results in the release task.

## Steam development and release

- Steam is the template default for digital storefronts. The developer can choose a different distribution plan or leave release unplanned. Record that choice in the [game design](GAME_DESIGN.md#project-overview) and adapt the [release verification task](tasks/storefront-release-readiness.md) accordingly.
- For a Steam-targeted game, consult the [Steamworks API overview](https://partner.steamgames.com/doc/sdk/api) when a feature could use Steam services. Assess the fit against the agreed design and record meaningful integration decisions in the owning task or decision record. Confirm design changes with the developer before adding a Steam dependency or changing the player experience.
- For Steam publishing and integration, check the project's Steam Distribution Agreement and applicable partner and SDK terms. Check the [Steam Subscriber Agreement](https://store.steampowered.com/subscriber_agreement/) for player-facing Steam interactions and the [Steam Web API Terms of Use](https://steamcommunity.com/dev/apiterms) if using that API. Ask the developer for access or clarification when terms are unavailable or unclear. Leave agreement acceptance to the authorized publisher.
- For Steam release work, use Valve's current [store presence and build review checklist](https://partner.steamgames.com/doc/store/review_process) and record results and open items in the release verification task.

## Storefront disclosure

- Verify disclosures against the actual release candidate and store materials using the chosen storefront's current official policy. If the developer changes storefronts, update the release verification task and reassess the recorded uses against the new storefront's policy. Recheck disclosures when the release content changes. Leave submission to the authorized publisher.
- For Steam, follow the [Steamworks Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey). Disclose pre-generated AI-assisted content that ships and is consumed by players. Disclose live AI generation and describe the safeguards against illegal output. Track internal-only uses separately so the publisher can distinguish development tooling from content players encounter. Apply the project's licensing and personal data rules to both.
