# Verify storefront release readiness

- **Status** — Planned
- **Owner** — Unassigned
- **Dependencies** — A release candidate and access from the authorized publisher.

Use this starter task when a release is planned. The criteria below apply to Steam. For another storefront or direct distribution, adapt them to the agreements, packaging, distribution tests, and review process that apply.

**Acceptance criteria**

- [ ] Record the applicable Valve agreements and requirements reviewed with the publisher, including terms for any Steam APIs and redistributables the candidate uses. Record and resolve any open items.
- [ ] Verify store claims, disclosures and supported features against the actual candidate and Valve's current [review checklist](https://partner.steamgames.com/doc/store/review_process).
- [ ] Verify that each language advertised on the storefront is available and usable in the candidate. Check the [localization guidance](../../AGENTS.md#localization) for text, layouts, and fallback behavior.
- [ ] Reconcile the [AI provenance records](../../AGENTS.md#ai-content-and-storefront-disclosure) with the release candidate and store materials. Have the publisher verify the required disclosures against the chosen storefront's current policy. For Steam, check the [Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey), including shipped pre-generated content and any live generation and its safeguards.
- [ ] Follow the [release candidate verification guidance](../../AGENTS.md#release-candidate-verification). Install the candidate through Steam on a clean test system, launch it from the Steam library, and exercise each advertised mode and integrated Steam feature. Record the source revision, build, environment, and results.
- [ ] Record Valve's store page and build review outcomes and resolve any findings before release.

**How to verify** — Use the [Steam development and release instructions](../../AGENTS.md#steam-development-and-release), then follow the current storefront's review checklist and record the results against the criteria above.

**Verification** — Pending an authorized release candidate.
