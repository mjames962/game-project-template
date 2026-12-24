# 3D assets

Use this for models, rigs, animations and their textures. Delete it, and its row in [AGENTS.md](../AGENTS.md#start-here), if the game has no 3D assets.

Also follow the rules for [sources, exports and binary files](../AGENTS.md#asset-sources-and-exports), [third-party material](../AGENTS.md#third-party-tools-and-assets) and [AI contributions](../AGENTS.md#ai-content-and-storefront-disclosure).

## Project conventions

Settle these before making the first asset that depends on them. If a field you need is blank, ask the developer. Follow the engine's conventions where it has them.

| Convention | Project choice |
| --- | --- |
| Modelling tools and versions | _To fill in_ |
| Real-world size of one unit | _To fill in_ |
| Up and forward axes, in the modelling tool and the engine | _To fill in_ |
| Exchange format and saved export preset | _To fill in_ |
| Naming for files, objects, meshes, materials, bones and animations | _To fill in_ |
| Folders for editable sources and exports | _To fill in_ |
| Target hardware and reference scene | _To fill in_ |
| Texel density, texture sizes and channel packing | _To fill in_ |
| Normal map direction (OpenGL or DirectX) | _To fill in_ |
| Level of detail (LOD) and collision rules | _To fill in_ |

To check the units, axes and export preset, export a cube of known size with an asymmetric marker on its front and top. Import it into the engine and confirm its size, orientation and that it is not mirrored. Repeat after changing the tools, format or preset.

### Budgets

Set budgets for the target hardware and revise them when measurements in the reference scene call for it.

| Asset category | Triangles | Materials | Texture size | Bones |
| --- | --- | --- | --- | --- |
| _To fill in_ | | | | |

## Check an asset

Apply the checks that fit the asset.

**Before export**

- Dimensions match the reference, and object transforms are applied as the export preset requires.
- The pivot suits how the asset is used, such as a door's hinge or a character's feet. Modular pieces line up on the project grid.
- Normals and smoothing are correct. There are no unintended holes, duplicate faces or stray geometry.
- UVs have enough padding for the texture size, and overlaps are intentional. Lightmap UVs do not overlap.
- Names follow the project scheme.
- The export contains only what the game needs, without helper objects, cameras or lights left in by accident.

**After import**

- Scale, orientation, pivot, materials and textures are correct.
- The asset is within its budget.
- Collision shapes match how players interact with it, and LOD changes are not distracting.
- Skinned models deform acceptably in extreme poses. Animations have the right names, lengths and loops, and root motion behaves as intended.
- It reads well under the game's lighting at gameplay camera distances.
