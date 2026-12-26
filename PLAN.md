# Chore World — game plan

A world-builder game for children on Android phones and tablets. A parent sets real
chores. The child does them, and earns **points** and **coins** for the world.
No ads. Parent-owned account, child profiles.

Status: **in build.** Slices 0.12.0 to 0.21.0 are playable on a tablet: the yard,
the house, the chores, the shop, the build mode, the character screen and the job
pictures. Start at [docs/handover.md](docs/handover.md) for the code, the build
commands and the current state. This document holds the four systems the brief asks
for: sign-up, world building, character creation, animation.

**Two goals, equal.** (1) The game must be fun on its own, with no task waiting.
(2) A parent must be able to use it to reinforce good behaviour, with their own
tasks and their own points. See §10 and [docs/parent-tasks.md](docs/parent-tasks.md).

**Who builds what.** Joel owns the game client, art, the APK and the download page.
**Feeyaz owns authentication and the adult portal**: parent sign-in, consent, child
link codes, the web portal, and the server side of tasks, approvals and points.

Decision made on **23 December 2026**: engine is **Godot 4.8**, world style is
**grid and placed props**. Both are fixed. Work does not reopen them.

Companion files:
- [docs/handover.md](docs/handover.md) — the build, the code, the slice routine and the current state.
- [docs/parent-tasks.md](docs/parent-tasks.md) — custom parent tasks, points, the approval switch, the picture picker.
- [docs/github-findings.md](docs/github-findings.md) — what GitHub already has, and what we must build.
- [docs/gaps-found.md](docs/gaps-found.md) — the holes still in this plan, and how to close each one.
- [docs/gap-plan.md](docs/gap-plan.md) — how we fill each gap: source, licence, cost, week.
- [docs/progression.md](docs/progression.md) — start screen, the large character, birthdays, points, building and pets.

---

## 1. Decisions

### Locked

| Decision | Choice | Why |
| --- | --- | --- |
| Engine | **Godot 4.8 (stable, 10 December 2026)** | MIT licence, no royalty, no per-seat fee, small app size. 4.8 adds an Android SDK Manager in the editor (no more manual JDK/NDK setup) and AAR export. |
| World style | **Grid + placed props** | Cheap on low-end phones, easy for a five-year-old, far easier to author art. Voxel is a later mode, not the base. |
| Language of the game client | GDScript | Fast to write, no C# build step. Use C++ only through GDExtension if a hot path needs it. |
| Renderer | Compatibility (OpenGL ES 3.0) | That is the floor for the budget phones we must support. |
| First three chores | **Mow the lawn → clean the windows → mop the tiles** | Chosen by you. Each gives a clear, visible result. |
| Art for the slice | **Free CC0 packs** (the Quaternius family) | Chosen by you. No commission before the slice passes. |
| Child link | **One-time QR code and typed code**, made by the parent | The child gets no login, no email and no password. |
| Build tool | **Our own touch build tool in Godot** | LDtk and map3d were looked at and rejected (§3). Neither makes a touch build tool for a child. |
| World slots | **3 worlds per child**, one wallet of points | Chosen by you. 3 worlds give a child a second try without losing the first. |
| Database | **PocketBase**, self-hosted, MIT, v0.43.3 | Chosen by you. One file holds the database (SQLite), the API, sign-in, live updates and an admin screen. The server holds the truth; the app keeps a cache. |
| Chore cadence | **Two kinds: per birthday and daily** | Chosen by you. Big jobs are once per birthday. Feeding and watering come back every day. |
| Coins | **The adult buys them with real money, then gives them to a child** | Chosen by you. A coin is a gift from a parent, not a wage. The child never sees a price number, only a mark: **$**, **$$** or **$$$** for how dear the thing is. |
| A coin spend | **The child asks, the adult says yes** | Chosen by you. The child taps "Please buy this" on an item, and a clock shows on that item while the child keeps playing. The adult approves it from the coins the child has, or buys more coins and then approves. **Up to 5 waiting requests** per child. A **4-second long hold** removes one. Points stay the child's own money, so a points buy needs no adult. |

### My calls, 23 December 2026

You asked me to decide the rest. These are decisions now, not options. Treat them as
locked until you say otherwise. Every one is cheap to change on paper and expensive to
change in code, so say now if one is wrong.

| Decision | My call | Why |
| --- | --- | --- |
| Age band | **Dropped.** The parent picks **easy** or **bigger kid** in settings. | An unused age field is a Families-policy risk for no gain. Two labels do the same job with no personal data. |
| Screen shape | **Tablet landscape is the design target.** A phone in landscape works, with the character at 40% of screen height. **No portrait in v1**, and the store listing says so. | One layout tested on two shapes is far cheaper than two layouts. A 60% character in phone portrait fills the screen and hides the drawer. |
| Scope of world | **One home plot** (house, yard, garden) that unlocks zones: coop, barn, rooftop garden. | A town needs roads, traffic and a map. A home plot is where the chores are. |
| Day clock | **Rolls at 04:00 local time.** Catch-up is **capped at 4 days**. A clock that jumps backwards is ignored. | 04:00 is after bedtime. The cap means a child back from a week away is not met with a ruined garden. |
| Sibling worlds | **Worlds are private to one child.** A sibling can visit as a **read-only guest**: walk, wave, no building, no spending. | Shared building needs conflict rules and two wallets. A visit gives the fun without the fights. |
| A changed chore list | **The list is fixed when the birthday starts.** A chore added mid-level waits for the next birthday. | A moving bar confuses a child and can end a birthday early. |
| Free pick cap | The birthday free pick takes **clothes, hair or furniture** only. | It cannot skip a pet, a room or land, so coins keep their own job. |
| Coin packs | **Three packs: 100 coins for £1.99, 300 for £4.99, 700 for £9.99.** One coin is worth about one point of early unlock. | Simple numbers, a clear better deal on the big pack, and no odds or random content. Prices are set in Play Console, not in the app. |
| Pets | **4 pets per world**, 12 across 3 worlds. | Feeding costs 1 point a day. Past 4, chores cannot pay the food bill and the game feels broken. |

---

## 2. Sign-up and accounts

### Rule that shapes everything

A child-directed app on Google Play must follow the **Families Policy**, and
child data needs **verifiable parental consent** under COPPA (US) and GDPR-K (EU,
age 13–16 by country). `Designed for Families` is folded into that policy now.

Two hard consequences:

- **Do not use Google Sign-In or Play Games for the child.** Google's API policy
  says apps aimed at children should not use them.
- **Do not create a login for the child.** A child password is "authentication
  information from a child" — sensitive data with recovery burden and no benefit.

### The model: one parent login, child profiles linked by code

```
families/{parentUid}                     <- the only real account
  children/{childId}                     <- a data record, not a login
    nickname, mode (easy | bigger kid), avatar{}, progress{}, coins, points, chores[]
    linkCodes[]                          <- short-lived, one use
  devices/{deviceId}                     <- a linked child device
    childId, token, lastSeen
```

This tree is a picture, not a file path. In PocketBase it becomes collections with
the same names (§2, "Where the data lives").

This is the same shape as Sago Mini / Piknik (one parent account, up to 5 child
profiles, parent gate on settings) and Toca Boca ID. The code link is the same idea
as Netflix's TV code or a Nintendo family link.

### Flow, as agreed

**On the child's phone or tablet (first run)**

1. One big **Start** button. No text to read, no sign-in screen.
2. Start opens a choice of two: **Scan the code** (camera) or **Type the code**
   (a big number pad at the bottom).
3. The link gives this device one child. The child's name and avatar are already
there. The child types no login.

**On the parent's phone**

4. **Parent account.** Parent installs the same app and signs in with **email and
   password, or with Google** (PocketBase auth, §2). Play Store sign-in is not
   offered: PocketBase has no OAuth2 provider for it. This is the only real account.
5. **Adult gate**, then **"Add a child"**: nickname, **easy** or **bigger kid**,
   and the avatar. Up to 5 profiles. No age is asked for or stored.
6. The app then shows a **QR code** on the parent's screen, with the same code as
   letters and numbers underneath, for a camera that will not work.
7. The parent notice and consent come before the first code is made — a code is the
   point where child data starts moving. **Epic Kids Web Services (KWS)** does the
   consent, free at any scale, REST only, so Godot calls it with `HTTPRequest` and
   needs no plugin. PRIVO is the paid fallback.

**Adult mode on the child's device**

8. A small **cog** sits in the corner of the child's world, always in the same spot.
9. Tap it → **"Grown-up?"** → enter the parent PIN. Then the parent can set tasks,
   approve them, give rewards, answer coin requests (yes, no, or buy more coins
   first), and change settings.
10. **"Log out as parent"** puts the device straight back into the child's world. No
    re-link, no code, no browser. Adult mode also locks itself after 5 minutes with
    no touch.

### Rules for the link code

- Six characters from a clear alphabet: no `O/0`, `I/1`, `S/5`. The QR holds the
  same six characters, so either path works.
- **One use, ten minutes.** The parent can make a new code at any time from the
  child's settings. A code that leaks is then worth nothing.
- Six characters plus a QR. The parent's screen shows both, and a **Make a new
  code** button next to them.
- After the link, the device keeps a **device token** — long-lived but revocable.
  The parent sees a device list: "Pixel 6a — linked 12 Dec" with a **Remove** button.
- Store the token in the Android Keystore, never in plain text in the save file.
- Unlinking or removing a device must keep the child's world. Data stays on the
  parent account; the device just loses the key.

### One device or five (both allowed)

You chose both shapes, so the code decides which one you get:

- **Code for one child** → the device becomes that child's device. Start goes straight
  into their world. Good when each child has a phone or tablet.
- **Code for the family** (a switch on the parent's screen) → the device holds all the
  children. Start shows big avatar tiles, and the child taps their face.
- On the family device the optional **child PIN** turns on for any child who wants it,
  so a sibling cannot spend their coins. Four digits, big pad, and it is not the
  parent PIN.
- A parent can change the mode later. Changing the mode never deletes a world.

### A new device for a child who already plays

A child gets a new phone. Two paths work. **The first one is the main path.**

**Path A — parent signs in on the new device (no QR needed)**

1. Install the app on the new device. The Start screen shows a small "Grown-up?" link
   under the button, for this case only.
2. The parent signs in (email, or Google) and enters the parent PIN.
3. The app lists the family's children as big tiles: name and avatar. The parent taps
   the child who gets this device.
4. The app asks **"Hand it to <name>?"**. Tap yes, and the device becomes that child's
   device. Adult mode closes; the child's world opens. No code, no camera.
5. If the parent wants the family mode instead, they pick **"All the children on this
   device"** at step 3.

**Path B — a fresh code (the child device links itself)**

1. On the parent's phone: child settings → **Make a new code**. The old code is dead;
   the new code is six characters and a QR, and it lives 10 minutes.
2. The child scans or types it on the new device. Same result as Path A.
3. A **device limit** applies: 3 devices per child, 5 per family. The parent sees the
   device list and can remove an old phone. This stops one account being passed around.

**What happens to the old device:** nothing breaks. The old device keeps working until
an adult removes it from the device list. Its world is the same world — data lives on
the parent account, not on the device. Two devices used at the same time is fine;
last save wins per prop, and the sync rule in §3 applies.

**Why the parent must sign in and not the child:** the child has no email and no
password. The parent's sign-in is the proof that an adult allowed this device.

### The adult credential — decided

**A parent PIN of 4–6 digits, set once at sign-up.**

Google and Play Store sign-in do **not** give the app a password, so a PIN is the
only option that works with all three sign-in methods. Rules:

- The server stores a slow hash. Five wrong tries = a two-minute wait, then longer
  waits, plus a notice on the parent's own phone.
- It is **not** the child's profile PIN. Two different numbers, two different jobs.
- "Forgot the PIN" = sign in again with Google or email, then set a new PIN. No
  support ticket.
- **Recovery code.** At sign-up the parent gets a **12-character recovery code**, shown
  once, in a form that can be printed or photographed. It restores the account when the
  password and the email are both lost. Lose the account and all 3 worlds per child go
  with it, so this is not optional. The code restores **access only**: a parent can
  still delete a child's data for good.
- **Adult mode locks itself after 5 minutes with no touch**, and always on
  "Log out as parent". A parent who puts the phone down does not leave the settings
  open.

### Never collect

Real name, birth date, photo, voice recording, location, contacts, advertising ID.
No third-party analytics or crash SDK on the child path until each one is checked
against the Families policy. No chat in v1. Later: only family-to-family invites,
push-to-talk, and no free typing.

### Chores and rewards loop

- Parent picks from a **chore library**. Each entry has a picture, because words
  exclude the youngest player.
- Parent can also add their **own task**, with their own points and a picture from
  the game's picture set: "sleep in your own room, 50". Every task, game chore or
  parent task, carries a **tick box**: give the points at once, or wait for the
  parent's yes. Full plan in [parent-tasks.md](docs/parent-tasks.md).
- The **chore itself** sets the cadence. The parent does not choose it. There are two
  cadences, and no weekly one in v1:

| Cadence | Chores | When it pays | Counts for the birthday |
| --- | --- | --- | --- |
| **Per birthday** | mow the lawn, clean the windows, mop the house, tidy the shed, wash the car | once, when approved | **yes** |
| **Daily** | feed the animals, water the plants, collect the eggs, make the bed, brush teeth, dishes, tidy toys | every day, at the 04:00 roll | no |

- **The birthday waits only on the per-birthday list.** A daily chore never blocks a
  birthday, and never makes a second one.
- **Points:** a per-birthday chore pays 10 (parent can pick 5, 10 or 20). A daily chore
  pays 2 (parent can pick 1–5), and daily points stop at **10 a day**. Without that
  cap, five daily chores would pay more in a week than a whole birthday.
- The parent sets two lists: **This birthday** (default 10, range 3–20) and
  **Every day** (default 2, range 0–6).
- Approval is **on** by default for per-birthday chores and **off** by default for
  daily ones. Four approval taps every day is how a parent stops using the app.
- Child sees a picture task list in the game. Doing the real chore unlocks the
  matching in-game action — mowing the in-game lawn, feeding the in-game chickens.
  **The game action is the reward, not a second job.**
- **Three states per chore, and only three:** `waiting` (not done), `done` (the child
  tapped, the parent has not answered), `paid` (approved, points in the wallet). Money
  moves only on `paid`. A `done` chore shows a small sand timer, so the child knows it
  is in the parent's hands.
- **The day rolls at 04:00 local.** One roll per open of the app: dailies come back,
  plants grow one stage, pets get hungry. Catch-up stops at **4 days**, and a clock
  set backwards is ignored, so nobody comes back to a disaster.
- **One notice per child per day.** The parent gets one message, not one per chore:
  "Sam has 3 chores waiting". Until push exists (Phase 4), the parent app shows the
  same count when it opens. No push is promised in Phase 1.
- Approval: parent taps approve. Photo proof exists in OpenChore but I recommend
  against it — a photo is child data and a retention problem.
- Honest limits to design for: a child can tap "done" without doing the chore.
  There is no way to verify real chores and no gadget should pretend to. The
  trust is the parent's approval tap.
- **Points** are the child's money. They are earned from chores and **spent** on
  clothes, hair, furniture, garden, rooms and pets. Full price list in
  [progression.md](docs/progression.md).
- **A birthday is a level.** All assigned chores done = a cake, one more candle,
  one free item of the child's choice, +20% of the points earned on that level, and
  3 new things per category. Chores reset; nothing else does.
- **Coins** come later and do one job: unlock a thing before its birthday. They
  never buy points and are never required. **One source only: the adult buys a coin
  pack with real money through Play Billing, then gives the coins to a child.** The
  child never sees a price number and never sees a Buy button. The adult picks the
  child and the amount, and sees a running total of what they have spent.
- **A locked coin item shows one mark, not a price:** **$**, **$$** or **$$$**. The
  child cannot read a number and must never be sold to, so the shop shows a band, not
  an amount. The adult sees the exact coin price (`progression.md` §8).
- **A coin spend is a request, not a tap.** Coins are the adult's money, so the
  child cannot spend them alone. The child taps **Please buy this** on an item. A
  small **clock** then sits on that item in the shop, and **the child keeps playing**.
  Nothing covers the screen. The request lands in the adult's **Requests** list, on
  the parent phone and in adult mode on the child's device. The adult does one of
  three things:
  1. **Yes** — the coins the child has pay for it.
  2. **Buy coins, then yes** — the adult buys a pack through Play Billing and
     approves in the same flow. This is the only place a money price is shown, and
     it is behind the parent PIN.
  3. **Not now** — the child sees a soft "not this time" and nothing is lost. No
     points are taken, no item is removed, no timer runs.
- **Up to 5 waiting requests per child.** A sixth tap does nothing but show the
  clock greyed out, so a child cannot flood the parent by tapping everything. The
  adult sees the 5 in one list and can answer each with one tap.
- **The child takes a request back with a long hold.** Hold the item for **4
  seconds** with a countdown ring, and that request is removed. Simple, and it needs
  no reading.
- **Requests work offline.** A request made with no network waits in `user://` and
  is sent on the next sync. The adult's answer comes back the same way.
- **Points are not requests.** Points are earned from chores, so the child spends
  them with no adult (`progression.md` §2). Only coins need a yes.
- Missing a chore never takes progress away. No streak punishment in the child's
  view. This is a game for a nine-year-old, not a debt collector.

### Where the data lives — PocketBase (settled 23 December 2026)

We run **PocketBase** on our own small server. It is one Go binary with SQLite, a
REST API, sign-in, live updates over SSE, JS hooks, cron jobs and an admin screen.
MIT licence. Version checked: **v0.43.3, 18 December 2026**. Note that its GitHub
repo is archived because development moved to `ganigeorgiev.com/pocketbase/pocketbase`.
It is **self-hosted only** — there is no hosted plan to sign up for.

| Collection | Holds | Who can read it |
| --- | --- | --- |
| `parents` | email, PIN hash, recovery code hash | that parent only |
| `children` | nickname, easy / bigger kid, avatar, birthday, candles | that parent |
| `devices` | childId, token hash, lastSeen | that parent |
| `worlds` | childId, slot 1–3, the `world.json` body | that parent |
| `wallet` | **append-only** earns and spends | that parent, create only, no update |
| `chores` | list id, cadence, which days are done | that parent |
| `coinGrants` | amount, from parent, to child, date | that parent |
| `requests` | childId, item id, state (`waiting`, `yes`, `no`), date | that parent; the child device creates one |

Rules that come with this choice:

- **API rules are filter expressions**, so `parentId = @request.auth.id` on every
  collection means one family can never see another family's rows. There is no
  server code to forget to write.
- **The child device never holds a parent token.** It holds a device token, stored
  hashed on the server and in the Android Keystore on the phone.
- **Godot talks to it with `HTTPRequest` only.** No plugin, no SDK. Live updates
  (SSE) are optional and used only on the parent's approval screen.
- **There is no push service in PocketBase.** Its cron jobs can call Firebase Cloud
  Messaging (HTTP v1) from a JS hook, but that is Phase 4 work. Until then the
  parent's app checks for waiting approvals when it opens. Do not promise a push
  notification in Phase 1.
- **Sign-in:** email and password, or Google through OAuth2. Play Store sign-in is
  not an OAuth2 provider, so **email is the base path** and Google is the shortcut.
- **Backups:** PocketBase has a built-in daily backup. Copy the SQLite file nightly
  to a second place. A lost database is three worlds per child.
- **Cost:** one small VPS, about £5–£10 a month.
- **Legal:** the VPS host processes child data, so it needs a data processing
  agreement, and the privacy policy must name it.

### Offline first

The game must run with no network. The account only syncs progress between the
phone and the tablet. Every write is queued locally and synced later.

The app keeps a **cache** in `user://`: `world.json` per world plus `wallet.json`.
The cache is the truth while the device is offline, and the server is the truth
when it is not. On a clash, `world.json` keeps the last save per prop, and the
`wallet` log merges by id so no spend is lost (gaps-found gap 3).

---

## 3. World building

### Shape of the world

Two layers, saved separately:

1. **Ground** — a small height field (say 40 × 40 m) generated from one seed.
   Flat is fine and safer for placement. Zones: yard, garden, coop, barn,
   driveway, house interior, rooftop (city variant).
2. **Props** — everything the child or we place: house shell, fence, tree, flower
   bed, chicken, cow, tractor, swing, veggie plot, furniture.

Keep the total prop count capped (e.g. 300). A cap keeps the frame rate honest and
gives us "unlock more space" as a points reward.

### The build tool

- **Palette drawer** at the bottom: one picture per prop, grouped in tabs
  (Nature, House, Animals, Fun, My Stuff).
- **Drag** a prop from the drawer onto the world.
- **Ghost preview** follows the finger. Green = valid, red = not valid, with a
  reason in a picture bubble ("too close to the fence").
- **Snap to grid** with a gentle magnet. Slight free rotation by dragging a ring.
- **Two-finger** rotate camera, pinch zoom, one-finger drag on empty ground pans.
- **Tap a placed prop** to select: rotate, move, store in the box, or recolour
  (recolour matters more to kids than moving).
- **Undo / redo** buttons, always visible. Children experiment, and they get upset
  when a thing disappears with no way back.
- **Auto-save** every change, with a recovery copy.

### Why not LDtk or map3d (looked at 23 December 2026)

Both were checked. Neither fits, for a plain reason.

- **[LDtk](https://ldtk.io/) is 2D only.** Its own site says "no isometric 3D here".
  It makes tile layers and entity lists for platformers and top-down games. Our world
  is a 3D yard with a walking child and a camera. Nothing in LDtk survives that jump,
  and the Godot importer builds `TileMapLayer` nodes, not 3D props.
  **Verdict: no.** Take one idea from it, the **entity layer**: a level is a list of
  objects with typed fields. Our props are already that.
- **[map3d](https://github.com/cartesiancs/map3d) is a web map tool, MIT.** It pulls
  building outlines from OpenStreetMap, stands them up, and exports one GLB. It makes
  **real cities**, not a child's own yard, and it cannot be played in. It also cannot
  run inside a Godot Android build: it is React and Three.js in a browser.
  **Verdict: no, and no use for it.** Our yard is not a real place, so real maps are
  the wrong kind of input.

What both of them do well is what we already planned: **a grid, a palette of objects,
and a saved list of what was placed where.** That is the whole build tool. It is about
three weeks of work (§6, gap-plan §1), and it has to be in the game, on the child's
touch screen, not in a desk tool before the game starts.

### Save format

Follow the Aava lesson: **the ground is a number, only the changes are stored.**

```json
{ "version": 1, "seed": 88213,
  "props": [ {"id":"tree_01","x":4,"z":-9,"rot":90,"c":"#4c9a2a"} ],
  "zones": { "garden": {"unlocked": true} },
  "chores": [ {"id":"mow","state":"done","day":12} ] }
```

Small, readable, easy to sync, easy to migrate. Every save carries a version number
and a migration function.

### The living layer (this is what makes it a game, not an editor)

Props have state and a timer. This is the cheapest path to "the world answers you":

| Object | State | Chore | Result |
| --- | --- | --- | --- |
| Lawn | grass height 0–3 | mow | grows back over days; mowing drops "grass" pickup. **Chore 1.** |
| Windows | dirty 0–3 | clean | sparkle particles, sun rays. **Chore 2.** |
| Floor tiles | dirty 0–3 | mop | wet shine, footprints fade. **Chore 3.** |
| Veggie patch | empty → seedling → grown | water, pick | carrots appear in the basket |
| Chickens | hunger 0–3 | feed, collect eggs | eggs in the coop, chickens follow you |
| Cow | hunger, milk level | feed, milk | milk churn |
| Kitchen | — | cook | a dish appears; family sits to eat |
| Bin | full | put out | truck arrives on bin day |

- Growth ticks while the app is closed, but **capped at one day** so a child is
  never met with a disaster.
- Everything only moves forward. No death, no disease, no weeds that kill.
- Small events give life: a bird lands, the dog runs past, rain, sunset, the bus.

### Performance rules for cheap phones

- Compatibility renderer (OpenGL ES 3.0) as the floor.
- **Landscape only.** The UI is built once, for a 16:9–16:10 screen, and it scales.
- Test on two shapes: a 10-inch tablet and a 5.5-inch phone. The character is 60% of
  screen height on the tablet and 40% on the phone.
- One texture atlas per art pack; vertex colours instead of textures where possible.
- MultiMesh for grass, fences, pickups.
- Merge a building into one mesh.
- Never more than ~4 animated characters on screen.
- Target 30 fps on a 2019 budget phone; measure on a real device from week one.

---

## 4. Character creation

### Bodies

The brief asks for male and female, then customise. Keep it kind and simple:

- **Three body shapes**: girl, boy, and a neutral "just me" shape. Same height range,
  same rig, so every outfit fits all three.
- Body shape is one axis (height/slim), done with bone scale plus two blendshapes,
  not a separate model.
- Stylised low-poly, big head, small hands. Cheap to animate and it reads well on a
  small screen.

### Slots

Body · skin tone (8) · hair style (12) · hair colour (10) · eyes (6) ·
brows (4) · top (10) · bottom (8) · shoes (6) · hat (6) · glasses (4) · extras
(backpack, wings, cape — bought with coins later).

### How it is built

- **One skinned base mesh** with a shared skeleton (about 22 bones).
- **Hair, hats, glasses, clothes** are separate meshes attached to bones with
  `BoneAttachment3D`. Swapping = hide/show. No mesh combining, no re-skinning, so
  swapping is instant on a phone.
- **Colour** is a material parameter per slot, not a new texture. One atlas, one
  shader, thousands of looks.
- **Face** uses 2–3 blendshapes plus a texture morph atlas if we want smiles.
  Do not build a full face rig for kids' avatars.

### The builder screen

- Live 3D character on a turntable, slightly turning, idle animation playing.
- Big icon tabs down the side: hair, face, clothes, colours, done.
- Arrows left/right to cycle. No dropdowns, no small targets.
- A row of colour swatches as fat circles. Safe palette, nothing muddy.
- Dice button: random. Children press it ten times before they settle.
- Big green "That's me!" button. Nothing else on screen.
- The child avatar is reused for the parent and for siblings, so the family can all
  stand in the world together.

### Save

```json
{ "body":"girl","skin":"#c68b59","hair":"braid_02","hairColor":"#3b2314",
  "top":"tshirt","topColor":"#e34b4b","bottom":"jeans","bottomColor":"#3b5a8c" }
```

Nine strings. That is the whole avatar. Easy to sync, easy to extend.

### Open item

The Godot character-creator addon `Configura` does much of this, but its repo has no
LICENSE file, so we cannot adopt it. **We no longer wait on it.** The Quaternius
base characters (CC0) already give us 6 bodies, 20 hairstyles and a humanoid rig,
and outfit swapping is `BoneAttachment3D` plus a colour parameter. That is less work
than wiring in an addon, and it has no licence question.

---

## 5. Animation

Animation is most of the appeal for children. The plan that gives the most life for
the least work:

### Rig once, reuse everywhere

- **One humanoid skeleton** (~22 bones) for every character: child, parent, NPC.
  One rig means every animation works for every body, for free.
- Blender plus the `Rigger` add-on to auto-rig and to retarget Mixamo clips.
- **One animal rig** for four-legged animals (cow, sheep, dog) and **one bird rig**
  (chicken). Tail and head driven procedurally so two animals never look identical.

### The clip list (about 50 for launch)

- Locomotion: idle, walk, run, jump, land, turn, sit, sleep, swim (later).
- Chores: mow, sweep, water, pick, feed, collect, milk, cook, stir, carry, wash
  window, put in bin, hammer, paint.
- Social: wave, cheer, clap, shrug, dance, high-five, hug.
- Reactions: happy, surprised, tired, proud.
- Animals: eat, walk, peck, lay egg, chew, sleep, wag.

### The key trick: upper body overlay

Play locomotion on the whole body, and the chore animation on the **spine and arms
only**, blended on top. Then a child can sweep *while walking*, which is the single
biggest quality jump for a chore game. Godot's `AnimationTree` does this with a
bone-mask filter on the chore clip.

### Life on top of clips (cheap, high impact)

- **Head look-at**: eyes and head follow the thing being used or the nearest sibling.
- **Blink timer** and **breathing** on idle. Five lines of code, huge effect.
- **Foot IK** (`GodotIK`, MIT): feet plant on uneven ground and on stairs.
- **Prop in hand** via bone attachment: broom, bucket, watering can, plate, egg basket.
- **Squash and stretch** on jump and land, plus a small lean when turning.
- **Juice**: sparkle particles, water droplets, "+5" pop-up, a coin bounce, a happy
  sound. Children read state from feedback, not from text.

### Sound and voice

Sound is half of "this feels alive", and it is cheap. Budget it, do not leave it to the
end.

- **About 40 short sounds (SFX):** footsteps on grass and on tile, jump, land, tap,
  buy, padlock, the mower, the broom, water, a chicken, a cow, a dog bark, the cake,
  candles going out, the sparkle on a new item.
- **Three loops:** the yard by day, the yard at night, and one short tune for the
  birthday.
- **About 20 voice lines**, one child voice, both girl and boy recorded: "Well done!"
  "Your turn!" "All done!" "Happy birthday!" Words are short and read aloud, because
  the youngest player cannot read.
- **One sound at a time, quiet by default**, and a mute button on the start screen.
  A parent on a train is the real test.
- Licence: use **CC0** packs (Kenney, Freesound CC0) for SFX in the slice. Record the
  voice lines once the slice passes, so we do not pay twice.
- In code: an `AudioStreamPlayer` pool of 8, one `AudioServer` bus per group
  (SFX, voice, music), and volume saved in the settings file.

### Performance

- Skinned meshes: 4 animated characters max on screen.
- Distant animals tick their logic at 5 Hz and their animation at half rate.
- Bake animal walk cycles; never use physics on animals.
- Test the "child, parent, 3 chickens, a cow, and a dog" scene on the cheapest target
  phone before we make more art.

---

## 6. Build order

**Phase 0 — decide (done 23 December 2026).** Godot 4.8, grid-and-props, the three-chore
order, the free CC0 art start, the code-link login, the two chore cadences, PocketBase,
parent-bought coins, no age band, landscape only, the day clock, the 4-pet cap and
read-only sibling visits are all settled. Nothing is left open.

Before the first line of code, three things to buy or download:

- one **used budget phone** (a 2019–2021 Android phone, about £60–£100) for the
  frame-rate test. Emulators lie about frame rate.
- a **Play developer account**, £25 once. Review of a children's app takes longer than
  a normal app, so the account should exist early.
- the free packs in [docs/gap-plan.md](docs/gap-plan.md) — Quaternius characters,
  animations and animals, plus a CC0 sound pack.

**Phase 1 — vertical slice (4–6 weeks).** One flat yard. Build tool with 20 props.
One avatar with 6 hair styles and 6 outfits. Walk, run, and mow the lawn with upper
body overlay. **The first-day script** (see [progression.md](docs/progression.md) §1a):
the child lands in the yard and one chore is already lit, so the first minute has
something in it. Local save with room for the wallet log. Sound on. Runs at 30 fps on
a real budget phone.
*Nothing else. No accounts, no coins, no parent app.*

**Phase 2 — the loop (4 weeks).** Chore object states, the **two chore cadences**
(per birthday and daily, with the 10-a-day cap), the **day clock** (see
[gaps-found.md](docs/gaps-found.md) gap 1), points, birthdays,
the cake, the shop with padlocks, one room, the garden, one pet, unlockable zone. Chore 2 (windows) and chore 3 (mopping the tiles), then the rest of
the chore library. The in-game chore list, with the parent approval done locally
(parent gate, no server).

**Phase 3 — server and sync (4–5 weeks).** PocketBase on a small VPS: parent
sign-in (email, then Google), child rows, device tokens, the consent flow, sync of
worlds and of the wallet log, backups, export and delete. The sync rules already
have a shape (gaps-found gap 3); this phase makes them real.

**Phase 4 — store compliance.** Families policy self-certification, data safety
form, target API 36, signed AAB, and **Play Billing for coin packs** (gaps-found
gap 15). Budget real review time; kids' apps get looked at closely.

**Phase 5 — content and soft launch.** 4 zones, 100 props, 50 clips, 3 mini stories.
Soft launch in one small market.

### Money budget

A plan without a number cannot be approved. This is the whole spend to launch.

| Item | Cost | When |
| --- | --- | --- |
| Used budget phone | £60–£100 | Phase 0 |
| Play developer account | £25 once | Phase 0 |
| Godot, PocketBase, CC0 art and sound, Epic KWS consent | **£0** | — |
| VPS for PocketBase | £5–£10 a month | Phase 3 onward |
| Artist time, one month for Phase 2 props and outfits | £2,500–£4,000 | Phase 2 |
| Voice actor, half a day, about 20 lines | £150–£300 | Phase 3 |
| Play review buffer and a test device or two | £150 | Phase 4 |

**Total to launch: about £4,000–£5,000 plus the monthly VPS.** Nothing in that table is
recurring except the VPS, and the artist month is the only large item.

### Test plan

- **Children:** 3 of them, aged about 4, 7 and 10, once per phase. One page of tasks
each: link a device, make a character, mow the lawn, buy one thing.
- **Parents:** 3 of them, once per phase: set 3 chores, approve one, refuse one, find
  the spend total.
- **Devices:** 3 phones and 2 tablets, one of them a cheap 2019 phone.
- **Frame rate:** measured on the real budget phone every phase. Pass is 30 fps
average with no drop below 24.
- **What we watch for:** a child who cannot find the next tap, a parent who does not
  finish setting chores, and tears. Tears are a bug report.

---

## 7. Risks, said plainly

1. **Consent is the long pole, not the code.** It is cheap now (Epic KWS is free)
   but it is still work: account flow, parent portal, data retention rules, and a
   Play review that reads your privacy policy. Start it in Phase 3, not at
   submission.
2. **Art is the cost.** A world builder is only as good as its prop library. No
   open-source kid art pack exists. Every prop is a real cost.
3. **"Did they really do the chore?"** We cannot verify it and should not pretend to.
   Parent approval is the honest design.
4. **Performance on cheap phones.** Decide low-poly early; a stylised look is also
   the cheap look.
5. **Coins and real money.** Coins now come from an adult's real-money purchase, so
   Play Billing, a parent gate, a spend total and refund rules are all in scope.
   No loot boxes, no odds, no timer pressure. Keep points and coins clearly
   separate or the child will not understand the difference. Four rules, fixed now:
   coins are **granted on the server** from a verified purchase token and never by the
   client; a purchase that fails to grant sits in **waiting** and is retried; a
   **refund** removes coins only if the child still has them, and never takes a pet or
   a room; all prices live in **Play Console**, not in the app.
5a. **We must run a server.** PocketBase is self-hosted: uptime, backups, patches and
   a data processing agreement are ours. That is the cost of owning the data. The
   minimum: nightly backup copied off the box, **one restore tried before launch**, a
   patched binary, the host named in the privacy policy, a status page and a support
   email.
6. **No portrait.** A parent will install the app and hold the phone upright. The app
   must say "turn the phone" with an arrow, never show a broken layout.
7. **Licence traps.** Aava (the closest project) is AGPL. Read it, do not copy it.

---

## 8. Answers from you (23 December 2026)

| Question | Your answer | Effect on the plan |
| --- | --- | --- |
| First chores | **Mow, then clean dirty windows, then mop the tiles** | Slice ends with mowing. Phase 2 opens with windows and tiles. The tiles need a house interior in Phase 2, one phase earlier than planned. |
| Art start | **Free packs** | The Quaternius CC0 family is the spine. No artist until the slice passes. |
| Login | Parent account (Play Store / Google / email), parent makes a child, one-time code or QR links the child device, cog gives adult mode with a password, "log out as parent" returns | §2 is rewritten. This **replaces** the old profile-picker and in-app-only parent gate for the child device. |
| Coin spend | **The child asks, the adult says yes.** A clock on the item, the child keeps playing, 5 waiting requests, 4-second hold to take one back | §2 and §9 rewritten. Points stay instant. |
| The rest | **"Decide the others yourself"** | The nine calls in §1 are now decisions, and every gap in [gaps-found.md](docs/gaps-found.md) is closed. |

Chore verification stays as in §2: parent taps approve. No photo.

## 9. Login decisions, settled 23 December 2026

| Question | Answer |
| --- | --- |
| Adult credential | **Parent PIN**, 4–6 digits, set at sign-up. Lock after 5 minutes with no touch. |
| Code lifetime | **10 minutes, one use.** Parent can make a new one any time. |
| Several children | **Both**: a code per child, or a family code that shows avatar tiles. Optional child PIN on the shared device. |
| Coins in the shop | The child **asks first**. Coins arrive only when an adult buys them with real money and gives them to a child, so a coin spend is a request the adult approves. The adult can buy more coins in the same flow. |
| New device for a child | **Parent signs in on the new device, picks the child, taps "Hand it to <name>"**. A fresh 10-minute code also works. Limit: 3 devices per child, 5 per family. |

Settled later, 23 December 2026: the data store is **PocketBase** (§2), the chore
cadence is **per birthday plus daily** (§2), and coins come **only from an adult's
real-money purchase** (§2). Everything in this section is now a decision.

Child shopping alone still has two rules: a points buy is instant (points are the
child's money), and a **coin** buy is a request the adult answers. A coin pack is
never on the screen the child uses: it is behind the parent PIN and Play Billing.

## 10. Fun, and good behaviour — decided 26 December 2026

The game has **two jobs, and neither is optional**:

1. **Be fun.** A child opens it with no task waiting and still has something to do
   and something to laugh at.
2. **Help a parent raise good habits.** The parent uses the game to notice and reward
   the behaviour they want.

A fixed library of game chores cannot do job 2 on its own, so the parent gets their
own tasks and their own numbers.

| Rule | Decision |
| --- | --- |
| Custom tasks | The parent can add **their own task**: any short name, **any number of points** (1–500), a cadence, and **one picture picked from all the game's pictures**. Example: "sleep in your own room", 50 points. |
| The child's side | The task appears in the child's Tasks list as a picture tile with a big tick. The child does the real task, then taps the tick in the game. |
| Who gives the points | **A tick box on every task**, game chore or parent task: **give the points at once**, or **wait for my yes**. A family default sets the switch for new tasks, so a parent who wants to check everything says so once. |
| The waiting state | A task that waits shows a **sand timer** on its tile and no points in the wallet. The parent's yes turns it green and pays once. A wrong tap can be taken back with a 4-second hold. |
| Where the parent works | Adult mode on the device (cog → PIN) and the **adult portal** on the web. Both see one list: **Waiting for me**, then the whole task list, then a totals line. |
| Custom task points and the shop | The shop has **flat prices**, so a generous parent only speeds the child up. Parent tasks are **exempt** from the 10-a-day daily cap; that cap exists to stop a daily-chore money loop, not to cut a parent's decision. |
| Pictures | The parent picks from the game's own set. **No picture uploads** in v1: an uploaded photo is child data and a moderation problem. |
| Ownership | **Feeyaz** builds authentication and the adult portal. **Joel** builds the game client's side: the task tiles, the tick, the sand timer, the local form, the approval list. |

The full plan, the data contract between client and server, the edge cases and the
build order are in [docs/parent-tasks.md](docs/parent-tasks.md). It changes nothing
about §2: no child login, no photo proof, no chat, and the parent's yes is the trust.
