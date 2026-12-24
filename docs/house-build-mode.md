# House plan, build mode and Tiled

Plan, 24 December 2026. Covers the link https://mapeditor.org (the Tiled map
editor) and the ask: a **build mode** to change the house, add rooms and change
the flooring.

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

## 6. Build mode (not built yet)

- A **Build** button. Adult only, behind the parent PIN when job 26 lands.
- In build mode: no chore cards, no prop row, no mowing or mopping. The camera
  looks straight down at the house. A grid and the cell edges show.
- **Floor:** tap a tile, then tap a floor kind (Wood, Stone, Carpet). A second
  control: "Whole room" changes every tile inside the same walls.
- **Wall:** tap a cell edge. No wall -> wall. Wall -> no wall. Outer edges
  cannot lose their wall.
- **Add a room:** tap "Add room", then tap a side of the house. The house grows
  by one row or one column. New cells get floor and outer walls; the old outer
  wall between them comes down. The plan is saved in `world["house"]`.
- Open question: may the child use build mode too? Start with adult only.

## 7. Work order

| Step | Job | Status |
| --- | --- | --- |
| 1 | `house.json` and the plan loader: the house is built from the file | [x] |
| 2 | Three homes (farm, suburb, apartment) and the home picker at the start | [x] |
| 3 | Build button, top-down camera, grid, Done button | [ ] |
| 4 | Floor edit: tap a tile, pick Wood, Stone or Carpet, save | [ ] |
| 5 | Wall edit: tap an edge to add or take down a wall; block boxes follow | [ ] |
| 6 | Add a room: grow one row or column on a chosen side; yard and camera limits follow | [ ] |
| 7 | Save and load `world["house"]` (edited plan from build mode) | [ ] |
| 8 | (Later, optional) Draw a plan in Tiled; converter `tools/tiled_to_house.py` to `house.json` | [ ] |
