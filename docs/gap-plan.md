# Gap plan — how we fill the holes

Checked 23 December 2026. This closes the eight gaps listed at the end of
[github-findings.md](github-findings.md). Each gap gets a source, a licence, a cost
and a week.

Rules that do not change:

- Ship only **CC0, Apache-2.0 or MIT** art and code. No GPL, no AGPL in the app.
- **One art family.** Mixed free packs look wrong side by side. Pick once.
- Nothing is bought before the slice runs at 30 fps on a cheap phone.

---

## Status on 26 December 2026 (slice 0.21.0)

What this page planned, set against what now runs on the tablet:

| Gap | Planned here | Now |
| --- | --- | --- |
| 1. Touch build tool | 3 weeks, we build it | **Built in part:** palette drawer, ghost with green/red, grid snap, remove, turn, a House and Yard build bar, the house plan file. Missing: undo/redo, a reason picture on a bad spot, camera pan and zoom. |
| 2. Art | CC0 packs | **Changed:** the slice uses **pictures made for us** (69 PNGs, magenta-screen keyed), not CC0 models. The child and props are still simple coloured boxes. |
| 3. Animation clips | Quaternius library | **Not started.** The child is boxes that slide; the tools (mower, mop, can, bucket, shears, basket) are boxes in the hand. |
| 4. World format | Versioned JSON | **Built:** `world.json` v5 and `wallet.json`, both documented in [handover.md](handover.md) §8. |
| 5. Chore-to-reward bridge | 1 week, local first | **Half built:** the chore library, states and points are local. **Custom parent tasks, the approval switch and the picture picker are the next job**: [parent-tasks.md](parent-tasks.md). |
| 6. Consent and parent gate | Epic KWS, 1 week | **Feeyaz's work** (authentication and the adult portal). The local PIN gate exists in build mode only. |
| 7. Sync | PocketBase on a VPS | **Feeyaz's work.** The client is ready for it: append-only wallet, versioned world. |
| 8. Frame rate | One used phone, 30 fps | **Still open.** No measurement yet. This is the oldest open gap. |

## 1. The touch build tool

**Status:** we build it. Nothing ready-made is child-safe and touch-first.

Checked and rejected on 23 December 2026: **LDtk** (2D only, its site says so) and
**map3d** (an OpenStreetMap-to-GLB web tool, real cities, not playable). Reasons in
`PLAN.md` §3. One idea to keep from LDtk: the **entity layer** — a saved list of
objects with typed fields.

- Reference only: Aava (AGPL) for the palette and ghost-preview feel.
- Read and copy ideas from: `gamespice-platform/editor` (MIT) — place, move, remove,
  budget, save. Strip its cloud part.
- Build: palette drawer, ghost preview with green/red and a reason icon, grid snap,
  two-finger camera, tap-to-select with rotate/recolour/store, undo/redo, autosave
  with a recovery copy.
- **Cost:** developer time. About 3 weeks. No money.
- **Week:** 1–3 of the slice.

## 2. Art: characters, props, buildings, animals

**Status:** solved for the slice with CC0 packs. Not solved for launch style.

Pick the **Quaternius family** as the spine. It has the base characters, the clip
library and the animals in one style, and all of it is CC0.

| Need | Pack | Licence | Cost | Note |
| --- | --- | --- | --- | --- |
| Base characters | Quaternius **Universal Base Characters** — 6 bodies (male/female, teen/regular/superhero), 20 hairstyles, humanoid rig, skin and eye colour shaders | CC0 | Free | The **Teen** proportions are our child. About 13k tris — fine for 4 on screen. |
| Props and nature | Kenney **Nature Kit** (330 models), **Furniture Bits**, **Building Kit**, **Modular Buildings** | CC0 | Free | Kenney is a different style. Use only if the Quaternius kit is thin for a slot. |
| Buildings and town | **Grab3D City Builder Pack** — 373 models, 11 kits, 95 light mobile versions, GLB | CC0 | Pay what you want | Good for the city variant. 10k–28k tris per model is heavy; use the light versions. |
| Farm animals | Quaternius **Farm Animal Pack** (7, animated) or **Ultimate Animated Animal Pack** | CC0 | Free | Cow, pig, sheep, horse. |
| Chicken and dog | **Left It Running — Animated Farm Animals**: free starter has cow, pig, chicken with idle and walk; full pack is 12 animals, 7 clips each | CC0 | Free starter, $5.95 full | The cheapest real fix for the chicken. |
| Kid-friendly farm set (alt) | **Cozy Farm by 1CAMOU** — 30 blocky models, 25 animated, GLB for Godot 4 | CC0 | Free | Whole farm in one style, including a farm kid. Strong candidate if we want a toy look. |

**Licence warning:** Quaternius uses CC0 on 82 of 84 kits but its own QAL on 2.
Read the pack page before you ship a pack.

**What we still must pay for:** outfit and hair *variety* beyond the 20 base
hairstyles, and the signature look. Budget one artist for Phase 2. Do not model a
single prop before the slice passes.

## 3. The animation clips

**Status:** mostly solved. About 50 clips become about 8.

- Base: Quaternius **Universal Animation Library 1 and 2**, CC0, 120+ clips on one
  humanoid rig, exported for Godot with and without root motion. One GLB holds all
  clips as tracks.
- Clips that already match a chore: `Farm_Harvest`, `Farm_PlantSeed`,
  `Farm_Watering`, `TreeChopping_Loop`, `Walk_Carry_Loop`, `PickUp_Table`,
  `Fixing_Kneeling`, `Interact`, `Sitting_*`, `Idle_*`, `Dance_Loop`,
  `Celebration`, `Push_Loop`, `Jump_*`, `Jog_Fwd_Loop`, `Sprint_Loop`.
- Clips we must make or adapt (about 8): **mow**, **sweep**, **wash window**,
  **mop**, **milk**, **stir/cook**, **collect egg**, **feed**, **pet/carry a
  chicken**.
  Adapt from `Farm_Watering` and `TreeChopping_Loop` first — a sweep is a
  low-amplitude chop.
- The three chores you picked need three clips, in this order:
  1. **Mow** — new. Push with both hands, `Push_Loop` as the base.
  2. **Wash window** — adapt `Farm_Watering`, arm high, circular motion.
  3. **Mop** — adapt the sweep, both hands, wide side-to-side.
- Animal clips: the farm packs bring idle, walk, peck, graze, run.
- **Cost:** free for the base. About 8 custom clips = 1–2 weeks of an animator.
- **Week:** 3–4 of the slice, one clip only (mow).

## 4. The world format

**Status:** we design it. No repo fits.

- Seed + diff, versioned JSON, as in `PLAN.md` §3.
- Add: `props[]`, `zones{}`, `chores[]`, `animals[]`, `avatar{}` per child,
  `migrations[]`.
- One file, about 20 KB at 300 props. It syncs whole. No CRDT, no merge engine.
- **Cost:** 2 days.
- **Week:** 1.

## 5. The chore-to-reward bridge

**Status:** we build it. The data model comes from `liftedkilt/openchore` (MIT).

- Copy the shape, not the code: roles, recurring chores, tiers, approval, reward
  store with stock limits, savings goals.
- Ours is smaller: chore library, schedule, points, approval, and a map from chore
  id to an in-game action.
- Runs locally in Phase 2 with no server, behind the adult gate.
- **Cost:** developer time, about 1 week.

## 6. Consent and the parent gate

**Status:** solved, and cheaper than the plan assumed.

- **Epic Kids Web Services (KWS).** Free at any scale, no volume limit, no setup
  fee. Parent Verification, Consent Management, Age Gate and Age Verification as
  separate services. REST API, so no SDK and no Android plugin.
- It checks the adult, gets consent, and gives the parent a portal to review and
  withdraw permission.
- The **adult gate in the app is still needed** — a hold-two-buttons gate plus a
  small question. It keeps children out of parent screens. It is not consent.
- **Cost:** zero fees. About 1 week of integration.
- **Risk:** a web page for the parent is a step where people drop out. Test it with
  three real parents before Phase 4.

## 7. Sync between the phone and the tablet

**Status:** decided 23 December 2026 — **PocketBase**, self-hosted.

- One Go binary with SQLite, a REST API, sign-in, SSE live updates, JS hooks, cron
  jobs and an admin screen. **MIT.** Version checked: **v0.43.3, 18 December 2026**.
  The GitHub repo is archived because development moved to
  `ganigeorgiev.com/pocketbase/pocketbase`.
- **Self-hosted only.** There is no hosted plan. One small VPS, about £5–£10 a month.
- Godot calls it with `HTTPRequest`. No plugin to keep updated.
- API rules are filter expressions, so `parentId = @request.auth.id` keeps families
  apart with no server code.
- **No push service.** A cron hook can call FCM HTTP v1; until then the parent's app
  checks on open. Push is Phase 4.
- Rule: the game never blocks on the network. Writes queue in the app cache, sync
  later.
- **Cost:** the VPS. About 2 weeks for collections, rules, the parent sign-in and the
  sync loop, inside Phase 3.

## 8. Proven frame rate on a cheap phone

**Status:** a test, not a project. Nobody can skip it.

- Buy one 2019 budget phone, used. Not an emulator.
- Test scene: child, parent, 3 chickens, a cow, a dog, 300 props, shadows on.
- Pass: 30 fps average, no drop below 24, under 60 °C, under 5% battery per 10 min.
- Run it in **week 2** of the slice, not at the end. If it fails, the fix is art
  (fewer tris, atlas, MultiMesh) and it is cheap to make early.
- **Cost:** one used phone.

## Tooling that is already fine

| Need | Pick | Licence | Note |
| --- | --- | --- | --- |
| In-app purchases | `godot-sdk-integrations/godot-google-play-billing` 3.3.0 (July 2026) | MIT | On Billing Library 9.1.0. Godot 4.2+. Needed for Billing 8+ on Play. |
| Character creator | **Not needed.** Base mesh + `BoneAttachment3D` + colour parameters | — | We no longer depend on Configura, which has no LICENSE file. Drop it. |
| Foot IK | `monxa/GodotIK` | MIT | Only if feet float on slopes. |
| Rigging and retarget | Blender + Mixamo or Mesh2Motion | Mixamo: free for commercial games, do not resell the clips. Mesh2Motion: MIT code, CC0 art | Mixamo is fine to ship inside a game. |
| Android build | Godot 4.8 Android SDK Manager | — | New in 4.8. Removes the JDK/NDK setup pain. |

## Order of work, restated

1. **Week 1:** empty Godot 4.8 project, Compatibility renderer, Android export, the
   world format, save/load.
2. **Week 2:** flat yard, 20 props from the CC0 packs, build tool, the cheap-phone
   test. Stop if it fails.
3. **Week 3:** one Quaternius teen body, the avatar builder with 6 hair and 6
   colours, `BoneAttachment3D` swapping.
4. **Week 4:** mow the lawn — `TreeChopping_Loop` adapted to a mower, upper-body
   overlay on `Walk_Loop`, grass height state, grass pickup.
5. **Week 5–6:** polish, autosave recovery, undo, one sound pass, a 3-minute
   recording of a real child playing it.

Phase 2 then adds **clean the windows** and **mop the tiles**. The tiles mean the
house interior arrives with them — plan for one room, not the whole house.

Nothing in this file adds an account, a coin, or a server. Those stay in Phase 2 and 3.
