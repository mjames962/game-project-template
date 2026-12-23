# Item and interaction catalogue

Use this optional index when one item has several uses, actions combine across systems, or finding related tests is becoming difficult. Leave it empty when the [game design](../GAME_DESIGN.md) and [tasks](../TASKS.md) already answer those questions. The first real category entry activates the catalogue.

## Categories

| Prefix | Category | Look here for |
| --- | --- | --- |

## Find a scenario

Start with the category that owns the outcome. Search this directory by item name and action to find other uses. Search the exact scenario ID in this directory and [the task files](../tasks/) for evidence. Read only the matching rows, related cases and relevant design sections.

The design owns the intended rules. Tasks own verification steps, tested revisions and results. The catalogue connects them. IDs identify observable scenarios, independent of names used in code, saves or translations.

## Start or extend a catalogue

1. Choose categories that suit the game. Add a row under **Categories** linking to a Markdown file in this directory. Give each category a unique uppercase prefix of one or more letters. Use short filenames without spaces.
2. Search before adding a scenario. Reuse a row when only the rule, status or evidence changes. For a new outcome, append the next unused number for the prefix across all files, with at least two digits. Keep IDs when moving or renaming rows. Leave a reference to successor IDs in the owning task if a case splits or retires. Never recycle IDs.
3. Give each scenario one home. Include the item or action, relevant conditions and observable result. Consider missing prerequisites, interruption, recovery and combinations where applicable. Link related categories instead of copying rows.
4. Link to the relevant design section or decision and the owning task or test when available. Use relative paths from the category file. Cite IDs in tasks. Update affected rows when behavior or evidence changes. Recheck dependent cases before retaining Verified status.

## States

- **Open** — A question or proposal still needs a decision.
- **Confirmed** — The intended behavior is agreed and awaits implementation or confirmation in the game.
- **Playable** — The action works in a build. Its scenario still needs recorded verification.
- **Verified** — A linked task records a passing check for the stated outcome and revision. This does not approve an experiment for release or integration.

## Example only

These fictional rows illustrate the format. Replace the names, behavior and links with the game's own when adopting. Examples inside code blocks are ignored.

Index row for a game with a garden

```markdown
| GR | [Gardening](gardening.md) | Watering can, seeds and soil |
```

Contents of the corresponding category file

```markdown
# Gardening

[Catalogue](README.md) · [Design](../GAME_DESIGN.md)

| ID | Item or action | Expected result or open question | State and evidence |
| --- | --- | --- | --- |
| GR01 | Use a filled watering can on dry soil | Soil becomes damp and one charge is spent. | Confirmed · [Design](../GAME_DESIGN.md) |
| GR02 | Use an empty watering can | Should the game suggest a refill location? | Open |
```

For a verified row, replace the final cell with `Verified · [Task](../tasks/actual-task-name.md)` using a real task file. Include test links when useful. Keep each scenario on one line with four cells. Use words instead of vertical bars inside cells.

## Check edits

Check that every category is listed once, IDs are unique, states are valid and relative links reach the intended files and headings. Search by one ID and one item to confirm the relevant cases are easy to find. Review the linked evidence separately.

If PowerShell is available, run `.\docs\catalogue\test-catalogue.ps1` from the project root for these structural checks. The checker supports the simple tables above and inline local links with ordinary Markdown headings. It skips external URLs and fenced examples. It does not verify gameplay or interpret every Markdown extension.
