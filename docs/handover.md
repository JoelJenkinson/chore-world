# Handover — the build, the code and the rules

For anyone who pulls this repo and builds it: Joel, and Yazo82 (Feeyaz). Written
26 December 2026 at slice **0.20.0**. Read this first, then the plan files in §10.

## 1. What the game is

**Chore World.** A world-builder game for children on Android tablets and phones.
A parent sets real chores; the child does them in the game and earns **points**.
No ads. Landscape only. Simple English on screen.

Only a **vertical slice** exists: one yard, one home, one child, three chores
(mow the lawn, clean the windows, mop the floor), a 20-item build row, a chicken
that costs points, three home layouts, and a build mode for the house.

## 2. The repo

- GitHub: `https://github.com/JoelJenkinson/chore-world.git`, branch `main`.
- Godot 4.8 stable, GDScript, **Compatibility** renderer (OpenGL ES 3.0).
- Last slice: 0.21.0 (a job starts from a floating picture over the place where it is done, the child rubs or taps the screen to do the work by hand, and the Tasks list hides the jobs that wait for a buy, with one padlock row and a count at the end). 0.20.0 gave every chore row a picture of its tool and added the swing, fireplace, dining table and compost bin art.
- The folder `game/` is the Godot project. Open **`game/project.godot`** in the
  editor, not the repo root.
- A public download page lives in `site/` and is served at
  `https://chore-world-download-f6oelf.freebuff.site`. It now serves 0.21.0. It is
  a test build, not a store release. Do not publish from it unless asked.

Two people push to `main`. Pull before you build, and keep the work small.

## 3. Build it on a PC

You need: Godot 4.8 stable (console build for scripts), a JDK 17 and the Android
SDK. On Joel's PC they sit in a temp folder:

```bash
export JAVA_HOME="C:/Users/joelm/AppData/Local/Temp/tc/jdk-17.0.21.1+2"
export ANDROID_HOME="C:/Users/joelm/AppData/Local/Temp/tc/sdk"
```

**Step 1, check the scripts parse** (catches every script error before an
export, which takes minutes):

```bash
/tmp/tc/Godot_v4.8-stable_win64_console.exe --headless --path game --editor --quit 2>&1 \
  | grep -iE "SCRIPT ERROR|Parse Error|Failed to load|ERROR"
```

No output = clean. Any line = fix it before you go on.

**Step 2, export the APK** (release, arm64 only):

```bash
/tmp/tc/Godot_v4.8-stable_win64_console.exe --headless --path game \
  --export-release "Android" build/chore-world.apk
ls -l game/build/chore-world.apk
```

The export path in `game/export_presets.cfg` is `build/chore-world.apk`, so the
file lands in **`game/build/`**. `game/build/` is not in git.

**Step 3, check the size.** Hard limit **25 MiB = 26,214,400 bytes**. The 0.8.3
APK is 25,999,196 bytes, so there are only about 215 KB left. Any new art or
sound needs the size to be watched.

The keystore in `export_presets.cfg` points at Joel's temp `debug.keystore`.
Change those four `keystore/*` lines to your own debug key if the export stops.

## 4. Put it on a tablet

USB, developer options on, USB debugging on:

```bash
ADB=/tmp/pt/platform-tools/adb.exe        # or your own platform-tools
$ADB devices                              # must list one device
$ADB install -r game/build/chore-world.apk
$ADB shell am force-stop com.choreworld.game
$ADB shell monkey -p com.choreworld.game -c android.intent.category.LAUNCHER 1
sleep 9
$ADB exec-out screencap -p > /tmp/shot.png
```

- Package name: `com.choreworld.game`.
- `$ADB shell pm clear com.choreworld.game` wipes the save, for a first-start test.
- Force-stop + relaunch tests that the save came back.
- The test tablet is a Samsung SM-X406B (2112 x 1320 landscape, serial
  `R5GL664J7VR`). The game canvas is the screen x 0.64.
- Do **not** commit screenshots. Keep them in `/tmp`.

## 5. What is in this build, and how it works

| Feature | Where | How it works |
| --- | --- | --- |
| Yard, sky, sun | `main.gd` `_build_light`, `_build_ground` | A 4000 m ground plane and a box under it, so the edge never shows |
| Walk | `player.gd`, `joystick.gd` | Thumb stick sets `input_vector`; speed 7 m/s; the child is clamped to `player_bounds` of the home |
| Camera | `main.gd` `_process`, `_aim_camera` | Follows the child from above the shoulder and keeps him in the free band between the top cards and the bottom bar |
| Item row, place a prop | `hud.gd` `_palette`, `main.gd` `_place_prop` | 20 items from `CATALOGUE`; a ghost follows the finger, green = can place, red = cannot; a second tap on the card stops placing |
| Block boxes | `main.gd` `BLOCK` | Solid props get a StaticBody3D that turns with the prop; flat things (flowers, ball, sand, pool) have none |
| Turn | `hud.gd` `turn_pressed` | Turns the ghost and the placed prop by 90 degrees, saved as `rot` |
| Remove | `hud.gd` `delete_pressed`, `main.gd` `_remove_prop` | Remove mode: tap Remove, tap a thing |
| Tap to use | `main.gd` `_tap_world` | The door opens; any other prop says its name in the hint line |
| House | `main.gd` `_build_house` | Built from the plan: floor cells, outer walls, inner walls, front wall with a door gap and a lintel, windows, door with a block box, roof |
| Cutaway | `main.gd` `_process` | While the child is inside, the front wall and the roof hide, so the camera sees him |
| Mow | `main.gd` `_mow_cell`, `_finish_mow` | Start the chore, walk on the lawn: the tile under the child plus its 4 neighbours get cut. All tiles cut = +10 points |
| Windows | `_on_windows_pressed`, `_finish_windows` | Walk to the front wall while the chore is on: +10 points |
| Mop | `_mop_cell`, `_finish_mop` | Go inside, walk on tiles: dirty to clean, +10 points |
| Chicken | `CATALOGUE` `chicken`, cost 30 | Placing it costs 30 points through the wallet log |
| Home picker | `layout_menu.gd` | First start shows three homes with a plan drawing. Saved in `world.layout`. The **Home** button opens it again |
| Build mode | `main.gd` §build mode, `hud.gd` build bar | See §6 |
| Task list | `hud.gd` `_show_tasks`, `_fill_tasks` | **Tasks** opens one scrolling list, grouped Yard / Garden / House / Pets / Farm / Market, with "N of M done" at the top. A row is the chore name, its state (Ready, Doing with a bar, Well done!) and a **Start** button |
| New day | `main.gd` `_on_new_day` | When a day ends (5 min), the lawn grows back, the floor and the windows get dirty, the weeds and the sticks come back, and every daily chore goes back to waiting. A "Day N" popup says so |
| Sound | `sfx.gd` | Short built-in tones: tap, place, remove, cut, mop, door, points |
| Points | `save.gd` | `wallet.json` is an append-only log. Points = earns - spends, never below 0 |

All three homes come from **`game/data/house.json`**. The game reads the chosen
layout, then merges `world["house"]` (the build-mode edits) over it. The full
key list is in the `_readme` key of that file and in
[house-build-mode.md](house-build-mode.md) §4.

## 6. Build mode (new in 0.8.0)

Full detail: [house-build-mode.md](house-build-mode.md) §6.

- **Build** button on the right, under **Home**. Asks for a 4-digit parent PIN
  (set on first use).
- Play freezes: no chore cards, no item row, no thumb stick. The camera looks
  straight down at the house. The roof and the front wall hide. Grid lines show.
- Bottom bar, two groups. **House** is open first: **Floor**, **Wall**, **Wood**,
  **Stone**, **Carpet**, then the furniture. **Yard** shows the 20 yard things.
  The grow buttons and **Done** are on the top row. The play item row hides.
- On **Done** the door is left open while the child is inside, so an edit never
  locks him in. A new wall on the child moves him to the nearest free tile.
- Floor: pick a kind, tap a tile. Wall: pick **Wall**, tap a grid step. The
  nearest of the four edges of the tapped cell flips. Outer walls and the front
  wall with the door cannot change.
- Every change rebuilds the house and saves the whole plan to
  `world["house"]` at once.
- `Save.start_new_home` throws the edited house away with the rest of the world.
- `game/scripts/save.gd` is now `VERSION := 5` (it added `world["house"]`).

## 7. Save format

Two files, on purpose, so a two-device sync can never lose a spend:

- `user://world.json` — the yard. Last save wins per prop.
  Keys: `version`, `seed`, `props`, `chores`, `lawn`, `mopped`, `first_day`,
  `layout`, `house`.
- `user://wallet.json` — `next_id` and an append-only `log` of
  `{id, points, why, at}`. Points are never stored as a number.

`props` are `{id, x, z, rot}` in cells of 2 m. `lawn` and `mopped` are lists of
`"x,z"` keys.

## 8. Known bugs and gaps (do not fix by accident, they are planned)

| # | Gap | Where it shows |
| --- | --- | --- |
| 1 | Build mode open to the child | No PIN gate (0.8.5); a child may build and edit the home |
| 2 | Add a room | Grow buttons in the build bar (0.8.2); phone test still pending |
| 3 | Build camera is fixed | No pan, no zoom; a big house looks small |
| 4 | Coarse wall pick | The nearest of four edges wins; a tap near a corner can flip the wrong edge |
| 5 | Windows are not editable | They stay where the plan puts them |
| 6 | An edited house freezes its plot | `world["house"]` holds `lawn`, `starter`, `player_bounds` too, so later `house.json` plot changes do not show in that world |
| 7 | A grown house would move mop state | Mopped cells are saved by cell index; keep the back row fixed when rows are added |
| 8 | 30 fps never measured | Job 14. No frame-rate test has been run on the tablet |
| 8a | Build mode never touched on a tablet | The tablet was disconnected on 24 Dec 2026. Logic checked headless and the Web build: enter, paint a floor, add and remove a wall, leave, reload the save. The Build button, the top-down view and the bar buttons are unseen on the tablet |
| 9 | Sound never checked by ear | Built-in tones, no volume setting |
| 10 | Suburb and Apartment chores not finished on the tablet | Code is the same as Farm; only part of the chores were run |
| 11 | The 0.12.0 task list is unseen on the tablet | Built and checked headless only: 32 chores in 6 groups, the count and the rebuild after a state change |

Planned but not built: see the open rows in [features.md](features.md) — grass
regrows (19), shop with padlocks (20), starter clothes (21), garden (22),
chicken feed and egg (23), day clock (24), chore list (25), parent gate (26),
birthdays (27-31), accounts and sync (32-36), coins and store (37-41).

## 9. Rules for a new slice

1. One small job per slice, taken from the top open row of `features.md`.
2. Bump `version/code` and `version/name` in `game/export_presets.cfg`.
3. Parse check, export, install, look at it on the tablet, take screenshots.
4. Update `features.md` (status `[x]` only when it was **seen on the tablet**)
   and the plan file that describes the feature.
5. Keep scripts LF line endings. Do not commit screenshots, `game/build/` or
   `user://` saves.
6. Keep on-screen words short and simple (ASD-STE100 style). Numbers are fine
   for points; coins use `$`, `$$`, `$$$` only.
7. Landscape only. Watch the 25 MiB APK limit.

## 10. The plan files, and what each one is for

| File | Read it for |
| --- | --- |
| [../PLAN.md](../PLAN.md) | The locked decisions: engine, style, chores, accounts, coins, money, phases |
| [features.md](features.md) | The one work list, in priority order, with status |
| [house-build-mode.md](house-build-mode.md) | The house plan file, the three homes, the home picker, build mode and its work order |
| [house-interior.md](house-interior.md) | The plan for the inside of the house |
| [progression.md](progression.md) | Start screen, character, birthdays, points, shop |
| [gaps-found.md](gaps-found.md) | The holes found in the plan, and where each fix went |
| [gap-plan.md](gap-plan.md) | How each gap is filled: source, licence, cost, week |
| [github-findings.md](github-findings.md) | What GitHub already has, and what we must build |

## 11. Open questions

- May the child use build mode, or is it adult only? Start: adult only.
- Which CC0 sound pack replaces the built-in tones, and when?
- Does a tapped prop need a menu, or one button?

## 12. Security note

A GitHub token was pasted into a chat with the agent earlier. **Revoke it** in
GitHub settings if that has not been done, and use your own credentials. Do not
put a token in any tracked file.
