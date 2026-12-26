# Gaps found — what the plan still does not say

Checked 23 December 2026, after [progression.md](progression.md) and the tool review
in `PLAN.md` §3.

**Status: all seventeen gaps are closed.** Each one is written into the plan body, so
this file is now the record of what was found and why the fix is the fix, not a list of
work left. Gaps 15, 16 and 17 belong to Phase 3 and Phase 4; the other fourteen are in
the plan from Phase 1 or Phase 2.

Where each one went:

| Gap | Written into |
| --- | --- |
| 1 day clock | `PLAN.md` §2 and §1, `progression.md` §3a |
| 2 chore model | `PLAN.md` §2, `progression.md` §3a |
| 3 two-device sync | `PLAN.md` §2 "Offline first" |
| 4 coin source | `PLAN.md` §1–§2, `progression.md` §8 |
| 5 free pick cap | `PLAN.md` §1, `progression.md` §10 |
| 6 pet cap | `PLAN.md` §1, `progression.md` §7 |
| 7 first minute | `progression.md` §1a, `PLAN.md` §6 |
| 8 push | `PLAN.md` §2 |
| 9 chore states | `PLAN.md` §2, `progression.md` §3a |
| 10 sound | `PLAN.md` §5 "Sound and voice" |
| 11 age band | `PLAN.md` §1 and §2 |
| 12 screen shape | `PLAN.md` §1 and §3, `progression.md` §1 |
| 13 sibling worlds | `PLAN.md` §1 |
| 14 test, budget, recovery | `PLAN.md` §6 "Money budget" and "Test plan"; recovery in `PLAN.md` §2 |
| 15 real money | `PLAN.md` §7 risk 5, `progression.md` §8 |
| 16 server ops | `PLAN.md` §7 risk 5a |
| 17 request states | `PLAN.md` §2, `progression.md` §8 |

Ordered by how much damage the hole did.

---

## Gaps found later

### 15. A parent cannot add their own task — **closed 26 December 2026 (plan only)**

The library only held game chores, so a parent could not reward "sleep in your own
room". Fix: a parent task with **its own picture (picked from all pictures), its own
name, any number of points and a cadence**. Plan: [parent-tasks.md](parent-tasks.md).

### 16. Approval was decided per chore type, not per task — **closed 26 December 2026 (plan only)**

Old rule: approval on for big chores, off for daily ones. That is a guess about a
family. Fix: **a tick box on every task** — give the points at once, or wait for the
parent's yes — with a family default so a parent is not asked 30 times. Same page, §4.

### 17. Nobody owned the account and the adult portal — **closed 26 December 2026**

Feeyaz owns **authentication and the adult portal**: sign-in, consent, child link
codes, the portal screens, the server side of tasks, approvals and points. Joel owns
the game client and the download page. The contract between the two halves is
[parent-tasks.md](parent-tasks.md) §7.

### 18. The APK is full — **open**

At 0.21.0 the APK is 26,213,218 bytes of a 26,214,400 limit: **1,182 bytes spare**.
Every new picture must be measured. The fix when it bites is one **icon atlas** (one
texture plus `AtlasTexture` regions), which also removes 69 `.import` files.

### 19. A child cannot cancel a running job — **open**

The job pictures hide while a job runs, so a wrong start can only be escaped by
finishing or walking away. A red "stop" picture near the child is the obvious fix.

## 1. Nothing defines "a day" — **closed 23 December 2026**

Pet feeding (1 point per pet per day), plant growth (one stage per day), the sell cap
(5 a day), chore reset and the birthday all say **"a day"**. No document says what a
day is.

Unanswered: does the day roll at local midnight, at 4 a.m., or 24 hours after the
child's last visit? A child who opens the app at 11:58 p.m. — is that a new day or the
same one? What about a tablet with the clock changed backwards, or a child who is
away for two weeks and comes back to 14 days of hunger and growth?

**Fix:** one `GameClock` singleton in GDScript. Rules:

- A day rolls at **04:00 local time** (a child who is up at midnight is still in
  yesterday).
- Growth and hunger tick at most **4 days at once**, then stop, so a long break is not
  a disaster.
- The clock **never runs backwards**: store the last day number seen, and if the
  device says it is earlier, keep the old number.
- One `today` integer in the save. Every "per day" rule compares against it.

**Phase 2, one week.** Build it before pets or plants, not after.

## 2. Two chore models that do not match — **answered 23 December 2026**

`PLAN.md` §2 said the parent sets **daily, weekly or once**. `progression.md` §3 said
the parent sets **one list per birthday**. Both cannot be true: a list that refills
every day would fire a birthday once a day, and a child could farm birthdays.

**Answer from you:** keep both, and let the **chore** decide. Mowing and mopping are
once per birthday. Feeding and watering are once a day. I extended that to the rest
of the library:

| Cadence | Chores | Pays | Fires a birthday |
| --- | --- | --- | --- |
| Per birthday | mow, windows, mop, tidy the shed, wash the car | 10 points (5–20) | **yes** |
| Daily | feed animals, water plants, collect eggs, make the bed, brush teeth, dishes, tidy toys | 2 points (1–5), cap 10 a day | no |

**The guard that makes it safe:** only the per-birthday list fires a birthday. A
daily chore pays points and nothing else, so it cannot farm birthdays. The daily cap
of 10 points a day keeps the flat-price economy intact: a birthday still pays about
100, and a week of daily chores pays about 70 at most.

No weekly cadence in v1. The bins wait for Phase 5.

**Written into** `PLAN.md` §1 and §2, `progression.md` §3a. **Phase 2.**

## 3. Money and pets do not survive a two-device sync — **closed 23 December 2026**

`PLAN.md` §2 says "last save wins per prop". That is fine for a tree. It is not fine
for a wallet. Child spends 100 points on a puppy on the phone. Parent's tablet still
holds the old save from ten minutes ago. The tablet syncs and the puppy is gone, but
the 100 points came back. The child will notice, and will be right to be upset.

**Fix:** the save splits into two files:

| File | Sync rule |
| --- | --- |
| `world.json` | last save wins, per prop |
| `wallet.json` — points, owned, pets, birthday, candles | **append-only log of spends and earns**, merged on sync |

A spend is `{"spend": 100, "item": "dog_01", "at": ...}`. Two devices merge logs; a
duplicate spend is dropped by id. Points = earns − spends. Never negative, which the
pet rule already requires.

**Phase 3, with sync.** But the save format must leave room for it in Phase 1.

## 4. Earned coins have no source — **answered 23 December 2026**

`PLAN.md` §9 said the child **can spend earned coins** alone. `progression.md` §8 said
coins only unlock a thing before its birthday. Nothing said how a child earns a coin
without paying.

**Answer from you:** the adult buys coins with real money in the app, then allocates
them to a child. That is the **only** source. The game never gives a free coin.

**Answer again, 23 December 2026:** the child does not spend a coin alone either. The
child asks, and the adult says yes — or buys more coins and then says yes. So the
earlier line in `PLAN.md` §9 ("the child can spend earned coins with no adult") is
replaced. Points are still the child's own money and need no adult.

**Written into** `PLAN.md` §1, §2 and §9, `progression.md` §8 and §10. Two new gaps
follow from it (15 and 16 below); the request flow added gap 17. **Phase 4, with Play
Billing.**

## 5. Coins and the free pick do the same job — **closed 23 December 2026**

Coins "unlock a thing before its birthday". The birthday gift now lets the child pick
**from the next birthday's catalogue**. That is the same power, for free.

**Fix:** the free pick may take next birthday's **clothes, hair and furniture**.
Coins keep the job of unlocking **pets, rooms, land and tools** early. Two tools, two
jobs, no overlap. (This also answers open question 1 in `progression.md` §10: cap the
pick by kind, not by price.)

## 6. No cap on pets, so the game can stall — **closed 23 December 2026**

Feeding is 1 point per pet per day. Points come from chores: about 10 a day. A child
with 12 pets spends 12 a day to stand still, and the garden (a 2-point sale, 5 a day)
cannot cover it. The child then cannot buy anything, and the game feels broken — while
the rules say a pet never leaves.

**Fix:** hard cap of **4 pets per world** (12 for 3 worlds), a **Feed all** button that
refuses politely past the cap, and pet produce worth more than the food it eats
(an egg sells for 2, feeding costs 1). Cap and payback are the whole fix.

## 7. The first minute has nothing in it — **closed 23 December 2026**

A new child links a device, picks a character, and lands in an empty flat yard with no
chores set and no points. `progression.md` §1 sends them straight to Start. There is
nothing to do. That is where children leave.

**Fix:** a **first-day script**, no chores needed: the yard arrives with a small house
shell, 6 props, one free veggie plot, and one chore already on the list ("mow the
lawn") that the child can do at once. 30 points land in the wallet before the parent
does anything. The parent's first task is to edit that list, not to create it.

**Phase 1.** This is slice work, not polish.

## 8. The parent is not told the child finished — **closed 23 December 2026**

The child taps "done". The parent is at work, in another app, on another device.
Nothing tells them. Points wait. The birthday waits. The child taps the cog and can go
no further.

**Fix:** one notice per approval request, from Firebase Cloud Messaging, with a deep
link to the approval screen. Batch requests into one message per day per child ("Sam
finished 3 chores"). No notification reaches the child's device — the child path stays
quiet.

**PocketBase has no push service** (checked 23 December 2026: it has cron jobs and JS
hooks, not push). So the push must be sent by a small cron hook calling FCM HTTP v1.
Until that exists, the parent's app checks for waiting approvals when it opens. That
is enough for the first build and must not be sold as "instant".

**Phase 3.** Needs its own line in the consent text, because push is a data flow.

## 9. Points in limbo have no state — **closed 23 December 2026**

While an approval waits, what does the child see? Not written anywhere. If the child
sees the birthday bar move and then it moves back, trust breaks.

**Fix:** three chore states, shown as three colours: **to do** (grey), **waiting for
a grown-up** (amber, with a little clock), **done** (green, points added). The batch
of pending points shows as a separate small pile: "3 chores waiting · 30". Nothing is
promised twice.

## 10. The app has no sound plan — **closed 23 December 2026**

`PLAN.md` §5 says "a happy sound". `gap-plan.md` says "one sound pass" in week 5. For
a game aimed at four-year-olds, music and voices are not polish, they are the product.
There is also no **spoken word** in the plan, and the youngest player cannot read.

**Fix:** an audio section in `PLAN.md`: one calm music loop per zone (3 loops),
about 40 short SFX (chime, pop, cake, animals, steps, water, mower), and **recorded
voice** for the 20 most common lines ("Well done!", "Tap the cake", "Grown-ups only").
Voice is also the accessibility story for reading. Budget: CC0 SFX packs are fine,
one voice actor for half a day, about £150–£300.

## 11. Age band is collected and never used — **closed 23 December 2026**

`PLAN.md` §2 stores an age band (4–6, 7–9, 10–12) with every child. Nothing in the plan
changes with it. Collecting data you do not use is a Families-policy risk and one more
thing to protect.

**Fix:** either use it — three UI densities, three chore-library depths — or **drop
it** and let the parent pick "easy" or "bigger kid" in settings. My pick is the second.
One less field, one less liability.

## 12. No screen shape — **closed 23 December 2026**

Phones, tablets, portrait, landscape: not decided. The design leans on **the character
60% of the screen height** and a **palette drawer at the bottom**, which is a tablet
idea. On a 5-inch phone in portrait, a 60% child fills the screen and the drawer hides
the world.

**Fix:** **tablet landscape is the design target**; phone landscape is supported with a
smaller character (40%); **portrait is not supported in v1**, and the store listing says
so. One layout, tested on two shapes, is far cheaper than two layouts.

## 13. Two children, one world — **closed 23 December 2026**

`PLAN.md` §4 says sibling avatars "stand in the world together". `PLAN.md` §3 and
`progression.md` §1 give each child **3 worlds of their own**. Can two children build
in the same yard? If they can, who owns it, and whose points paid for the room?

**Fix, v1:** worlds are **private to one child**. A sibling can visit as a guest
(read-only, walks around, waves), never builds and never spends. Shared building is a
Phase 5 feature with its own conflict rules. Saying "no" now is much cheaper than
merging two children's wallets later.

## 14. Nobody has written the test plan, the budget, or the recovery path — **closed 23 December 2026**

Three smaller holes with the same fix — write them down:

- **Test:** no QA plan and no playtest protocol. Fix: 3 children aged 4, 7 and 10 and
  3 parents, once per phase, one page of tasks each, plus a device matrix of 3 phones
  and 2 tablets. The slice already has a frame-rate test; this is the other half.
- **Budget:** the plan counts weeks, never money. Fix: one table — used phone, voice
  actor, Play account, one artist-month for Phase 2, the £25 Play fee, and the £0 for
  everything open source. A plan without a number cannot be approved.
- **Recovery:** if a family loses the parent account (new phone, forgotten password,
  no email access), all three worlds are gone with no way back. Fix: a **recovery
  code** (12 characters, shown once at sign-up, printable) that restores the account,
  plus a "sign in on a new phone" path already covered in §2. Child data must still be
  deletable on request, so the code restores access, not archives.

## 15. Real money is now in the app — **closed 23 December 2026**

Coins come from an adult's purchase, so the app has in-app purchases for the first
time. Nothing in the plan covers prices, refunds, Play Billing setup, or what happens
when a purchase succeeds but the network dies before the coins arrive.

**Fix:**

- **Play Billing 8+** (mandatory since 31 August 2026) with the Godot plugin
  `godot-sdk-integrations/godot-google-play-billing` 3.3.0.
- Coins are **granted on the server**, from a verified purchase token, never by the
  client. PocketBase already holds `coinGrants` (`PLAN.md` §2).
- A purchase that fails to grant sits in "waiting" and is retried. The adult sees it.
- **Refunds** remove coins only if the child still has them. A refund never takes a
  pet or a room back. That is the same rule as a hungry pet: nothing is taken away.
- Prices are set in Play Console, not in the app. No price number is shown to the child; a locked coin item shows only **$**, **$$** or **$$$** (`progression.md` §8).
- **Phase 4.** Not v1. The coin UI is Phase 5 at the earliest.

## 16. We own the server now — nobody owns the ops — **closed 23 December 2026**

PocketBase is self-hosted, so a family's three worlds live on a machine we run. The
plan names no uptime target, no backup test, no patching and no cost beyond "a VPS".

**Fix:**

- One small VPS, about £5–£10 a month, in the region nearest the first market.
- **Nightly backup** off the box, and a **restore tried once** before launch. An
  untested backup is not a backup.
- PocketBase is a single binary: upgrade by swapping it, after a backup.
- A **data processing agreement** with the host, and the host named in the privacy
  policy, because child data is processed there.
- A plain **status page and a support email**, so a parent has somewhere to go.
- **Phase 3.**

## 17. The purchase request has no states — **closed 23 December 2026**

A child asks for an item. Nothing said where the request lives, what the child sees
while it waits, what happens if the adult never answers, or what stops a child asking
again and again. A screen that blocks the game until someone answers is the worst
case: the child sits in front of a clock, and that is a sad screen.

**Fix:**

- Requests live in the `requests` collection on the server (`PLAN.md` §2), and in
  `user://` while offline, so one shape syncs both ways.
- **Up to 5 waiting requests per child**, in one list the adult can answer with one
tap each. A sixth tap only greys the clock, so a child cannot flood the parent.
- **The child cancels one with a 4-second long hold**, and a request expires after **7
days** in case nobody answers. No child waits forever.
- **Three states only:** `waiting`, `yes`, `no`. A `no` is soft ("not this time") and
  takes nothing away.
- Adult mode on the child's own device can answer, so a parent without their phone
  can still say yes.
- Both answers are logged, so a parent can see what was asked and what they spent.
- **Phase 4**, with Play Billing. In Phase 2 the shop with padlocks has no coins yet.

---

## What is not a gap (checked, and fine)

| Thing | Why it is fine |
| --- | --- |
| Free item of the child's choice | Now bounded by kind (gap 5), so it cannot skip a pet or a room. |
| 3 worlds per child | 3 slots × 300 props × about 70 bytes is under 200 KB. Sync and storage are not a problem. |
| PocketBase as the store | MIT, one binary, SQLite, REST, and API rules as filters. Godot needs `HTTPRequest` only. The holes it opens are gaps 8, 16 and 17. |
| A coin spend is a request | The child asks, the adult answers. Points stay instant, so the child still has a part of the game that is fully theirs. |
| Daily chores | Capped at 10 points a day and unable to fire a birthday, so they cannot break the economy or farm birthdays. |
| Flat prices | Scarcity comes from the 3-per-birthday catalogue, not from price. |
| Parents setting 3 chores | The 20% scales honestly: 30 earned gives 6. |
| A hungry pet | Sad, never dead, never a debt. Balance stops at zero. |
| LDtk and map3d | Both checked and rejected, reasons in `PLAN.md` §3. Nothing to revisit. |

## What is left to decide

**Nothing.** On 23 December 2026 you answered the chore model (gap 2), the coin source
(gap 4) and the screen shape and age band (gaps 11 and 12), and you asked me to decide
the rest. I did, in `PLAN.md` §1 "My calls", and every gap above is now written into a
plan body.

The two calls most likely to be revisited:

1. **No portrait** (gap 12). The cost is a parent who installs the app and holds the
   phone upright. The app shows a turn-the-phone arrow, and the listing says landscape.
2. **4 pets per world** (gap 6). The cap keeps food affordable. A child who wants a
   fifth pet will notice. Raising it means raising the daily points cap with it.
