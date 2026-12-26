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
| 18c | Build mode: Build button, top-down grid view, Done button | The adult changes the house, not us | [x] |
| 18d | Build mode, floor: tap a tile, pick Wood, Stone or Carpet | Flooring is the first thing a child asks for | [x] |
| 18e | Build mode, walls: tap a cell edge to add or take down a wall | Rooms appear and go | [x] |
| 18f | The edited house is saved in `world["house"]` and loaded at start | Work must not be lost | [x] |
| 18g | Build mode, add a room: grow one row or column, camera and yard follow | The next build step | [~] |
| 18h | Build mode open to the child (no parent PIN gate) | A child may edit the home | [x] |
| 18i | Day / night cycle: 5-min day, dusk at 4 min, 5s dark, day counter | The world has a day | [~] |
| 18j | Build bar split into two groups: House first (floor, wall, furniture), then Yard | One row of options, no long list of words | [x] |
| 18j1 | Build bar cards hold one big picture in the middle, with the coin price on the bottom edge | A picture is a picture, not a corner sticker | [x] |
| 18k | After a build edit the child can walk out: the door stays open while he is inside | A shut, hidden door locks the child in | [~] |
| 19 | Grass grows back over days, windows get dirty again | The world answers the child | [~] |
| 19a | Window cleaning: go to each window one by one; cleaning animations | The world answers the child | [~] |
| 20 | Shop with padlocks, points prices, "Spend 30 points?" | Points must have a use | [~] |
| 20a | A chore that needs a thing not yet owned is **hidden**, and one padlock row with a count sits at the end of the list | A dead row is clutter; a padlock and a number tell the child more jobs wait for a buy | [x] |
| 20b | Every chore has a real action in the world (`docs/chore-actions.md`) | A tap that pays out is not a game | [~] |
| 20c | Audit every built chore: the child can see the thing to work on and the world answers (`docs/chore-audit.md`) | A bar that fills on nothing is not a chore | [~] |
| 21 | Free starter clothes: 3 tops, 3 bottoms, 3 hair styles | The child owns something at once | [~] |
| 22 | Grow the garden: plant a seed, it grows one stage a day | Daily chores need something alive | [ ] |
| 23 | One pet (a chicken), feed it, it lays an egg | The daily habit | [ ] |
| 24 | Day clock at 04:00, daily chores come back, 4 day cap | Rules fixed in the plan | [ ] |
| 25 | Chore list for the child, three states: ready, doing, well done | The parent loop | [x] |
| 26 | Parent gate (cog, PIN) and approve a chore | Points must be approved | [ ] |

### P1c — Pictures and starting a job (0.19.0 to 0.21.0)

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 26s | 69 pictures: every yard thing, every house thing, every tool, every animal job | A child who cannot read works from pictures | [x] |
| 26t | Every Tasks row shows the picture of its tool, in all six groups | The list reads as pictures, not words | [x] |
| 26u | A floating picture over each place where a job is done; tap it to start | Start a job by looking at the world, not at a menu | [x] |
| 26v | The tool goes in the child's hand when the job starts | The body says what the job is | [x] |
| 26w | Rub or tap the screen to do the next step of the job | The child does the work by hand | [x] |
| 26x | Pictures hide while a job runs, and for jobs that are done or closed | Nothing on screen that cannot be used | [x] |
| 26y | Picture pipeline and the 25 MiB cap: 48 px task art, 72 px item art, 8-level alpha | The APK must stay under the limit | [x] |

## P1b — More chores (Phase 2, second wave)

Chores are grouped by category. We build one category at a time. Rows are in
priority order: top to bottom, left to right within a category.

The Tasks list shows the same six groups, with a count of chores done. It
scrolls, so every chore is reachable on a phone.

A new day puts every daily chore back to waiting. The lawn grows back, the
windows get dirty, the floor gets dirty and the weeds and sticks come back.
(Done in 0.12.0.)

The shop is the bottom row of cards. A coin and a number on a card is its price.
A card the child cannot pay for yet is grey. A paid thing asks "Spend 30
points?" first, nothing is spent until the child taps Yes, and then a red
"-30" floats up. (Done in 0.13.0 and 0.15.0, seen headless only.)

**0.18.0** split the build bar into a **House** group (floor, wall, wood,
stone, carpet, furniture) and a **Yard** group (the 20 yard things), with House
open first. The furniture cards that were listed twice in the item row are gone.
A child who is inside during a build edit now always gets an open door to walk
out of. Checked headless only.

**0.21.0** starts a job in the world. Each job has a floating picture over the
place where it is done: a mower over the lawn, a mop inside the house, a basket
over the veg plot. A child taps the picture to start the job, then rubs or taps
the screen to do the work by hand. A job that needs a thing the child does not
own is not in the list at all. One padlock row at the end of the list says how
many jobs wait for a buy, as a padlock and a number. Seen on the tablet.

**0.20.0** gives every chore row a picture of the tool for that job, in all six
groups, so the Tasks list reads as pictures and not as words. The four missing
item pictures are drawn: swing, fireplace, dining table and compost bin. Build
bar cards and item cards hold a big picture in the middle of the card. Seen on
the tablet.

A chore that needs a thing the child does not have is grey in the Tasks list.
The price of that thing shows next to it as a coin and a number, with no words.
Placing the thing opens the chore. (Done in 0.14.0 and 0.15.0, seen headless
only.)

The coin icon is one drawing in `game/scripts/coin_icon.gd`, used in the points
badge, the shop cards, the clothes shop and the grey chore rows. Points that go
out float up in red as "-30", the same way points earned float up in green.
(Done in 0.15.0.)

The garden group now has real actions (0.16.0): plant flowers, plant veg and
plant a tree pay points and put the plant on the ground; water trees, water veg,
compost plants, compost veg, prune bushes, harvest flowers, harvest veg and
store veg are walk-to jobs with a tool in the child's hand. The rest are still
buttons. The plan for each one, and what is built, is in
[chore-actions.md](chore-actions.md).

### P1b.1 — Yard chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 26a | Water the lawn | Daily yard chore | [~] |
| 26b | Rake leaves | Keep the yard tidy | [~] |
| 26c | Weed garden beds | Keep the yard tidy | [~] |
| 26d | Sweep the path | Keep the yard tidy | [~] |
| 26e | Pick up sticks | Keep the yard tidy | [~] |
| 26f | Edge the lawn | Keep the yard tidy | [~] |

### P1b.2 — Garden chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 26g | Plant flowers (buy first), then water flowers | Buy, then care | [~] |
| 26h | Water trees and bushes (default trees on start) | Daily yard chore | [~] |
| 26i | Compost / fertilize flowers, trees and shrubs | Feed the plants | [~] |
| 26j | Plant vegetables (buy seeds first) | Buy, then plant | [~] |
| 26k | Water vegetables | Daily garden chore | [~] |
| 26l | Compost vegetables | Feed the plants | [~] |
| 26m | Harvest vegetables | Pick the crop | [~] |
| 26n | Store vegetables in a shed | Crops need storage | [~] |
| 26o | Sell vegetables at market | Points from crops | [~] |
| 26p | Plant a tree | Grow the yard | [~] |
| 26q | Prune bushes | Keep plants healthy | [~] |
| 26r | Harvest flowers | Pick the bloom | [~] |

### P1b.3 — House chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 26s | Clean house gutters | Stop a fire | [~] |
| 26t | Put out a house fire with milk (if gutters ignored too long) | Emergency | [~] |
| 26u | Repair a burned house (costs 25% of money) | Consequence | [~] |
| 26v | Take out the trash | Daily house chore | [~] |
| 26w | Wash the dishes | Daily house chore | [~] |
| 26x | Sweep the floor | Daily house chore | [~] |
| 26y | Dust the furniture | Daily house chore | [~] |
| 26z | Make the bed | Daily house chore | [~] |

### P1b.4 — Pet chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 27a | Feed the dog (buy dog first) | Pet care | [~] |
| 27b | Feed the cat (buy cat first) | Pet care | [~] |
| 27c | Wash the dog | Pet care | [~] |
| 27d | Play with the pet | Pet care | [~] |
| 27e | Pet the cat | Pet care | [~] |
| 27f | Clean the litter box | Pet care | [~] |
| 27g | Walk the dog | Pet care | [~] |
| 27h | Feed the fish | Pet care | [~] |
| 27i | Clean the fish tank | Pet care | [~] |

### P1b.5 — Farm animal chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 27j | Feed the chickens (buy chicken first) | Pet care | [~] |
| 27k | Collect eggs (one egg per day per chicken) | Daily reward | [~] |
| 27l | Sell eggs at market | Points from eggs | [~] |
| 27m | Feed the cows (buy cow first) | Pet care | [~] |
| 27n | Milk the cow (one bucket per day per cow) | Daily reward | [~] |
| 27o | Sell milk at market | Points from milk | [~] |
| 27p | Feed the sheep (buy sheep first) | Pet care | [~] |
| 27q | Shear the sheep (wool) | Daily reward | [~] |
| 27r | Sell wool at market | Points from wool | [~] |
| 27s | Feed the pig (buy pig first) | Pet care | [~] |
| 27t | Collect truffles | Daily reward | [~] |
| 27u | Feed the horse (buy horse first) | Pet care | [~] |
| 27v | Brush the horse | Pet care | [~] |
| 27w | Collect manure | Fertilizer | [~] |

### P1b.6 — Market chores

| # | Job | Why | Status |
| --- | --- | --- | --- |
| 27x | Buy seeds at market | Stock the garden | [~] |
| 27y | Buy animal feed at market | Stock the farm | [~] |
| 27z | Sell at the market stall | Turn crops into points | [~] |

## P2 — Birthdays (Phase 2, second half)

| # | Job | Status |
| --- | --- | --- |
| 27 | Birthday bar at the top: a cake, one candle each | [ ] |
| 28 | Birthday fires when the list is done: cake, candles, +20% points | [ ] |
| 29 | One free pick from the shop on the birthday | [ ] |
| 30 | The child gets a little taller, 3 new things per group | [ ] |
| 31 | Chores reset for the next birthday | [ ] |

## P2b — Parent tasks and good behaviour (plan only)

Full plan: [parent-tasks.md](parent-tasks.md). These rows are the agreement between
the game client and the adult side.

| # | Job | Who | Status |
| --- | --- | --- | --- |
| 31a | Parent task group in the child's Tasks list, with picture tiles and a big tick | Joel | [ ] |
| 31b | "Waiting for a grown-up" state on a tile: a sand timer, no points yet | Joel | [ ] |
| 31c | A 4-second long hold takes a wrong tap back, before the answer | Joel | [ ] |
| 31d | Adult-mode form to make a task: picture from all pictures, name, any points, cadence | Joel | [ ] |
| 31e | The approval tick box on **every** task: give at once, or wait for my yes | Joel + Feeyaz | [ ] |
| 31f | The picture picker: the whole picture set, searchable, no uploads | Joel | [ ] |
| 31g | "Waiting for me" list, Yes / Not now, and the points-given totals | Feeyaz | [ ] |
| 31h | The task and completion data contract in §7 of the plan | Feeyaz | [ ] |
| 31i | One local end-to-end try: make a task, tap it, approve it, points arrive | Joel | [ ] |

## P3 — Home and family (Phase 3)

Authentication and the adult portal are **Feeyaz's** work.

| # | Job | Who | Status |
| --- | --- | --- | --- |
| 32 | Parent account, child profiles, one-time code link (PocketBase) | Feeyaz | [ ] |
| 33 | Consent (Epic KWS) before the first code | Feeyaz | [ ] |
| 34 | Sync the world and the wallet log, offline first | Feeyaz | [ ] |
| 35 | Three worlds per child, one wallet | Feeyaz | [ ] |
| 36 | Backup, restore, export and delete | Feeyaz | [ ] |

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
- Does a parent task give coins as well as points? Plan says no.
- Can a child cancel a running job? Today the pictures hide until the job ends.
