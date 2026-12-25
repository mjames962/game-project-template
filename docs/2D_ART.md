# 2D art

Use this for sprites, tiles, backgrounds, UI art and 2D animation. Delete it, and its row in [AGENTS.md](../AGENTS.md#start-here), if the game has no 2D art.

Also follow the rules for [sources, exports and binary files](../AGENTS.md#asset-sources-and-exports), [third-party material](../AGENTS.md#third-party-tools-and-assets) and [AI contributions](../AGENTS.md#ai-content-and-storefront-disclosure).

## Project conventions

Settle these before making the first asset that depends on them. If a field you need is blank, ask the developer. Follow the engine's conventions where it has them.

| Convention | Project choice |
| --- | --- |
| Art tools and versions | _To fill in_ |
| Art style: pixel art, high resolution, vector or a mix | _To fill in_ |
| Reference resolution, aspect ratios and scaling behaviour | _To fill in_ |
| Pixels per unit, and tile size where used | _To fill in_ |
| Source and export formats | _To fill in_ |
| Colour space, and straight or premultiplied alpha | _To fill in_ |
| Filtering, compression and mipmaps for each kind of art | _To fill in_ |
| Sprite atlas rules and maximum texture size | _To fill in_ |
| Animation method and frame rates | _To fill in_ |
| Naming for files, layers, frames and animations | _To fill in_ |
| Folders for editable sources and exports | _To fill in_ |
| Target hardware and smallest supported screen | _To fill in_ |

To check the display settings, import a test image with one-pixel lines, soft transparent edges and known dimensions. View it at the reference resolution and other supported sizes, and confirm its size, sharpness, colour and edges. Repeat after changing the tools, scaling or import settings.

## Check an asset

Apply the checks that fit the asset.

- Look at the result. A successful script or export does not show that the art looks right. View it at gameplay size, and play animations or inspect frame sequences.
- Make fixes in the editable source or generation script, so the next export keeps them.
- Before making a batch, take one representative asset through to the game.
- After a re-export, check that references, animation events and pivots still work, especially after renaming files, layers or animations.

**Before export**

- Dimensions and pixel density match the project conventions.
- Frames in an animation share a consistent canvas or pivot.
- Hidden layers, guides and reference images are left out.
- Names follow the project scheme.
- Text that needs translation stays [editable or replaceable](../AGENTS.md#localization).

**After import**

- Edges have no halos, seams or bleeding from neighbouring sprites.
- Pivots and sorting order are correct, including where sprites overlap.
- Trimming and padding do not shift or clip anything.
- Tiles join cleanly while the camera moves.
- Stretched UI panels keep their borders at different sizes.
- Animations have the right names, timing and loops, without unintended jitter.
- Art stays readable on the smallest supported screen and against the game's backgrounds.
