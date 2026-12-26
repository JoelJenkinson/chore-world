# Chore actions — what the child does for each chore

Every chore must be something the child does in the world, not a button that
pays out. This page is the plan. One row is one small job.

## How a job starts and finishes today (0.21.0)

A child has two doors into the same job, and both are pictures:

1. **The world.** A floating picture sits over the place where the job is done: a
   mower over the lawn, a mop inside the house, a basket over the veg plot. Tap it
   and the job starts, with the tool in the child's hand.
2. **The Tasks list.** Every row carries the picture of the tool. Tap **Start**.

To do the job the child **rubs or taps the screen**. Each 26 px of finger movement,
and each tap, does one small step at the nearest place the child can reach (about
3 m). Walking still does the same work, so both hands and feet count. Wide jobs —
mow, water, rake, sweep, edge — only change the tiles around the child, so the
child must walk the lawn and rub where he stands.

A job that needs a thing the child does not own shows **no picture** and **no row**.
The end of the Tasks list shows one padlock and a count instead.

Status marks: `[x]` a real action in the game and seen on a tablet, `[~]` a real
action built and checked headless only, `[ ]` still a button that pays out.

## The rules we follow

1. A chore has a **place**: the child walks to it, or taps it.
2. A chore has a **tool**: a mower, a mop, a can, a brush, a basket. The child
   holds it, so the body says what the chore is.
3. A chore **changes the world**: tall grass gets cut, a dirty window turns
   clean, a plant goes from dry to wet.
4. A chore that needs a thing the child does not own is **greyed out** in the
   Tasks list, with a short reason ("Buy a chicken first"). The child cannot
   start it.
5. Progress shows in the list while the chore runs, so a long chore feels fair.

## Yard — done

| Chore | What the child does | What changes | Status |
| --- | --- | --- | --- |
| Mow the lawn | Hold the mower, walk over the grass | Tiles turn short and light | [x] |
| Water the lawn | Hold the can, walk over the grass | Tiles turn dark green | [x] |
| Rake leaves | Hold the rake, walk over the leaves | Leaves vanish | [x] |
| Weed beds | Tap each weed | Weeds vanish, one by one | [x] |
| Sweep path | Walk the path tiles | Path turns clean | [x] |
| Pick up sticks | Tap each stick | Sticks vanish | [x] |
| Edge the lawn | Walk the lawn edge | Edge strip turns neat | [x] |

## Garden

| Chore | What the child does | What changes | Needs first | Status |
| --- | --- | --- | --- | --- |
| Plant flowers | Pay 5 points, the bed appears next to the child | A flower bed appears | 5 points | [~] |
| Water trees | Hold the can, walk to each plant | Each plant turns dark green and shakes | A tree, bush or flowers | [~] |
| Compost plants | Hold the bucket, walk to each plant | The plant hops | A plant | [~] |
| Plant veg | Pay 5 points, a veg plot appears next to the child | A veg plot appears | 5 points | [~] |
| Water veg | Hold the can, walk to each veg plot | Plots turn dark green | Veg planted | [~] |
| Compost veg | Hold the bucket, walk to each veg plot | The plot hops | Veg planted | [~] |
| Harvest veg | Hold the basket, walk to each veg plot | One veg goes in the basket | A veg plot | [~] |
| Store veg | Carry the basket to the shed | The basket empties | A shed and a full basket | [~] |
| Sell veg | Carry the crate to the market stall | Points arrive, stall is empty | Veg in the shed | [ ] |
| Plant a tree | Pay 10 points, a small tree pops up next to the child | A tree appears | 10 points | [~] |
| Prune bushes | Hold the shears, walk to each bush | The bush shakes | A bush | [~] |
| Harvest flowers | Hold the basket, walk to the flowers | The bed shakes | Flowers | [~] |

## House

| Chore | What the child does | What changes | Needs first | Status |
| --- | --- | --- | --- | --- |
| Clean windows | Walk to each window with the cloth | Glass goes from grey to bright | — | [x] |
| Mop the floor | Hold the mop, walk on the dirty tiles | Tiles go clean | — | [x] |
| Clean gutters | Climb the ladder, tap the gutter | Leaves fall from the roof | A ladder | [ ] |
| Put out fire | Carry the milk, tap the fire | Flames go out, smoke stops | A fire | [ ] |
| Repair house | Tap the burnt wall with a plank | Burnt wall turns normal | A burnt house | [ ] |
| Take out trash | Pick up the bin bag, walk to the bin | The bag drops in the bin | — | [ ] |
| Wash the dishes | Stand at the sink, rub each plate | Dirty plates turn clean | — | [ ] |
| Sweep floor | Hold the broom, walk the room | Dust piles vanish | — | [ ] |
| Dust furniture | Tap each piece of furniture with a cloth | A dust layer goes | Furniture indoors | [ ] |
| Make the bed | Tap the bed, drag the blanket | The bed looks made | A bed | [ ] |

## Pets

| Chore | What the child does | What changes | Needs first | Status |
| --- | --- | --- | --- | --- |
| Feed the dog | Put a bowl down, tap it | Dog runs to the bowl and eats | A dog | [ ] |
| Feed the cat | Put a bowl down, tap it | Cat walks over and eats | A cat | [ ] |
| Wash the dog | Stand by the dog with the hose | Dog shakes, soap suds go | A dog | [ ] |
| Play with the pet | Tap the ball near the pet | Pet chases the ball | A pet | [ ] |
| Pet the cat | Walk close and tap the cat | Cat purrs, hearts pop up | A cat | [ ] |
| Clean the litter box | Tap the box, scoop | Box turns clean | A cat | [ ] |
| Walk the dog | Tap the lead, walk the path | Dog follows, chore ends at the gate | A dog | [ ] |
| Feed the fish | Tap the tank | Food sinks, fish swim to it | A fish tank | [ ] |
| Clean the fish tank | Tap the tank with the sponge | Glass clears, water looks fresh | A fish tank | [ ] |

## Farm animals

| Chore | What the child does | What changes | Needs first | Status |
| --- | --- | --- | --- | --- |
| Feed the chickens | Scatter feed near the coop | Chickens run to the feed | A chicken | [ ] |
| Collect eggs | Tap each nest box | An egg goes in the basket | A chicken | [ ] |
| Sell eggs | Carry eggs to the stall | Points arrive | Eggs collected | [ ] |
| Feed the cows | Drop hay at the trough | Cows walk to the hay | A cow | [ ] |
| Milk the cow | Tap the cow with the bucket | Bucket fills | A cow | [ ] |
| Sell milk | Carry the churn to the stall | Points arrive | Milk in the churn | [ ] |
| Feed the sheep | Drop hay at the trough | Sheep walk to the hay | A sheep | [ ] |
| Shear the sheep | Tap the sheep with the shears | Wool goes in the basket | A sheep | [ ] |
| Sell wool | Carry wool to the stall | Points arrive | Wool in the basket | [ ] |
| Feed the pig | Tip the bucket in the pen | Pig walks to the food | A pig | [ ] |
| Collect truffles | Tap the dug spots near the pig | Truffles go in the basket | A pig | [ ] |
| Feed the horse | Fill the hay net, tap it | Horse walks to the net | A horse | [ ] |
| Brush the horse | Tap the horse with the brush | Coat looks smooth | A horse | [ ] |
| Collect manure | Tap the pile with the barrow | The pile goes | A horse or a cow | [ ] |

## Market

| Chore | What the child does | What changes | Needs first | Status |
| --- | --- | --- | --- | --- |
| Buy seeds | Walk to the stall, tap the seed box | 5 points go, seeds go in the bag | 5 points | [ ] |
| Buy animal feed | Walk to the stall, tap the feed sack | 5 points go, feed goes in the bag | 5 points | [ ] |
| Sell at the stall | Carry a full crate to the stall | Points arrive | Something to sell | [ ] |

## What is built now (0.21.0)

**Built, with a picture, a tool and a rub** (see the tables above): every yard chore,
windows, mop, and the garden jobs that have a plant standing in the yard.

- **Job pictures in the world** (`_bubble_specs`, `_make_bubble`): a mower over the
  lawn, a can over the grass, a rake, a broom over the path, an edger, the sticks, a
  cloth at a window, a mop inside the house, a basket and a compost bin over the veg
  plot, a can and a bin over the plants, shears over the bushes.
- **Rub to do the job** (`_rub_add`, `_rub_tick`): a drag or a tap does the next step
  at the nearest place within reach. Wide jobs still need walking.
- **Pictures hide** while a job runs, for a job that is done, and for a job whose
  thing the child does not own.
- **The list hides closed jobs**, with one padlock row and a count at the end
  (`_hidden_row` in `hud.gd`).

**Still buttons, with no place in the world:** sell veg, gutters, fire, repair, trash,
dishes, sweep floor, dust, make the bed, every pet chore, every farm chore and the
market chores. Their rows carry a picture but nothing in the world carries one, so
the next slice is to give the pets and the farm animals their own places, tools and
pictures.

- The **lock rule**: a chore that needs a plant, a veg plot, a shed or an
  animal is grey in the Tasks list and shows the price in coins. Place the
  thing and the chore opens.
- **Tools in the hand**: mower, mop, watering can, compost bucket, shears and
  basket. The child holds one at a time, so the body says what the job is.
- **The garden group is real**: plant flowers, plant veg and plant a tree pay
  and put the plant on the ground with a pop. Water trees, water veg, compost
  plants, compost veg, prune bushes, harvest flowers, harvest veg and store veg
  are walk-to jobs with a tool and a progress bar. The veg harvest fills the
  basket, and the shed empties it.
- The **audit** in [chore-audit.md](chore-audit.md) says what the child sees
  for each built chore. It found and fixed four invisible jobs: the sweep path
  had no path, the lawn edge had no edge, wet grass looked the same as dry
  grass, and compost, pruning and picking had no mark on the plant.
- Still buttons: **sell veg**, every house chore except windows and mop, every
  pet chore, every farm chore, and the market chores. They are the next slices,
  top to bottom in each table above.
