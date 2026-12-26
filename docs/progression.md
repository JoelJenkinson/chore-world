# Progression — start screen, character, Birthdays, points and building

Checked 23 December 2026. This sets the child's game loop on top of
[PLAN.md](../PLAN.md) §2 and §3. Content is bought with **points** from chores.
**Coins** only unlock things early and come much later.

Rules that do not change:

- Nothing is taken away. No missed chore removes points, a room, or a pet.
- A pet never dies and never leaves, even if it is not fed.
- The child never sees a price number. Coins come from an adult's real-money
  purchase, and the buying screen sits behind the parent PIN. A locked coin item shows
  only **$**, **$$** or **$$$** (§8).
- Prices are **flat**. Scarcity comes from 3 new things per category per level.

---

## 1. Start screen

After the child device is linked (`PLAN.md` §2), the child sees one screen.

**No world yet**

- Big **Start** button in the middle, and the avatar standing large beside it.
- Tap Start: pick a character (§2), then the world is made from a seed (`PLAN.md` §3).
- Nothing to read beyond one word.

**World already there**

- The child's **character stands large** on the left, about 60% of the screen
  height, turning slowly, idle animation.
- Behind them, a live small picture of their yard.
- Three big buttons, in this order:
  1. **Play** — loads the last world at the last camera spot.
  2. **My worlds** — up to 3 world cards, each with a snapshot and a name the child
     picks from a picture list ("My Garden", "My Farm", "Big House").
  3. **Me** — the character screen. Always open, always free.
- "New world" sits inside **My worlds**, on the fourth empty card. It is free.
  Deleting a world needs the parent PIN.

**Why the character is large:** the avatar is the thing the child made. It is the
first proof that the game is theirs. Do not shrink it into a menu icon.

### Screen shape (settled 23 December 2026)

The game runs in **landscape only**.

- **Tablet (10 inch) is the design target.** The character is 60% of the screen height
  and the prop drawer sits at the bottom.
- **A phone in landscape works** with the same layout, and the character drops to 40%
  of screen height. Nothing else moves.
- **No portrait in v1.** If the phone is held upright, the app shows a big arrow and
  "Turn the phone". It never shows a squashed layout. The store listing says landscape.
- One layout, two shapes, one set of tests. Two layouts would double the UI work for
  no extra sales.

## 1a. The first minute (first-day script)

The first minute decides if a child comes back. A new child must never land in an
empty yard with nothing to do.

1. The device links, the child picks a character (§2), and the yard is made from a
   seed. It is **not** empty: a small house shell, 6 props, one free veggie plot and a
   ball already sit in it.
2. **One chore is already on the list: mow the lawn.** It is lit, not greyed. The
   child can do it at once, with no parent setup.
3. Mowing pays **10 points**, and the first mow shows the whole loop once: the mower,
   the cut grass, the points popping up, one happy sound.
4. **30 points land in the wallet** from the first-day script, so the shop has
   something the child can afford on day one. The gift is written in the wallet log
   with its own id, so a sync can never duplicate it.
5. The parent's first job is to **edit** that list, not to create it. The list is
   already there, with one chore on it.

This is slice work, not polish. Phase 1 without it is a demo, not a game.

## 2. Character creation and editing

The character screen is the same screen at the start and in the game. There is no
"creation mode" and "editor mode" to build twice.

- Live 3D character, large, on a turntable.
- Tabs down the side: **Hair · Face · Clothes · Shoes · Colour · Done**.
- **Owned** items have no price tag. **Locked** items show a small padlock and the
  price in points, with a cake icon and the birthday that opens them.
- A **Buy** tap on a locked item asks "Spend 30 points?" with a picture of the points
  left. One tap, no second screen, no adult gate — points are the child's.
- Free starter set: **3 tops, 3 bottoms, 3 hairstyles**, plus skin tone and colour
  sliders. Everything else is bought.
- Change anything at any time. Wearing something new is instant
  (`BoneAttachment3D` show/hide, `PLAN.md` §4).

### Bought once, or bought again

Two kinds of item. The child must feel the difference, so the shop shows it:

| Kind | Examples | Rule |
| --- | --- | --- |
| **Worn** | tops, bottoms, shoes, hats, hair styles, hair colours | **Bought once, worn forever.** The shop shows it as unlocked. Put it on any time, on any birthday, in any world. |
| **Placed** | pets, farm animals, seeds, veggie plots, furniture, garden pieces, rooms, tools | **Used up by placing it.** Buy a puppy once, the puppy is in the yard. Want a second puppy? Buy a second puppy. |

So "what I own" is a short list of clothes and hair. The world itself shows the rest.
A placed thing that the child puts **in the box** (removed from the yard) goes back to
"owned" and can be placed again with no second payment. Only placing one more of the
same thing costs points.

The shop marks worn items with a **hanger** icon and placed items with a **box** icon,
so the rule is a picture, not a paragraph.

> **Note, 26 December 2026 (slice 0.21.0):** this file is still the plan for the
> child's loop. What runs today is a slice: points, the wallet log, the shop row with
> coin prices, the character screen, and 32 open chores in six groups. Birthdays,
> coins, and the `done → paid` approval step are **not built**.
>
> The three states in §3a (`waiting`, `done`, `paid`) are the same states a **parent
> task** uses. A tile that waits for the parent shows a sand timer; that is the
> `done` state. See [parent-tasks.md](parent-tasks.md) §5.

## 3. Birthdays (what the plan called "levels")

**A birthday is a level.** The word is the child's word, so the code and the docs use
it too.

### How a birthday happens

1. The parent assigns the **This birthday** list (default **10 chores**, minimum 3,
   maximum 20).
2. The child does them in the real world and taps done; the parent approves.
3. Each chore pays **10 points** (parent can set 5, 10 or 20).
4. When every chore on that list is done and approved, the **birthday** fires.

**Daily chores run beside this list and never block it** (§3a).

### 3a. Two kinds of chore (settled 23 December 2026)

The chore sets the cadence. The parent does not pick it.

| Cadence | Chores | Pays | Resets | Birthday |
| --- | --- | --- | --- | --- |
| **Per birthday** | mow the lawn, clean the windows, mop the house, tidy the shed, wash the car | 10 points each (5, 10 or 20) | when the birthday fires | yes, this list makes it fire |
| **Daily** | feed the animals, water the plants, collect the eggs, make the bed, brush teeth, dishes, tidy toys | 2 points each (1–5) | at 04:00 each day | no |

Why it is split this way:

- A **big job** with a visible result (a mown lawn, a clean window) is worth doing once
  and is worth a lot. A child should not mow the lawn every day.
- A **small job that comes back** (a hungry chicken, a dry plant) is the habit. It pays
  little and often, and it is what keeps the pets and the garden alive.
- **A daily chore can never farm birthdays.** Only the per-birthday list fires one, so
  the birthday waits for real work.

Limits that keep the money honest:

- Daily points stop at **10 a day**. That is 1 point per pet per day (§7) plus change.
- The parent sets two lists: **This birthday** (default 10, range 3–20) and
  **Every day** (default 2, range 0–6).
- Approval is **on** for per-birthday chores and **off** for daily ones by default, so the
  parent is not made to tap four times a day.
- Daily chores **start no new timer while the app is closed**. The child opens the app,
  the day has rolled, and the daily chores are ready again (`gaps-found.md` gap 1).
- **The list is fixed when the birthday starts.** A chore the parent adds mid-level
  waits for the next birthday. A bar that moves backwards after a child has worked
  breaks trust.
- No weekly cadence in v1. "Put the bins out" joins in Phase 5, with its own timer.

### The day clock

- **The day rolls at 04:00 local time.** 04:00 is after bedtime, so a child who plays
  at 21:00 and again at 08:00 sees one night, not two days.
- One roll per open of the app. On the roll: daily chores come back, plants grow one
  stage, pets get hungry, the sell cap resets.
- **Catch-up is capped at 4 days.** A child away for two weeks comes back to four
  days of growth and hunger, not fourteen.
- **A clock that jumps backwards is ignored.** No free second mow by changing the
  phone's time.
- Pets are never punished past hungry, so a long gap costs points, never a pet.

### Three states for a chore

| State | Child sees | What it means |
| --- | --- | --- |
| `waiting` | grey picture | not done yet |
| `done` | amber, small clock | the child tapped; the parent has not answered |
| `paid` | green, points added | approved, and the points are in the wallet |

Points and the birthday bar move only on `paid`. Pending points show as a separate
small pile — "3 chores waiting · 30" — so nothing is promised twice and the bar never
moves backwards.

The save gains a `daily` block: `{"day": 47, "done": ["feed", "water"], "paid": 4}`.

### The birthday

- A cake with **one candle per birthday so far**, lit. The child taps to blow them out
  (mic input is optional later; a tap works now).
- A present opens. It holds **two things**:
  1. **One free item of the child's choice.** The child can pick **any one thing in
     the shop**: something they do not own, something they own and want again (a
     second puppy), and **anything from the next birthday's catalogue**. So on
     birthday 1 the whole of the birthday 1 and birthday 2 catalogue is open for the
     one free pick.
  2. **+20% of the points earned on that level.** 100 earned = 20 points. A short
     level of 3 chores (30 earned) gives 6 points. The percentage is honest, so a
     small list gives a small present.
- The child's avatar gets **slightly taller**, and new things appear in the shop: 3
  per category (§4).
- All chores reset to "not done" for the next birthday. Nothing else resets.

### The arithmetic, checked

Default list (10 chores):

| Item | Number |
| --- | --- |
| Chores in a level | 10 |
| Points per chore | 10 |
| Points earned | 100 |
| Price of one clothing item | 30 |
| Items bought with points | 3 (90 points), 10 left |
| Free birthday item | 1, child's choice |
| Points present (20%) | +20 |
| **Total** | **3 bought + 1 free + 20 points left over** |

Short list (3 chores, the smallest the parent can set):

| Item | Number |
| --- | --- |
| Points earned | 30 |
| Items bought with points | 1 |
| Free birthday item | 1 |
| Points present (20%) | +6 |

So a 3-chore birthday still gives **two new things**: one free item and one bought.
That is the right feel for a small list — small, not empty. Leftover points **carry
forward**.

**Why flat prices:** the shop only shows 3 new things per category per birthday, so
the limit is the catalogue, not the price. A price that climbs with every birthday
makes later levels feel worse for the same work.

**Level 1 is short on purpose.** The first list can be as small as 3 chores, so a new
child reaches one item in the first sitting (3 chores × 10 = 30 points). The parent
chooses; the default is 10.

### The birthday bar

One small bar at the top of the world: a cake icon, a filling slice, and "7 of 10".
No numbers for the child to read. Candles on the cake show how many birthdays.

## 4. What the child can buy

Six groups. Each birthday adds **3 new things** to every group.

| Group | Examples | Price | Notes |
| --- | --- | --- | --- |
| Clothes | tops, bottoms, shoes, hats | 30 (shoes/hat 20) | 3 free of each at the start |
| Hair | styles, 10 colours each | 30 | 3 free at the start |
| Furniture | bed, table, rug, lamp, swing | 20–60 | Placed inside or in the yard |
| Garden | flower bed, tree, path, fence, pond | 15–40 | Flowers and trees are cheap |
| Vegetables | carrot, tomato, potato, pumpkin | 5 per seed, 25 per plot | See §6 |
| House | room, upstairs, porch, new door, new windows | 60–150 | Prefab rooms on the grid, see §5 |
| Pets | dog, cat, chicken, cow | 100–180, then 1 point per day | See §7 |

**Wall paint and flooring** cost **15 points per room** and are the best value in the
game, because colour is a material parameter: no new art, a big visible change.

## 5. Building onto the property

The world is a grid (`PLAN.md` §3). Building follows the same rules as placing a tree.

- **Plot first, house second.** The yard starts at 30 × 30 m. A **land expansion** (60
  points) adds a strip: garden side, then driveway, then barn side. Cap at four
  expansions. A fence marks the edge, so the child can see what is "mine".
- **House = prefab rooms.** A room is a 6 × 6 tile piece with one doorway, bought and
  dropped on a free edge of the house. No free wall drawing in v1. A 6-year-old can
  place a room; almost nobody can draw a floor plan with a finger.
  - Room types: bedroom, kitchen, bathroom, playroom, porch, upstairs.
  - Each type adds **one chore hook** later: kitchen → cooking, bathroom → brushing
    teeth, bedroom → tidying.
- **Paint and floor per room.** Tap a wall: 12 colours. Tap the floor: 12 tiles.
  Both are 15 points and can be changed as often as the child likes for free after
  the first buy.
- **Never block the exits.** Every room must keep a clear path to the door. The ghost
  preview says "no room here" and draws the blocked tile in red.
- **Structural limit:** a hard cap on rooms (say 8) and on props (300). The cap keeps
  the frame rate honest on a cheap phone, and it gives "a bigger house" as a reward
  that never ends the game.

## 6. The veggie garden and flowers

### Vegetable plots

- Start with **1 plot** of 4 squares. Each extra plot is **25 points**, up to 6 plots.
- Each birthday unlocks **3 new vegetables** to plant, in the shop.
- A seed is **5 points**. Plant, then wait: stage 0 → 3, **one stage per day**, or one
  stage per watering chore. Watering is the chore that makes it fast.
- Harvest pays **food**, not points: 2–4 of that vegetable.
- Food is used to **feed animals** (saves 1 point a day per animal) or sold at the
  market stall for **2 points**, capped at **5 sales a day**.

**Why the cap:** harvest that pays points is a loop that prints money. Sell a little,
feed the animals, no loop. The garden's real reward is a full basket and a pretty yard.

### Flowers out front

- A flower bed is 15 points. Then pick flowers from the unlocked set and plant them for
  free. They spread slowly on their own.
- Pure decoration, and that is fine: a full front garden brings **butterflies and
  birds**, and one small "Best Garden" ribbon per birthday. Ribbons are badges, not
  points.

## 7. Pets

- Bought with points: dog, cat, chicken, cow. Chickens and cows also need a **coop**
  (80 points) or a **barn** (150 points) before you can buy them.
- **Cap: 4 pets per world**, 12 across 3 worlds. Past 4, food costs more than chores
  pay, so the game would stall. The **Feed all** button refuses politely at the cap and
  says "your yard is full" in pictures.
- **Feeding costs 1 point per pet per day.** The app shows "Feed 3 pets — 3 points"
  with a picture, and asks before it spends. One **Feed all** button.
- **A hungry pet is sad, not dead.** It sits, it asks, the bowl is empty. It never
  leaves, never blocks the game, and never costs points it does not have. Balance stops
  at zero.
- **Pets pay back**, so they are a choice, not a tax:
  - Chicken: 1 egg a day (food).
  - Cow: 1 milk a day (food).
  - Dog: finds one small prop a day (a ball, a stick, a bone).
  - Cat: no produce, but follows the child and sleeps on the bed. Happiness only, and
    that is allowed.
- A pet's name comes from a picture list, never free typing (child data, `PLAN.md` §2).

## 8. Coins (later, not v1)

Coins do one job: **unlock a thing before its birthday**. They never give points, never
buy a birthday, and are never needed. No loot boxes, no odds, no timers that punish.

### Where a coin comes from — one path only

**An adult buys coins with real money, then gives them to a child.**

1. The adult taps the cog, enters the parent PIN, and opens **Coins**.
2. They pick a pack (about £1.99, £4.99, £9.99). Play Billing takes the money.
3. The adult picks the child and the amount. Family coins can be split as the adult
   likes.
4. The child's shop shows the coins. A coin only unlocks a thing; it never turns into
   points.

### How a child buys with coins — they ask first

Coins are the adult's money, so a child never spends them alone.

1. The child finds an item with a **$**, **$$** or **$$$** mark and taps it. One
   button: **Please buy this**. No number appears anywhere on the child's screen.
2. A small **clock** appears on that item, and that is all. **The child keeps
   playing.** No screen covers the world, nothing blocks a tap, no money price, no
   "ask your mum" nag, no timer that pushes.
3. The request goes to the adult's **Requests** list. It shows on the parent's phone,
   and in adult mode on the child's own device (cog → parent PIN).
4. The adult does one of three things:
   - **Yes** — the coins the child already has pay for it.
   - **Buy coins, then yes** — the adult buys a pack through Play Billing and approves
     in the same flow. This is the only place a real money price ever appears, and it
     is behind the parent PIN.
   - **Not now** — the child sees a soft "not this time". Nothing is taken away, no
     timer runs, and the request simply closes.
5. The child's device shows the answer on the next sync. If the answer is yes, the
   item drops into the world or onto the character with the usual sparkle.

### Three marks, not a price

A locked item that needs coins shows one mark, and nothing else:

| Mark | When | Roughly |
| --- | --- | --- |
| **$** | under £1 | under 50 coins |
| **$$** | £1 up to £10 | 50 to 499 coins |
| **$$$** | over £10 | 500 coins and up |

The band comes from the real value of the coins, using the pack rate: 100 coins for
about £1.99, so **1 coin is about 2p**. The same three marks work in any currency, so
the game needs no per-country price table.

**A coin costs about the same number as the item's points price**, so unlocking a
180-point cow early costs about 180 coins. One rate, easy to check, and it stops a
coin being worth more than the thing it buys.

Why a band and not a number:

- A five-year-old cannot read "180 coins", and a number invites counting and comparing.
- A band still answers the child's real question: is this a small thing or a big thing?
- It keeps a price off the child's screen. A money amount on a child's screen is the
  kind of thing a Families review asks about; a size mark is not.

Today's price list is small, so most items will show **$** and the best ones **$$**.
**$$$** appears when bigger content arrives (a new zone, a big bundle). That is fine.
A child who never sees $$$ has lost nothing.

Rules that keep it calm:

- **Up to 5 waiting requests per child.** That is enough for a real wish list and
  far too few to flood a parent. A sixth tap only greys the clock, with a small
  picture of five clocks, so the child can see the list is full without reading.
- **A long hold takes one back.** Hold the item for **4 seconds**; a ring fills, then
  the clock goes and the request is gone. Let go early and nothing happens. No text,
  no menu.
- **The request works offline.** It waits in `user://` and sends on the next sync
  (`PLAN.md` §2, "Offline first").
- **A points buy needs no adult.** Points come from chores, so the child spends them
  alone (§2). Only coins ask.
- **No price number on any screen the child uses.** The child sees a band mark (below),
  never an amount, never a money sign on its own, never a Buy button. The grown up
  sees the exact coin price in the request.
- The adult sees a **running total spent**, so nobody loses track.
- A coin pack purchase is a real-money event: it is logged in `coinGrants` on the
  server (`PLAN.md` §2), and the request is logged next to it.
- Coins stay **out of v1**. The request path is written down now so the UI is not
  built twice.

## 9. What this means for the build order

| Phase | Addition |
| --- | --- |
| 1 (slice) | Start screen with the large character, **the first-day script (§1a)**, 3 free tops/bottoms/hair, mowing, sound |
| 1 (slice) | Landscape UI on two shapes: 10-inch tablet and a small phone |
| 2 | The day clock (§3a) and the three chore states |
| 2 | Birthdays, points, the cake, the shop with padlocks, first furniture and one room |
| 2 | The two chore cadences: the per-birthday list, the daily list, the 10-a-day cap |
| 2 | Garden plots, 3 vegetables, flowers, one pet with feeding |
| 3 | Land expansion, paint and flooring, world slots, sync of all of it |

The save file gains four blocks and nothing else:

```json
{ "points": 120, "birthday": 3, "candles": 3,
  "owned": ["top_03","hair_07","plot_02"],
  "choreList": { "birthday": 3, "done": [2,3,5] },
  "pets": [ {"id":"dog_01","name":"Biscuit","fed":"2026-12-23"} ] }
```

## 10. Settled — nothing is open

Settled 23 December 2026:

| Question | Answer |
| --- | --- |
| The birthday present | **One free item of the child's choice, plus 20% of the level's points** |
| Where the free pick comes from | **Any one thing in the shop** — owned or not, this birthday or the next one's catalogue |
| Chores per birthday | **Parent picks, default 10**, range 3–20. A short list gives a small points present (3 chores = 6 points). |
| World slots | **3 worlds per child** |
| What stays bought | **Clothes and hair only.** Everything placed is bought again for each copy. |
| The other 2 new things | **Unlock in the shop for points**, as the padlock rule in §2 says |
| Chore cadence | **Two kinds**: per birthday (mow, windows, mop) and daily (feed, water). A birthday waits only on the per-birthday list. |
| Daily chore pay | **2 points**, capped at **10 a day**. Per-birthday chore stays 10. |
| Coin source | **Only an adult's real-money purchase**, then given to a child. |
| Who approves a coin spend | **The adult.** The child taps "Please buy this"; the adult says yes from the coins the child has, or buys more coins and then says yes. Points stay the child's own money. |
| Request limit and cancel | **5 waiting requests** per child. A **4-second long hold** on the item removes one. |
| Database | **PocketBase**, self-hosted, with a cache in the app. |
| A coin price on the child's screen | **A mark, not a price:** **$** under 50 coins, **$$** 50 to 499, **$$$** 500 and up. The exact coin price shows only to the adult. |
| Cap on the free pick | **Clothes, hair and furniture only.** It cannot skip a pet, a room or land. |
| Points across 3 worlds | **One wallet for the child**, shared by all 3 worlds. The child earns once. |
| A changed chore list | **The list is fixed when the birthday starts.** A new chore waits for the next birthday. |
| Age band | **Dropped.** The parent picks **easy** or **bigger kid**. No age is asked for. |
| Screen shape | **Landscape only.** Tablet 10-inch is the target; a phone in landscape works with a 40% character. No portrait in v1. |
| Pets per world | **4**, 12 across 3 worlds. |
| The day clock | **Rolls at 04:00 local**, catch-up capped at 4 days, never backwards. |
| Sibling worlds | **Private to one child.** A sibling visits as a read-only guest. |

**Nothing is open.** Every question is now a decision. Each one is written into this
file, [PLAN.md](../PLAN.md) or [gaps-found.md](gaps-found.md). To change one, say so
and I will change the plan before the code follows it.
