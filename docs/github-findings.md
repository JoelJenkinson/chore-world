# GitHub findings — what we can reuse, what we must build

Checked December 2026. Licence matters: **AGPL/GPL code cannot go into a closed-source paid app.**
MIT/Apache code can. "Reference only" means: read the design, do not copy the code.

## What we actually took (26 December 2026)

- **From Aava (AGPL, read only):** the feel of a touch build palette, a ghost with a
  green and a red state, and a save file of placed things only. No code was copied.
- **From openchore (MIT):** the shape of the parent side — roles, recurring chores,
  approval, a reward store. Our approval rule and the three chore states follow it.
- **From LDtk:** the entity-layer idea: a world is a list of objects with typed
  fields. That is the prop list.
- **Not needed after all:** Configura (no LICENSE), map3d (we build our own yard),
  Unity-only tools.
- **Still to buy or make:** the animations, the sound pack, and the child's real
  character art. The slice uses coloured boxes and 69 pictures.

## World building

| Repo | Licence | Engine | Verdict |
| --- | --- | --- | --- |
| [kabartay/aava](https://github.com/kabartay/aava) | **AGPL-3.0** (name/art reserved) | Godot 4.7, GDScript | **Closest match to our game.** A 3D building world made for the author's children, with a committed Android preset, touch joystick, build palette with green/red ghost preview, animals, coins, a shop, and a save file as readable JSON. **Reference only** because of AGPL. Read it for: touch build UX, save-as-diff idea, Android export setup, perf notes. Do not copy code. |
| [gamespice-platform/editor](https://github.com/gamespice-platform/editor) | MIT | Godot 4.7 | In-game build mode: place/move/remove props, permissions, budgets, save/preview. Very new (11 commits) and tied to its own cloud, but MIT and the closest permissively-licensed build editor for Godot. Good starting point to read, then replace the cloud part. |
| [Zylann/godot_voxel](https://github.com/Zylann/godot_voxel) | MIT | Godot 4 C++ | The real voxel terrain option. Editable blocky or smooth terrain, chunk paging, Minecraft-style collisions. Heavy: needs a custom Godot build or GDExtension, plus all the kid UI on top. Only if we decide we want dig/build terrain. |
| [luanti-org/luanti](https://github.com/luanti-org/luanti) | LGPL-2.1 code | C++, Lua | Full voxel game platform with an Android project. Too big and too licensed for a custom kid app, but a strong reference for block worlds, inventory and world save format. |
| [Unity-Technologies/giles](https://github.com/Unity-Technologies/giles) | Unity Companion (not open source) | Unity | Selection, grid snap, move/rotate/scale handles, JSON save/load, undo/redo, prefab deltas. **Stale (2021)** and Unity-only. Best reference for how a runtime scene editor should behave. |
| [google/scene_lab](https://github.com/google/scene_lab) | Apache-2.0 | C++ | Archived (2017). Embedded world editor with entity selection and FlatBuffer save/load. Architecture reference only. |
| [vanjac/nspace](https://github.com/vanjac/nspace) | check repo | Unity, Android | A real mobile app for building 3D worlds, with a touch-first sculpting UI. Studied for gesture and tool design. |
| [0x17/Steinkraft](https://github.com/0x17/Steinkraft) | — | C++ | A former iOS/Android Minecraft clone. Useful proof that voxel worlds can ship on phones. |

## Life-sim / farm systems

| Repo | Licence | Engine | Verdict |
| --- | --- | --- | --- |
| [002478186/harvestinn](https://github.com/002478186/harvestinn) | MIT | Godot 4.7, 3D, Android + iOS | **Best architectural reference.** Farmer creation, mobile joystick, field buying, planting/harvesting, animals, cooking, day/night, economy, Supabase backend. Only ~36 commits, so early, but MIT and exactly our genre. |
| [OpenAcre-Project/OpenAcre](https://github.com/OpenAcre-Project/OpenAcre) | GPL-3.0 | Godot 4 | Data-first farming sim. Read the data design, do not copy. |
| [dongyu-games/godot-farming](https://github.com/dongyu-games/godot-farming) | GPL-3.0 | Godot | Clean small crop loop: hoe, water, plant, 11 crops, growth frames, day cycle, harvest UI. Reference for the crop state machine. |
| [elliotfontaine/untitled-farming-sim](https://github.com/elliotfontaine/untitled-farming-sim) | MIT | Godot 4 | Crop rotation and soil mechanics. Dormant but MIT. |
| [jeremyckahn/farmhand](https://github.com/jeremyckahn/farmhand) | GPL-2.0, non-commercial art | TypeScript PWA | Mobile economy and UI pacing reference. Art cannot be reused. |

## Character creation

| Repo | Licence | Engine | Verdict |
| --- | --- | --- | --- |
| [umasteeringgroup/UMA](https://github.com/umasteeringgroup/UMA) | MIT | Unity, supports Unity 6.3+ | **Mature runtime character creator.** Modular races, wardrobe, DNA body shapes, blendshapes, colours, save/load. Big framework, needs mobile testing. The reason to pick Unity. |
| [Team-Figoose/Configura](https://github.com/Team-Figoose/Configura) | README says MIT, **no LICENSE file** | Godot | Built exactly for 3D character creators in Godot: modular hair/clothes, blendshapes, layered colours, auto UI, save/load, colour swatches. **Blocked until the licence is confirmed.** |
| [kirill01212/humagen](https://github.com/kirill01212/humagen) | GPL-3.0 or paid | Unity 6 | Procedural bodies and faces. Too new, GPL. Reference only. |

**Gap:** no open-source pack of stylised *kid* avatars with hair, clothes and skin tones. We must make or buy the art.

## Tasks, chores and rewards

| Repo | Licence | Stack | Verdict |
| --- | --- | --- | --- |
| [liftedkilt/openchore](https://github.com/liftedkilt/openchore) | MIT | Go, React, SQLite | **Best model for our parent side.** Parent/kid roles, PIN login, recurring chores, core/bonus tiers, approvals with photo proof, reward store, stock limits, savings goals, streaks, tablet wall display. Not a game SDK, but its data model and approval rules should shape ours. |
| [ashblue/unity-quest-journal](https://github.com/ashblue/unity-quest-journal) | MIT | Unity | Quests with task lists, save/load, reward events, example GUI. |
| [d1shburn/unity-quest-system](https://github.com/d1shburn/unity-quest-system) | MIT | Unity | Small event-driven quest system with coin/XP rewards. |

## Animation and rigging

| Repo | Licence | Engine | Verdict |
| --- | --- | --- | --- |
| [monxa/GodotIK](https://github.com/monxa/GodotIK) | MIT | Godot 4.3+ | Skeleton modifier with IK chains, constraints, pole targets. Good for foot and hand placement. |
| [WouterApts/openik-unity](https://github.com/WouterApts/openik-unity) | MIT | Unity | FABRIK, CCD, two-bone IK, joint limits. |
| [plonkabartosz/IKFootPlacement](https://github.com/plonkabartosz/IKFootPlacement) | MIT | Unity | Foot placement on uneven ground, also for animals. |
| [asu37/Rigger](https://github.com/asu37/Rigger) | GPL-3.0 (Blender add-on) | Blender | Auto-rig human, quadruped and bird, retarget Mixamo, export to engines. Tool, not runtime; using it does not license your game. |
| [Frost-Blade-Studios/Motion-Matching-for-Unity](https://github.com/Frost-Blade-Studios/Motion-Matching-for-Unity) | MIT | Unity | Advanced locomotion. Overkill for us. |

**Gap:** no free pack of ~50 kid-friendly chore animations. We need an animator, or Mixamo clips retargeted and cleaned.

## What does not exist and must be built

How each of these gets closed is in [gap-plan.md](gap-plan.md).

1. A touch-first, child-safe 3D build tool (palette, snap, ghost preview, undo, gestures, recovery). GILES is stale, Scene Lab is archived, GameSpice is brand new.
2. One world format that holds terrain + placed props + chore state + farm simulation, versioned.
3. The bridge between parent-set real chores and in-game rewards, inside the game client. **Planned in full:** [parent-tasks.md](parent-tasks.md) — custom tasks, any points, an approval switch on every task, and a picture picked from the game's own set.
4. The consent/parent-gate flow that satisfies Google Play Families, COPPA and GDPR-K.
5. Art: kid avatars, props, animals, buildings.
6. ~40–60 animation clips.
7. Safe sync and sharing of worlds between a family's phone and tablet.
8. Proven frame rate on cheap Android phones.
