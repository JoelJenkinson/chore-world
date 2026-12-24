# Features and tasks, in priority order

This is the one list we work through, top to bottom. It takes the decisions in
[PLAN.md](../PLAN.md) and [progression.md](progression.md) and turns them into
small jobs. The build on the tablet is a **slice**: one yard, one child, one
chore. Later phases add the rest.

Rules for this list:

- One row is one job that can be built and felt on the tablet in a short sitting.
- Order is priority. We do not start a row lower down while one above it is open.
- Every row ends with a new APK installed on the tablet and a look at it.

Status marks: `[x]` done and seen on the tablet, `[~]` built and checked
headless only (not yet seen on the tablet), `[ ]` not done.

---

## P0 — Slice, must feel whole (Phase 1)

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 1 | Flat yard, house, child, camera | The place to play | [x] |
| 2 | Walk with the thumb stick, all four ways | The first thing a child tries | [x] |
| 3 | Item row with 20 things, tap to pick, tap the yard to place | Building is the game | [x] |
| 4 | Mow the lawn: tap the card, walk on the grass, points pop up | The whole loop, once | [x] |
| 5 | 30 points on the first day, so the shop has something in it | Day one is not empty | [x] |
| 6 | Points card, chore card, hint line, item row placed so nothing overlaps | A child must see the child on screen | [x] |
| 7 | Ground is big enough that its edge never shows | Sky under the grass looks broken | [x] |
| 8 | Remove mode: tap Remove, tap a thing, it goes | A child must be able to undo | [x] |
| 9 | Second tap on the chosen card stops placing | The child must be able to stop | [x] |
| 10 | Drag the item row with a finger to move it | The thin bar is too small for a finger | [x] |
| 11 | Hint text tells the child what to do next, in one short line | No reading beyond a few words | [x] |
| 12 | Sound: tap, place, remove, mow, points | Sound is half of "this feels alive" | [x] |
| 13 | One save per world, auto-save on every change | Nothing is lost | [x] |
| 14 | Runs at 30 fps on the tablet | Frame rate is a feature | [ ] |

## P1 — The living world (Phase 2, first half)

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 15 | Tap a thing: the door opens, a prop says its name | "How do I interact?" answered | [x] |
| 16 | Open the house door and go inside (one room, roof lifts off) | The child asks for it, and the tiles chore needs it | [x] |
| 16a | Solid props block the child; flowers, ball, sand and pool do not | The child cannot walk through a tree | [x] |
| 16b | Turn button: fences and other props face any way, saved with the prop | A fence can enclose the garden | [x] |
| 17 | Chore 2: clean the dirty windows | The second chore chosen | [x] |
| 18 | Chore 3: mop the tiles | The third chore chosen | [x] |
| 18a | Buy a chicken for 30 points; it comes in a chicken coop | Points buy a pet | [x] |
| 18b | Pick your home at the start: Farm, Suburb House, Apartment (roof garden); the house is built from `data/house.json` | Three homes, one plan file, same chores | [x] |
| 18c | Build mode: Build button, top-down grid view, Done button | The adult changes the house, not us | [~] |
| 18d | Build mode, floor: tap a tile, pick Wood, Stone or Carpet | Flooring is the first thing a child asks for | [~] |
| 18e | Build mode, walls: tap a cell edge to add or take down a wall | Rooms appear and go | [~] |
| 18f | The edited house is saved in `world["house"]` and loaded at start | Work must not be lost | [~] |
| 18g | Build mode, add a room: grow one row or column, camera and yard follow | The next build step | [ ] |
| 18h | Build mode behind the parent PIN | A child must not redraw the home | [ ] |
| 19 | Grass grows back over days, windows get dirty again | The world answers the child | [ ] |
| 20 | Shop with padlocks, points prices, "Spend 30 points?" | Points must have a use | [ ] |
| 21 | Free starter clothes: 3 tops, 3 bottoms, 3 hair styles | The child owns something at once | [ ] |
| 22 | Grow the garden: plant a seed, it grows one stage a day | Daily chores need something alive | [ ] |
| 23 | One pet (a chicken), feed it, it lays an egg | The daily habit | [ ] |
| 24 | Day clock at 04:00, daily chores come back, 4 day cap | Rules fixed in the plan | [ ] |
| 25 | Chore list for the child, three states: waiting, done, paid | The parent loop | [ ] |
| 26 | Parent gate (cog, PIN) and approve a chore | Points must be approved | [ ] |

## P2 — Birthdays (Phase 2, second half)

| # | Job | Status |
| --- | --- | --- |
| 27 | Birthday bar at the top: a cake, one candle each | [ ] |
| 28 | Birthday fires when the list is done: cake, candles, +20% points | [ ] |
| 29 | One free pick from the shop on the birthday | [ ] |
| 30 | The child gets a little taller, 3 new things per group | [ ] |
| 31 | Chores reset for the next birthday | [ ] |

## P3 — Home and family (Phase 3)

| # | Job | Status |
| --- | --- | --- |
| 32 | Parent account, child profiles, one-time code link (PocketBase) | [ ] |
| 33 | Consent (Epic KWS) before the first code | [ ] |
| 34 | Sync the world and the wallet log, offline first | [ ] |
| 35 | Three worlds per child, one wallet | [ ] |
| 36 | Backup, restore, export and delete | [ ] |

## P4 — Coins and the store (Phase 4)

| # | Job | Status |
| --- | --- | --- |
| 37 | Coin packs by Play Billing, bought by the adult only | [ ] |
| 38 | Child requests an item, clock shows, adult says yes | [ ] |
| 39 | $, $$, $$$ marks only, never a number on the child screen | [ ] |
| 40 | Families policy, data safety form, AAB, store listing | [ ] |
| 41 | Sound pass, voice lines, 3 zones, 100 props (Phase 5) | [ ] |

---

## Open questions

- Does a tapped prop need a menu, or one button only? (job 15)
- Sound: which CC0 pack, and when? (job 12)
