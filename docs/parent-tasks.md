# Parent tasks — custom tasks, points and approvals

Plan written 26 December 2026. **Not built in the game client yet.** This page is
the agreement between the two halves of the product:

- **The game client** (Joel) shows the task to the child, lets the child mark it
  done, and pays the points when the answer comes back.
- **Authentication and the adult portal** (Feeyaz) holds the parent account, the
  family, the task list, the approvals and the points ledger.

Read [PLAN.md](../PLAN.md) §2 for the account rules and
[progression.md](progression.md) §3 for the three chore states. Nothing here
replaces those two pages; it adds to them.

## 1. Why this exists

The game has two goals, and they are equal:

1. **It is fun.** A child plays it with no task waiting.
2. **It helps a parent raise good habits.** The parent uses the game to notice and
   reward the behaviour they want.

A fixed library of game chores cannot do job 2 alone. A parent must be able to add
**their own** task, for their own child, with their own number of points. Examples
that are not game chores at all:

| Parent's task | Points | Why it is not a game chore |
| --- | --- | --- |
| Sleep in your own room | 50 | It happens at night, not in the yard |
| Say sorry to your sister | 20 | It is a moment, not a place |
| Read for 20 minutes | 15 | It is a habit, not a prop |
| Put your shoes away | 5 | It is small and it comes back daily |

## 2. The two kinds of task

| Kind | Made by | Shown as | Where it is done |
| --- | --- | --- | --- |
| **Game chore** | The game (a fixed library) | A picture over a place in the world, plus a Tasks row | In the game, with a tool, by walking and rubbing |
| **Parent task** | The parent | A picture tile in the child's task list, with a tick | In the real world; the child marks it done in the game |

Both pay **points** the same way, through the wallet log, so the child sees one
number. Never two currencies for the same work.

## 3. A custom task — what a parent sets

One screen, five fields. Pictures first, words second, because the child reads the
result.

| Field | Rule | Default |
| --- | --- | --- |
| **Picture** | Pick **one picture from all available pictures** (`game/icons/`, 69 now, more later). The picker is a grid of pictures with a search box for the adult. | A tick picture |
| **Name** | Short words for the parent and the older child. It is **for the adult side**; the child sees the picture first. Keep it under 40 characters. | empty, required |
| **Points** | **Any whole number the parent wants**, 1 to 500. Big numbers are allowed on purpose ("sleep in your own room, 50"). | 10 |
| **Cadence** | **Once** (until approved), **every day**, or **on chosen days of the week** | every day |
| **Who gives the points** | **At once** (the child's tap pays), or **After my yes** (the child's tap waits) | After my yes |

Extras the parent can set:

- **A photo of the task** is *not* planned. A photo is child data and a retention
  problem ([PLAN.md](../PLAN.md) §2, "Never collect").
- **A task for one child.** Each child has their own list.
- **Hide the task for now** (a pause), instead of deleting it. A paused task keeps
  its history.
- **A note for the parent only** — never shown to the child, never read aloud.

## 4. Who gives the points — the approval switch

This switch is the centre of the parent's control, so it is a **tick box on every
task**, not only on custom tasks. It applies to the whole library: every game chore
and every parent task has it.

```
[ x ] Give the points at once when my child marks it done
[   ] Wait for me to say yes
```

Rules:

- **One switch per task.** Set it once, change it any time. A change applies to the
  next finish, never to a task that is already waiting.
- **Defaults, so a parent is not asked 30 times:**
  - Game chores that are **daily** (feed the animals, water the plants): **at once**.
    Four approval taps a day is how a parent stops using the app.
  - Game chores that are **big** (mow the lawn, clean the windows): **wait for my yes**.
  - Parent tasks: **wait for my yes**, because the parent cannot see the world.
- **A family setting** ("Ask me about every task" / "Give daily points at once") sets
  the default for new tasks, so a parent who wants to check everything sets it once.
- **The child always sees which one it is**, without words: a tap that pays shows the
  points moving at once; a tap that waits shows a **small sand timer** on the tile.
  That is the `done` state in [progression.md](progression.md) §3.
- **Money moves once.** Points are added on approval only, never on the child's tap,
  and never twice for the same completion. Each completion has its own id in the
  wallet log, so a re-sync cannot pay twice.

## 5. The child's side

1. The child opens **Tasks**. Picture tiles, grouped, with the parent's tasks in their
   own group (picture: a tick, or the picture the parent picked).
2. A tile the child has not done shows the picture and a **big tick button**.
3. The child taps the tick. Two paths, from the switch in §4:
   - **At once:** "+20" floats up in green, the tile turns green, done.
   - **Wait:** the tile turns amber with a **sand timer**, and the hint says
     "Waiting for a grown-up." The points are **not** in the wallet yet.
4. The tile can be **taken back** before the parent answers: a **4-second long hold**,
   the same gesture as taking back a coin request
   ([progression.md](progression.md) §8). No words.
5. After the parent says yes, the points arrive on the next sync and a green "+20"
   floats up. After a "not this time", the tile goes back to "to do" with no loss and
   no scolding.

## 6. The parent's side

Two ways in, same data:

- **Adult mode on the child's device**: cog → parent PIN.
- **The adult portal** (web, Feeyaz): sign in, pick the family, pick the child.

The parent's screen has four lists:

| List | What it shows | One-tap actions |
| --- | --- | --- |
| **Waiting for me** | Every `done` task, newest first, with the child's name and picture | Yes / Not now |
| **Tasks** | The child's whole list: game chores and parent tasks, with the approval tick box and the points | Edit, pause, delete |
| **New task** | The custom task form in §3 | Save |
| **History** | Every completion with its points and who approved it | Filter by child, by week |

Design rules for the parent side:

- **One notice per child per day**, not one per task: "Sam has 2 tasks waiting."
  Push is Phase 4; until then the portal shows the count when it opens.
- **A running totals line**: points given today, this week. A parent must be able to
  see what the game is paying out.
- **No photo proof, no location, no chat.** The parent's yes is the trust.

## 7. The contract between the client and the server

The game client must be able to run **offline**, so the shape below matters more than
the transport.

```jsonc
// one task, on the child's list
{
  "id": "tsk_8f21",
  "childId": "ch_02",
  "kind": "custom",            // "chore" | "custom"
  "choreId": "",               // set when kind is "chore"
  "name": "Sleep in your own room",
  "icon": "bed",               // a stem from game/icons
  "points": 50,
  "cadence": "daily",          // "once" | "daily" | "weekly"
  "days": [1,2,3,4,5,6,7],     // for "weekly"
  "approve": "parent",         // "parent" | "auto"
  "state": "waiting",          // "waiting" | "done" | "paid" | "paused"
  "lastDoneAt": "2026-12-26T18:20:00Z"
}
```

- **The client owns nothing important.** It caches the list in `user://` and queues
  a completion with its own UUID. The server is the truth when there is a network.
- **A completion is an event, not a field:**

```jsonc
{ "id": "cmp_4d90", "taskId": "tsk_8f21", "childId": "ch_02",
  "at": "2026-12-26T18:20:00Z", "state": "done" }   // then "paid" or "no"
```

- **Points are the wallet log.** A `paid` completion writes one `earn` with
  `id = cmp_4d90`, so a retry is harmless. The existing `wallet.json` is already an
  append-only log for exactly this reason ([save.gd](../game/scripts/save.gd)).
- **A picture name, not a picture.** The task stores `icon: "bed"`, a stem the client
  already ships, so the server never carries art.
- **The library is data too.** A game chore the parent turns off is a task row with
  `state: "paused"`; the client hides it.

What Feeyaz needs to expose to the client (names are a proposal, not a fact):

| Call | Use |
| --- | --- |
| `GET /family/{id}/tasks` | The child's list, with states and the approval switch |
| `POST /tasks` / `PATCH /tasks/{id}` | Create and edit a custom task, change points or the switch |
| `POST /completions` | The child marks a task done (idempotent by `id`) |
| `POST /completions/{id}/answer` | The parent's yes or not now |
| `GET /wallet` | Points earn and spend log for the child |

## 8. Points rules that stay true

- **Points are the child's money.** They are paid for work and spent on clothes,
  hair, furniture, the garden and pets. One wallet, shared by all 3 worlds.
- **The parent's number is the parent's number.** A parent who gives 50 points for a
  hard task must not break the shop. Two guards keep it honest:
  - The shop price list is **flat**, so a generous parent only speeds the child up.
  - The parent's screen shows **points given this week**, so a parent can see a number
    that is too big.
- **No task ever takes points away.** A "not now" removes nothing.
- **A missed task is not a debt.** No streak punishment in the child's view.
- **Daily cap (existing rule).** Daily game chores stop at 10 points a day. Parent
  tasks are **exempt**: a parent who sets 50 points for a night in their own room is
  making a deliberate exception, and the game must not silently cut it to 10.

## 9. The picture picker

- The parent picks from **all available pictures**: the 69 in `game/icons/` now, and
  every new picture after that. One grid, big tiles, scrollable, with a search field
  for the adult ("bed", "star", "plate").
- Pictures are shown as they appear in the game, so the parent and the child see the
  same thing.
- **No uploading a picture in v1.** An uploaded photo is child data and a moderation
  problem. The library is a curated set.
- Later: parent-made task **packs** ("Morning routine") that pick 4 pictures at once.
- The mapping the client uses today is `_chore_icon_stem()` in `hud.gd` and
  `_load_icon()`; a task with an unknown picture falls back to a plain tick.

## 10. Edge cases, decided now

| Case | Rule |
| --- | --- |
| Child taps done twice | One completion per task per day (or per cadence window). The second tap shows the sand timer, nothing is paid. |
| Child taps done by mistake | A 4-second long hold takes it back, before the parent answers. |
| Parent says yes twice | Idempotent by completion id. Points land once. |
| Parent changes points while a task waits | The number **at the moment of the tap** is the number paid. The change applies to the next one. |
| Task deleted while it waits | The completion still pays or is refused, but the task leaves the list. A paid history row stays. |
| No network | Everything queues in `user://`; the parent's answer arrives on the next sync. |
| Two parents, two devices | Both see the same list; the first answer wins and the second sees it answered. |
| A parent task that needs a picture the game does not have | The picker only offers pictures that exist. |
| Child with 3 worlds | One task list and one wallet per child, not per world. |

## 11. What is not built, and the order to build it

In the game client (Joel):

1. A **parent task group** in the Tasks list, with picture tiles and a big tick.
2. The **sand timer** state on a tile, and the 4-second take-back.
3. A **local** custom task form behind the adult PIN, so the whole loop can be tried
   on one tablet with no server. This is the smallest useful slice.
4. The **approval list** in adult mode on the device, when the server exists.

In the adult side (Feeyaz):

1. Parent sign-in and the family model.
2. The child link code, and the child's device token.
3. The task list, the approval switch, completions, the wallet.
4. The web portal screens in §6.

Nothing in this page goes into the game before the local loop in step 3 works, so
that a parent can try the idea with one tablet and no account.

## 12. Open questions

- Does a parent task give **coins** as well as points? (Plan says no: coins come only
  from a real-money purchase.)
- Should a **streak** exist for habits ("read 5 days in a row")? Plan says no
  punishment; a gentle badge is the most it could be.
- Who sets the **default** switch: the family, or each task? Proposal: the family sets
  the default, a task can override it.
- Does the **portal** let a parent edit a game chore's points, or only its switch?
  Proposal: only the switch and cadence, so the game's own balance stays in the game.
