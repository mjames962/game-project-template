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

- Look at the result. A successful script or export does not show that the asset looks right. Inspect renders from several angles, and play animations or inspect frame sequences.
- Make fixes in the editable source or generation script, so the next export keeps them.
- Before making a batch, take one representative asset through to the game.
- After a re-export, check that references, animation events and attachments still work, especially after renaming bones, meshes or animations.

**Before export**

- Dimensions match the reference, and object transforms are applied as the export preset requires.
- The pivot suits how the asset is used, such as a door's hinge or a character's feet. Modular pieces line up on the project grid.
- Normals and smoothing are correct. There are no unintended holes, duplicate faces or stray geometry.
- Skinned meshes have no unweighted vertices and stay within the engine's limit on bone influences. Settle the skeleton before animating, since later changes can break animations.
- Motion driven by constraints or IK is baked where the exchange format or engine needs it.
- UVs have enough padding for the texture size, and overlaps are intentional. Lightmap UVs do not overlap.
- Names follow the project scheme.
- The export contains only what the game needs, without helper objects, cameras or lights left in by accident.

**After import**

- Scale, orientation, pivot, materials and textures are correct. Normal, roughness, mask and other data maps are imported as linear data, not sRGB colour, and compression and mipmaps suit their use.
- The asset is within its budget.
- Collision shapes match how players interact with it, and LOD changes are not distracting.
- Skinned models deform acceptably in extreme poses. Animations have the right names, lengths and loops, and root motion behaves as intended. Loops have no hitch, such as from a duplicated end frame.
- In game, feet do not slide at the character's movement speed, and transitions between animations do not pop.
- It reads well under the game's lighting at gameplay camera distances.

## Performance

- Measure in the reference scene with realistic numbers of instances. One asset within its budget says little about frame time.
- Keep draw calls in check by sharing materials and instancing repeated objects where the engine supports it.
- Check vertex and triangle counts in the engine. UV seams and hard edges split vertices.
- Limit large or layered transparent surfaces, such as foliage and particles, which cost performance through overdraw.
- Use the simplest collision shapes that play correctly, rather than the render mesh.
