# House plan, build mode and Tiled

Plan, 24 December 2026. Covers the link https://mapeditor.org (the Tiled map
editor) and the ask: a **build mode** to change the house, add rooms and change
the flooring.

## Status on 26 December 2026 (slice 0.21.0)

Build mode is **built and used on the tablet**: enter with the Build button, a
parent PIN gate, a top-down view with the roof and front wall hidden, the grid, a
floor tool, a wall tool, three floor kinds, furniture (bed, couch, desk, rug, chair,
lamp, table) and now **fireplace and dining table** with their own pictures.

The bar changed three times since this page was written:

- **0.18.0** split the bar into **House** (open first) and **Yard**, and removed the
  duplicate furniture cards from the item row.
- **0.18.1** kept the door open after an edit, so a child inside is never trapped.
- **0.21.0** gave every card one big picture in the middle (`_fit_icon`), with the
  coin price on the bottom edge. The bar got taller so no card is cut off.

Still open, and listed in [handover.md](handover.md) §11: Tasks and Me stay on screen
in build mode, the camera cannot pan or zoom, and a wall tap near a corner can pick
the wrong edge.

## 1. What Tiled is

Tiled is a free, open source **2D tile map editor** for the computer. You paint
tiles on a flat grid. It saves a map file (`.tmx` or JSON `.tmj`). It does not
run the game and does not show 3D.

Godot 4 does **not** open Tiled files by itself. You need a free add-on (YATI)
or a small converter of our own.

So Tiled can do one thing for us: **help us draw the floor plan of the house**
on a grid. It cannot go into the APK. It cannot give the child or the parent a
build mode.

## 2. What we need

Our house is 3D. To edit it, we need two things:

1. **The house as data.** The room is no longer hard-coded. It lives in one
   file, `game/data/house.json`: how many cells, the floor kind of each cell,
   the inner walls and the door. The game builds the house from that file.
2. **Build mode inside the game.** A button that lets the adult tap tiles and
   walls to change them, with a top-down view.

Tiled is **not** needed for either.

## 3. Where Tiled can still help

We (the makers) can draw a house plan in Tiled and convert it to `house.json`.
That is useful if we want many houses drawn quickly on a grid. It costs:
install Tiled on the PC, one small converter script to keep, and the plan must
still fit our rules (front door, cutaway).

**Decision:** build the plan file and the in-game build mode first. Try Tiled
later, only as an outside tool for us, only if we want many plans. It never
ships in the APK.

## 4. The plan file (`game/data/house.json`)

One file holds **all layouts**, under `layouts`. One cell is 2.28 m wide and
1.8 m deep. The house is `cols` x `rows` cells. Each layout has:

| Key | Meaning |
| --- | --- |
| `label`, `note` | Name and one line for the home picker |
| `cols`, `rows` | House size in cells |
| `floor` | One kind for all cells, or a list row by row from the back: `wood`, `stone`, `carpet` |
| `inner_walls_v` | `[i, j]`: wall on the left edge of cell (i, j), i = 1..cols-1 |
| `inner_walls_h` | `[i, j]`: wall on the back edge of cell (i, j), j = 1..rows-1 |
| `door_x` | Middle of the front door, from the house centre |
| `windows` | Local x of each window on the front wall |
| `house_z` | World z of the house centre |
| `wall`, `roof` | `[r, g, b]` colours |
| `wall_height` | Wall height in metres |
| `roof_garden` | `true`: a green roof with a rail and plants |
| `yard_cells` | How far from the middle the child can put props (cells of 2 m) |
| `player_bounds` | `[min x, min z, max x, max z]` for the child |
| `lawn` | Mowing grid: `x`, `z`, `cols`, `rows`, `cell` (metres) |
| `starter` | The things placed on the first day: `id`, `x`, `z` |

A **missing wall is an open way through**. The outer walls and the door are
always built: the front wall has a gap at `door_x`, plus a lintel over the
door. The cutaway is the same for all homes: the roof (and roof garden) and the
front wall hide while the child is inside.

### The three homes

| Layout | House | Rooms | Floors | Plot | Lawn | Mop tiles |
| --- | --- | --- | --- | --- | --- | --- |
| `farm` | 5 x 3, at z -25 | one room | wood | 36 x 46 m | 6 x 4 = 24 | 15 |
| `suburb` | 7 x 4, at z -25 (same yard) | three rooms | wood, stone, carpet | 36 x 46 m | 6 x 4 = 24 | 28 |
| `apartment` | 4 x 3, at z -18, 6 m tall, roof garden | one room | stone | 24 x 30 m | 4 x 2 = 8 | 12 |

- **Farm** is the first room from slice 0.6.7. Nothing changed in it: same
  tiles, door, windows and cutaway.
- **Suburb House:** a big house on the same plot: a front living room (wood), a
  back bedroom (carpet, open way at the middle) and a kitchen and hall side
  (stone, open way at the front right). Four windows.
- **Apartment:** a smaller plot with a tall house and a green roof garden with
  a rail, bushes and flowers. The child walks in the ground floor only; the
  roof garden is seen from outside. Walking on the roof is not built.

Rules that came with the plans:

- The child cannot place a prop inside the house footprint, or outside `yard_cells`.
- The mop chore and the mow chore count the tiles of the chosen home.
- Starter props are part of the layout. An item that does not fit is skipped.

## 5. The home picker

- At the first start (no home chosen yet) the game shows **Pick your home**:
  one card per layout, drawn from the plan (plot, lawn, floor, walls, door).
  Tap a card, then **Start here**. Points start at 30.
- The choice is saved in the world file (`world.layout`). The next starts go
  straight into that home.
- A small **Home** button (under Remove) opens the same menu again. The current
  home says **You live here**; another home asks "Start a new home here? Your
  points go back to 30." before it resets.
- An old save without a layout opens the picker once. Picking starts a new home.

## 6. Build mode (steps 3–5 built, 24 December 2026; pictures and the two groups 0.18.0–0.21.0)

**Test status, 24 December 2026:** built and exported (APK 0.8.1, 25,982,812
bytes). The scripts parse, the game starts headless with no error, and a headless
script ran the real functions: enter build mode, paint cell (1,1) carpet, add and
remove a wall, leave build mode, then start the game again and read the edit back
from the save (carpet colour returned, both walls returned).

The web build (Godot Web, Compatibility renderer) was tested in a real browser
because the tablet was not connected. The full flow was run and photographed:

1. Home picker (Farm).
2. Yard in play.
3. Build mode: top-down view, grid lines, bar.
4. Floor: tap Stone, tap a tile — it turns grey.
5. Floor: tap Carpet, tap another tile — it turns blue.
6. Wall: tap Wall, tap the line between two tiles — a wall goes up.
7. Wall: tap the same line — the wall comes down.
8. Done — play comes back.
9. Close and open the game, then tap Build — the stone and carpet are still
   there.

Screenshots are in `shots/` (not committed).

**0.8.2:** added grow-a-room buttons (Front/Back/Left/Right) to the build bar.
The floor list, inner walls and mop state follow the growth; the build camera
refits. Headless test passed. APK 25,986,908 bytes. Not yet seen on a touch
device.

**0.8.3:** parent PIN gate for build mode (set on first use, 4 digits). Chores
moved from three separate buttons into one **Tasks** list. APK 25,995,100 bytes.

**Not yet seen on the tablet:** the Build button, the top-down view and the bar
buttons still have no touch test on the Samsung SM-X406B. Do that next.

Bugs found in the web test and fixed before this release:

- The floor showed its dirty colour in build mode, so a painted tile looked
  like the old wood. The floor now shows its chosen kind (flat, unshaded) in
  build mode, and the dirty look comes back when you leave.
- The camera was tilted, so the side walls hid part of the floor. The build
  camera is now straight down and orthographic.
- The bar labels overlapped ("Wall" showed "Wa"). The bar now spans the width
  and each button fills its share.
- The zoom buttons stayed on top of the bar. They now hide in build mode.

### What is in the game now

- A **Build** button on the right side, under **Home**. It now asks for a
  4-digit parent PIN first (set on first use).
- Build mode freezes play. The chore cards, the item row, the thumb stick, the
  Remove, Turn, Home and Build buttons all hide. The child stands still and the
  camera stops following him.
- The camera looks straight down at the whole house. Its height is worked out
  from the house size, so the house and one cell around it fit the screen.
- The roof and the front wall hide in build mode, so the whole floor is seen.
- A **grid** of thin dark lines marks every cell edge. It shows only in build
  mode.
- A bar at the bottom holds the controls: **Floor**, **Wall**, **Wood**,
  **Stone**, **Carpet**, and **Done**. The chosen tool and the chosen floor kind
  are bright; the two floor kinds also show their own colour.
- One hint line, top centre, says what to do next.
- **Done** saves nothing extra (every change is saved at once) and goes back to
  play: the camera returns to the child and the chore cards come back.

### Floor edit (step 4)

Tap **Floor** (it is on at the start), tap a floor kind, then tap a tile. The
cell gets that floor at once and the plan is saved. A tap outside the house
shows "Tap inside the house." and changes nothing.

The plan stores the floor as **one list**, row by row from the back:
`floor[cell] = "wood" | "stone" | "carpet"`. A plan in `house.json` may still
hold one kind for the whole house; the game turns it into the list on the first
edit.

### Wall edit (step 5)

Tap **Wall**, then tap a cell edge (a line of the grid). The game takes the
nearest of the four edges of the tapped cell and flips that one wall:

- no wall -> a wall, with a block box, so the child cannot walk through it;
- a wall -> no wall, and the block box goes with it.

The **outer walls** and the **front wall with the door** cannot change. A tap
on one of those says "The outer wall stays."

Both edits build the house again from the plan, then put the mop state back on
the floor tiles (`_restore_floor`), so a painted floor does not lose its clean
or dirty look.

### Where the edited house is saved (step 7, part done)

The whole edited plan is written to `world["house"]` in `user://world.json`
after every change (`Save.set_house_plan`). At start the game reads the layout
from `data/house.json`, then **merges** `world["house"]` over it, so an edited
house always wins over the file. `Save.start_new_home` clears it.

That merge also carries the plot keys (`lawn`, `starter`, `player_bounds`,
`yard_cells`, colours). So if `house.json` changes the plot later, a world that
was edited in build mode keeps the old plot values. Clear `world["house"]` (or
start a new home) to pick up file changes.

### Two groups in the build bar (0.18.0)

The bar was one long row of 19 buttons, so the yard things and the house things
sat side by side. It now has **two groups**:

- **House** (open first): Floor, Wall, Wood, Stone, Carpet, then Table, Chair,
  Lamp, Rug, Bed, Couch, Desk, Fireplace and Dining. The grow buttons
  (Front, Left, Right) sit on the top row next to Done.
- **Yard**: the same 20 things as the item row, each card in its own colour. A
  plain tap picks the thing; the camera pulls back to the whole yard.

The two groups are told apart by a gap on the top row and a bright button. The
item row at the bottom of the play screen hides in build mode, so there is one
row of things at a time. Every option carries its colour, so the bar reads like
icons and not like a list of words.

The item row used to hold the furniture cards a second time (Table, Chair and
Lamp appeared twice, once as a yard thing and once as furniture). The second
copy is gone: furniture lives in the House group only.

### Leaving the house after a build edit (0.18.0, bug fix)

Joel found that after an edit the child inside the house could not get out. Two
things caused it:

1. Every edit builds the door again, and the new door was always shut. An open
   door became a shut one.
2. The door leaf hides with the front wall while the child is inside, so the
   child saw an open gap and a shut door he could not tap.

Fixes: the door state is put back after every rebuild (`_apply_door_state`), and
on **Done** the door is left open when the child is inside, with the hint "Walk
out of the door." A new wall that stands on the child moves him to the nearest
free floor tile (`_unstick_player`).

### Gaps in build mode, still open

| Gap | Effect | Fix |
| --- | --- | --- |
| Parent PIN gate (0.8.3) | Build mode now asks for a 4-digit parent PIN (set on first use); wrong PIN is rejected | Job 26 (parent gate) |
| Add a room (done 0.8.2) | Grow buttons in the build bar add a row or column on a side; the floor list, the inner walls and the mop state follow; the camera refits | Step 6 |
| No pan or zoom | The camera is fixed on the house; a big house looks small | Same step as add a room |
| Coarse edge pick | The nearest of four edges wins, so a tap near a corner may flip the edge next to the one meant | Draw a bright outline on the chosen edge before the change |
| No windows editing | Windows stay where the plan puts them | Later step |
| Grid sees only inside | Taps on the walls or outside do nothing but show a hint | Needs a margin in the camera fit |
| Floor list and mopping | Mopped cells are saved by cell index. A grown house (step 6) must keep the old cells in the same place, or a mop state moves to another tile | Keep the back row fixed when a row is added at the front |

### Open question

May the child use build mode too? Start with adult only.

## 7. Work order

| Step | Job | Status |
| --- | --- | --- |
| 1 | `house.json` and the plan loader: the house is built from the file | [x] |
| 2 | Three homes (farm, suburb, apartment) and the home picker at the start | [x] |
| 3 | Build button, top-down camera, grid, Done button | [x] |
| 4 | Floor edit: tap a tile, pick Wood, Stone or Carpet, save | [x] |
| 5 | Wall edit: tap an edge to add or take down a wall; block boxes follow | [x] |
| 6 | Add a room: grow one row or column on a chosen side; yard and camera limits follow | [~] (built 0.8.2, headless tested) |
| 6a | Build bar split into House and Yard groups; House group first | [~] (0.18.0, headless tested) |
| 6b | The child can walk out of the house after an edit (door left open) | [~] (0.18.0, headless tested) |
| 7 | Save and load `world["house"]` (edited plan from build mode) | partly: save and load are in, a grown room is not |
| 8 | (Later, optional) Draw a plan in Tiled; converter `tools/tiled_to_house.py` to `house.json` | [ ] |
