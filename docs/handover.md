# Handover — the build, the code and the rules

For anyone who joins this repo: read this page first, then the plan files in §13.
Written 26 December 2026 at slice **0.21.0**. It describes a **real, playable
build** on a tablet, not a paper plan.

## 1. What the game is

**Chore World.** A world-builder game for children on Android tablets and phones.
A parent sets real chores. The child does them in the real world, marks them done
in the game, and earns **points** and **coins** for the world. No ads. Landscape
only. Simple English, and pictures wherever a word can be replaced.

Two goals, both equal:

1. **It must be fun.** A child must want to open it with no chore waiting. The
   world answers every tap: grass turns short, windows turn bright, plants hop,
   points float up.
2. **It must help parents.** A parent uses it to reinforce good behaviour, not only
   to hand out tasks. The parent can add a **custom task** for anything ("sleep in
   your own room"), set any number of points, and decide whether the points are
   given at once or wait for the parent to say yes. Full plan:
   [parent-tasks.md](parent-tasks.md).

Built so far: one yard, one house the child can walk into, one child, 3 home
layouts and a build mode for the house, 32 open chores in 6 groups (Yard, Garden,
House, Pets, Farm, Market), the shop row of 20 yard things, a chicken that costs
points, points and a wallet log, a character screen with clothes and hair, a day
clock, and 69 pictures.

## 2. The team, and who owns what

| Person | Owns |
| --- | --- |
| **Joel** | The game client: Godot project, chores, world, art, the APK, the download page, the slice routine |
| **Feeyaz (Yazo82)** | **Authentication and the adult portal**: parent sign-in, consent, child link codes, the web adult portal, the server side of tasks and approvals |

The game client must therefore be built so an adult portal can drive it later: a
chore is data, a chore state is data, and points move only through the wallet log.
See [parent-tasks.md](parent-tasks.md) §7 for the contract between the two halves.

## 3. The repo

- GitHub: `https://github.com/JoelJenkinson/chore-world.git`, branch `main`.
- Two people push to `main`. Pull before you build, and keep the work small.
- Godot **4.8 stable**, GDScript, **Compatibility** renderer (OpenGL ES 3.0).
- The folder `game/` is the Godot project. Open **`game/project.godot`**, not the
  repo root. The agent's working branch is
  `freebuff/simblox-kids-world-builder-game`, pushed with
  `GIT_TERMINAL_PROMPT=0 git push origin HEAD:main`.
- The public download page is `dist/` plus `site/worker.js`, published through
  `freebuff-site.json`. It serves
  `https://chore-world-download-f6oelf.freebuff.site` and now serves **0.21.0**.
  It is a test build, not a store release.
- `dist/` and `game/build/` are not in git.

## 4. Build it on a PC

You need Godot 4.8 stable (console build), JDK 17 and the Android SDK. On Joel's PC
they sit in a temp folder:

```bash
export JAVA_HOME="C:/Users/joelm/AppData/Local/Temp/tc/jdk-17.0.21.1+2"
export ANDROID_HOME="C:/Users/joelm/AppData/Local/Temp/tc/sdk"
```

**Step 1 — check the scripts parse.** This catches every script error before an
export, and an export takes minutes:

```bash
/tmp/tc/Godot_v4.8-stable_win64_console.exe --headless --path game --editor --quit 2>&1 \
  | grep -iE "SCRIPT ERROR|Parse Error|Failed to load"
```

No output = clean. Any line = fix it first.

**Step 2 — export the APK** (release, arm64 only):

```bash
/tmp/tc/Godot_v4.8-stable_win64_console.exe --headless --path game \
  --export-release "Android" build/chore-world.apk
ls -l game/build/chore-world.apk
```

The export path in `game/export_presets.cfg` is `build/chore-world.apk`, so the file
lands in **`game/build/`**.

**Step 3 — check the size.** Hard limit **25 MiB = 26,214,400 bytes**.

| Slice | APK size | Room left |
| --- | --- | --- |
| 0.19.5 | 26,209,201 | 5,199 |
| 0.20.0 | 26,200,771 | 13,629 |
| **0.21.0** | **26,213,218** | **1,182** |

**The build is out of space.** The engine library and the app icon fill the rest, so
the next slice must free bytes before it adds art (§10). Do not add a PNG without
measuring it.

The keystore lines in `export_presets.cfg` point at Joel's temp `debug.keystore`.
Change those four `keystore/*` lines to your own debug key if the export stops.

## 5. Put it on a tablet

USB, developer options on, USB debugging on:

```bash
ADB=C:/Users/joelm/AppData/Local/Temp/tc/sdk/platform-tools/adb.exe
$ADB devices                                  # must list one device
$ADB install -r game/build/chore-world.apk
$ADB shell am force-stop com.choreworld.game
$ADB shell monkey -p com.choreworld.game -c android.intent.category.LAUNCHER 1
sleep 7
$ADB exec-out screencap -p > /tmp/shot.png
```

- Package name: `com.choreworld.game`.
- `$ADB shell pm clear com.choreworld.game` wipes the save, for a first-start test.
- Force-stop then relaunch tests that the save came back.
- The test tablet is a Samsung **SM-X406B**, serial **`R5GL664J7VR`**, landscape
  **2112 × 1320**. The UI design canvas is **1600 × 1000**, so a design point is
  1.32 real pixels: to tap a UI element, multiply the design coordinate by 1.32.
- The tablet secure-locks. Run `adb shell svc power stayon true` and ask the user to
  unlock it before an input test.
- Do **not** commit screenshots. Keep them in the system temp folder.

## 6. Publish

1. Copy the new APK: `cp game/build/chore-world.apk dist/chore-world.apk`.
2. Bump the words in `dist/index.html` (`slice 0.N.N` and `v0.N.N`).
3. Deploy with a **new UUID** `requestId`, environment `production`, manifest
   `freebuff-site.json`, site id `3f2b1c4e-8a7d-4c9b-9e21-5c6d7a8b9c01`.
4. Publish that environment with `set_published` and another new UUID.
5. Check it: `curl -s "https://chore-world-download-f6oelf.freebuff.site/?v=0.N.N"`
   must show the new slice, and the served APK md5 must equal `md5sum dist/chore-world.apk`.
6. `git add` the game, docs and preset; commit; `git push origin HEAD:main`.

## 7. What is in this build, and how it works

### 7.1 Files

| File | Job |
| --- | --- |
| `game/scripts/main.gd` | The world: catalogue, house, lawn, chores, locks, build mode, job bubbles, rub, day clock (about 3,500 lines) |
| `game/scripts/hud.gd` | Every screen control: points badge, Tasks panel, item row, build bar, hints, popups, coin and price drawing, icon loading |
| `game/scripts/player.gd` | The child: body parts, walk, tools in the hand (mower, mop, can, bucket, shears, basket) |
| `game/scripts/save.gd` | `world.json` and `wallet.json`, points as an append-only log |
| `game/scripts/avatar.gd` | Avatar parts, hair styles, hair colours, clothes lists |
| `game/scripts/character_screen.gd` | The **Me** screen: tabs, hair, clothes, buy, done |
| `game/scripts/layout_menu.gd` | The home picker, with a drawing per home |
| `game/scripts/joystick.gd` | The thumb stick |
| `game/scripts/sfx.gd` | Short built-in tones |
| `game/scripts/coin_icon.gd` | The gold coin, drawn in code |
| `game/scripts/padlock_icon.gd` | The grey padlock, drawn in code |
| `game/data/house.json` | The three home layouts, with a `_readme` key |
| `game/icons/*.png` | 69 pictures, 48 px or 72 px (§10) |

### 7.2 The yard and the grid

- Props sit on a **cell grid**, `CELL` = 4 m, from -9 to +9 cells. `prop_ids[cell]`
  and `prop_nodes[cell]` hold what is where; `occupied[cell]` blocks a second prop.
- The lawn is its own 6 × 4 grid (`lawn_x` -12, `lawn_z` -8, `lawn_cell` 4.0). Path
  cells are lawn row `-1`; edge cells are the lawn border; `BED_CELLS` are two soil
  beds where the weeds grow.
- The house sits at `house_z` -25 with a real door leaf, a block box, and a cutaway:
  while the child is inside, the roof and the front wall hide.
- Solid props get a `StaticBody3D` box. Flat things (flowers, ball, sand, pool) have
  none, so the child walks over them.

### 7.3 Chores

- A chore is a **name, a state and an action**. States are `ready`, `busy` (with a
  progress ratio), `done` and `locked`.
- Chore ids are constants at the top of `main.gd` (`MOW_CHORE`, `WINDOWS_CHORE`, …).
  Garden jobs are in `GARDEN_JOBS` (which prop, which tool, which hint).
- Pet, farm and market chores are **simple chores**: `hud.register_simple_chore(id,
  name, group)` from `main.gd`, and one `simple_chore_pressed` signal.
- Finish = the world is fully changed. `_finish_*` pays points through
  `Save.earn`, updates the HUD, and refreshes the locks and the job pictures.
- A new day (the Day counter, 5 minutes in the slice) puts dailies back, regrows the
  lawn, and dirties the floor and the windows.
- **Locks:** `_chore_locks()` returns chore name → price of the thing the child does
  not own. A locked chore is **not shown** in the list (§7.5).

### 7.4 Tools, job pictures and the rub

This is the interaction model agreed on 26 December 2026, and it is the important
one for a new person:

1. **Start a job from the world.** A floating picture sits over the place where the
   job is done: mower over the lawn, mop inside the house, basket over the veg plot,
   compost bin over the plants, cloth at a window. Tap the picture, and the job
   starts. `_bubble_specs()` lists them; `_make_bubble()` builds one from a
   `Sprite3D` icon, a soft white disc and an `Area3D` (sphere, radius 1.0). The tap
   ray must set `collide_with_areas = true` (`_bubble_tapped`).
2. **The tool goes in the hand.** `player.set_tool("mower" | "mop" | "can" |
   "bucket" | "shears" | "basket")` shows the prop, so the body says what the job is.
3. **Do the job with a rub.** A drag or a tap of the finger on the screen calls
   `_rub_add()`, which calls `_rub_tick()` every 26 px. `_rub_tick()` does the next
   small step of the running job **at the nearest place the child can reach**
   (3.0–3.2 m). Walking still works too, so both hands and feet do the work.
4. **Wide jobs still need walking.** Mow, water, rake, sweep and edge only change the
   tiles around the child, so the child must walk the lawn and rub where he stands.
5. Job pictures **hide while a job runs**, and for a job that is done or locked.

### 7.5 The Tasks list and the padlock row

- **Tasks** opens one scrolling panel, grouped Yard / Garden / House / Pets / Farm /
  Market, with "N of M done" at the top.
- Every row is **picture-first**: `_chore_icon_stem(name)` maps a chore to its tool
  picture, and `_task_row` puts that picture before the words.
- A row that is ready shows **Start**; a busy row shows a bar and "Doing"; a done row
  says "Well done!".
- **A closed job is not listed.** A chore that needs a plant, a veg plot, a shed or an
  animal the child does not own is hidden. One row at the end shows a **padlock and a
  count** (`+23` at slice 0.21.0), so the child knows more jobs wait for a buy.
  Words are not used.

### 7.6 The shop row and prices

- The bottom row is the catalogue of 20 yard things, each with a picture, each in its
  own colour. A thing with a cost shows **a coin and a number** — never a word.
- A paid thing asks "Spend 30 points?" first; on yes, a red "-30" floats up. Earned
  points float up in green as "+10".
- The chicken costs 30 points and is the only animal for sale so far.

### 7.7 Build mode

Full detail: [house-build-mode.md](house-build-mode.md) §6.

- **Build** on the right. **One tap enters build mode: the parent PIN gate is written
  (`_show_pin_overlay` in `hud.gd`, `Save.parent_pin`) but it is not wired to the
  button yet.** The camera looks down, the roof and the front wall hide, and the grid
  shows.
- The bar has two groups: **House** (open first: floor, wall, wood, stone, carpet,
  then furniture and fireplace, dining table) and **Yard** (the 20 things). Grow
  buttons and **Done** sit on the top row.
- Cards hold a big picture in the middle (`_fit_icon` anchors the picture to the whole
  button), and a Yard card with a cost shows its coin price on the bottom edge.
- On **Done** the door is left open if the child is inside, so an edit never traps
  him. Every change saves the whole house plan to `world["house"]`.

### 7.8 Points, coins and the wallet

- `wallet.json` is an **append-only log** `{id, points, why, at}`. Points are never
  stored as a number; they are earns minus spends. This is what lets two devices
  merge without losing a spend.
- Coins are planned, not built. Full rules in [progression.md](progression.md) §8.

## 8. Save format

Two files in `user://`, on purpose:

- `user://world.json`, `VERSION := 5`. Keys: `version`, `seed`, `props`, `chores`,
  `lawn`, `mopped`, `watered`, `raked`, `weeded`, `sticks`, `swept`, `edged`,
  `first_day`, `layout`, `house`, `parent_pin`, `day_count`, `avatar`, `owned`.
- `user://wallet.json`: `next_id` and the `log`.

`props` are `{id, x, z, rot}` in cells. `lawn`, `mopped`, `watered`, `raked`,
`swept` and `edged` are lists of `"x,z"` keys. `chores` are `{id, state}`.

## 9. Testing on the tablet

Run this before telling anyone a slice is done:

1. Start the app. The points badge, the Day chip, the Tasks button, the item row and
   the thumb stick are all there.
2. **Tasks**: every group shows a picture on every row; the count reads `N of M done`;
   the padlock row is at the end.
3. **Job picture**: tap a lawn picture. The hint changes and the Tasks row says
   "Doing" with a bar.
4. **Rub**: rub or tap the screen. Tiles change at once and the bar moves.
5. **Walk**: the thumb stick moves the child and the camera keeps him between the top
   cards and the bottom bar.
6. **Shop**: tap a card, tap the yard, the ghost is green; a paid thing asks first and
   floats a red "-30".
7. **House**: open the door, walk in, the roof and front wall hide, mop inside.
8. **Build**: enter, switch House and Yard, pick a floor, tap a tile, Done. The child
   is never trapped, and the save comes back after a force-stop.
9. **Me**: hair colours show the real colour; Buy and Wear are styled; Done returns.

## 10. The picture pipeline, and the 25 MiB wall

69 pictures live in `game/icons/`, and they are the only art in the APK.

- Source art is generated at 1024 px on a **plain magenta background (#CD4494)**.
- A Python step keys the magenta out by hue (`b-g > 50`, `r-g > 70`, `g < 140`),
  softens the fringe, trims to the artwork, pads 3 %, then resizes **premultiplied**
  with LANCZOS. It is saved as PNG with **alpha quantised to 8 levels**.
- **The alpha quantisation is what makes the APK fit.** It cut the imported textures
  from 149 KB to 84 KB. Changing a picture back to smooth alpha will break the size cap.
- Two sizes: **48 px** for task-row pictures (drawn at 44 px), **72 px** for the
  pictures in the item row, the shop cards and the Tasks rows at large sizes. 84 px
  everywhere adds about 50 KB and does not fit.
- Each `.import` file is committed with `compress/mode=1` (lossy WebP) and
  `compress/lossy_quality=0.5`.
- `game/export_presets.cfg` has `exclude_filter="build/*"`, which keeps the exported
  APK out of itself.
- There is no atlas yet. If space runs out, **the next fix is one icon atlas**: one
  512 px image plus `AtlasTexture` regions, which removes 69 file headers and 69
  `.import` files from the APK.

## 11. Known gaps (planned, do not "fix" by accident)

| # | Gap | Where it shows |
| --- | --- | --- |
| 1 | Build mode is open to the child | The PIN pad is built but not wired: `_show_pin_overlay` is never called |
| 2 | Tasks and Me stay on screen in build mode | `hud.gd` `set_build_mode` |
| 3 | No cancel for a running job | A child must finish it or walk away; job pictures hide |
| 4 | Pets, farm and market chores are still buttons | No place, no tool, no picture in the world |
| 5 | Sell veg, gutters, fire, repair, trash, dishes, sweep floor, dust, bed | Still pay out from a button |
| 6 | Some bubbles overlap on one plant | Veg and plant jobs sit side by side by hand |
| 7 | Fence picture is white on cream | Low contrast in the item row |
| 8 | 30 fps never measured | No frame-rate test has been run on the tablet |
| 9 | Sound is built-in tones | Never checked by ear, no volume setting |
| 10 | No adult portal, no sign-in, no sync | Feeyaz owns it (§2, [parent-tasks.md](parent-tasks.md)) |
| 11 | Custom parent tasks | Plan only: [parent-tasks.md](parent-tasks.md) |
| 12 | Chores still use the slice day timer | 5 minutes is a test value, not the 04:00 clock |

## 12. Rules for a new slice

1. One small job per slice, taken from the top open row of [features.md](features.md).
2. Bump `version/code` and `version/name` in `game/export_presets.cfg`.
3. Parse check, export, **check the size**, install, look at it on the tablet, take
   screenshots in temp.
4. Update [features.md](features.md) (`[x]` only when it was **seen on the tablet**),
   this file, and the plan file that describes the feature.
5. Every save goes to all three: the published site, the APK download link, and
   GitHub `main`.
6. Keep scripts LF. Do not commit screenshots, `game/build/`, `dist/` or `user://`.
7. Short, simple English (ASD-STE100 style). Less reading, more pictures. Numbers are
   fine for points; coins use `$`, `$$`, `$$$` only.
8. Landscape only. Watch the 25 MiB cap (§10).
9. If a chore is added, add its **picture mapping** in `_chore_icon_stem`, or the row
   is words only.

## 13. The plan files, and what each one is for

| File | Read it for |
| --- | --- |
| [../PLAN.md](../PLAN.md) | The locked decisions: engine, style, accounts, coins, money, phases, the two goals |
| [parent-tasks.md](parent-tasks.md) | Custom parent tasks, points per task, the approval switch, the icon picker, who owns auth |
| [features.md](features.md) | The one work list, in priority order, with status |
| [chore-actions.md](chore-actions.md) | What the child does for every chore, and what is built |
| [chore-audit.md](chore-audit.md) | Can the child see the thing to do, and does the world answer |
| [house-build-mode.md](house-build-mode.md) | The house plan file, the three homes, build mode and its work order |
| [house-interior.md](house-interior.md) | The house, the door, collision and turning things |
| [progression.md](progression.md) | Start screen, character, birthdays, points, shop, coins |
| [gaps-found.md](gaps-found.md) | The holes found in the plan, and where each fix went |
| [gap-plan.md](gap-plan.md) | How each gap is filled: source, licence, cost, week |
| [github-findings.md](github-findings.md) | What GitHub already has, and what we must build |

## 14. Open questions

- May the child use build mode, or is it adult only? Now: adult PIN, but the button
  is visible.
- Which CC0 sound pack replaces the built-in tones, and when?
- Does a tapped prop need a menu, or one button?
- Should a parent task be able to give **coins** as well as points?

## 15. Security note

A GitHub token was pasted into a chat with the agent earlier. **Revoke it** in
GitHub settings if that has not been done, and use your own credentials. Do not put a
token, a key or a password in any tracked file. GitHub pushes use Git Credential
Manager, not a token in a file.
