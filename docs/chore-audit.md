# Chore audit — can the child see the thing to do?

Joel played 0.16.0 and found that **Sweep path** had no path: the child had to
guess where to sweep, and only the bar moved. This page checks every chore the
same way:

> **0.21.0 (26 December 2026):** the audit gained a fourth question. **Can the child
> start the job by looking at the world?** Every built job now has a floating
> picture over its place, and the child rubs or taps the screen to do the step. See
> §“Audit 0.21.0” at the end. Still open: the pets, the farm and the market have a
> picture on the row but no place in the world.

1. Is the **thing to work on** in the world, and can the child see it?
2. Does the world **answer** when the child works? (a colour, a size, a thing
   that goes away)
3. Does the **hint** say what to do in a few words?

## Yard

| Chore | The child should see | Before 0.17.0 | Now |
| --- | --- | --- | --- |
| Mow the lawn | Tall grass tufts, then short light grass | Yes, tufts and colour change | Same |
| Water the lawn | Dry grass, then dark wet grass | No: wet and dry greens were almost the same | Wet grass is much darker |
| Rake leaves | Brown leaves on the grass, then leaves go | Yes, leaves on each tile | Same |
| Weed beds | Two dark soil beds with weeds on them | No: weeds grew anywhere on the grass | Two beds, one weed per bed cell |
| Sweep path | A paved path strip in front of the lawn, then clean stones | **No path at all** | Path strip built; each swept tile turns light stone |
| Pick up sticks | Sticks on the grass, then gone | Sticks were tiny (0.6 m long, 5 cm thick) | Sticks are 0.9 m long and 12 cm thick |
| Edge the lawn | A dull strip round the lawn, then a neat bright strip | **Nothing to see** | Strip built on every border cell; it turns bright when edged |

## House

| Chore | The child should see | Before 0.17.0 | Now |
| --- | --- | --- | --- |
| Clean windows | Brown windows, then blue glass | Yes: window colour changes, pops | Same |
| Mop the floor | Dark dirty tiles, then clean floor | Yes: tile colour changes | Same |
| Other house chores | Nothing: the button pays out | Not built | Still buttons |

## Garden

| Chore | The child should see | Before 0.17.0 | Now |
| --- | --- | --- | --- |
| Plant flowers / veg / tree | The new plant pops out of the ground | Plant appeared with no effect | Plant grows from small to full |
| Water trees / veg | The plant turns dark green and shakes | Yes | Same |
| Compost plants / veg | A dark ring of compost on the ground | **Nothing to see** | Ring appears under each plant, gone next day |
| Prune bushes | The bush gets smaller and rounder | **Nothing to see** | Bush shrinks to 82% |
| Harvest flowers / veg | The bloom or crop is taken off | **Nothing to see** | Top of the plant shrinks away and hides, back next day |
| Store veg | The basket empties | Only the bar moved | Basket count goes to 0, hint says it is stored |

## Still buttons (no world action)

Sell veg, gutters, fire, repair, trash, dishes, sweep floor, dust, make bed,
every pet chore, every farm chore, and the market chores.

## Audit 0.21.0 — a picture to start, and a reach

| Chore | Picture over the place | Reach of one rub | Result |
| --- | --- | --- | --- |
| Mow the lawn | Mower, over the lawn corner | The 5 tiles around the child | Seen: the mower starts, the bar moves |
| Water the lawn | Can, over the grass | 5 tiles | Built, same code path |
| Rake leaves | Rake | 5 tiles | Seen: raking starts from the picture, tiles clear |
| Weed beds | Leaf, over the bed | Nearest weed within 3 m | Built |
| Sweep path | Broom, over the path | Nearest path cell within 3.2 m | Built |
| Pick up sticks | Sticks | Nearest stick within 3 m | Built |
| Edge the lawn | Edger | Nearest edge cell within 3.2 m | Built |
| Clean windows | Cloth, at the front window | Nearest dirty window within 3.2 m | Built |
| Mop the floor | Mop, inside the house | 5 floor tiles, only when inside | Built |
| Garden jobs | Can, bin, shears, basket over the plant | Nearest plant of that kind within 3.2 m | Built; the pictures sit side by side by hand |

What the audit still says no to:

- A child who starts the wrong job cannot cancel it. The pictures hide, and the only
  way out is to finish or to walk away.
- Some pictures sit close together over one plant.
- The fence picture is white on a cream card, so it reads weakly in the item row.

## Next audit

Play the yard group on the tablet and rub every row above with a finger. Then do the
same after each new group is built. A chore is not done until the child can see what
to do, start it from the world, and see the world answer.

## Next audit

Play the yard group on the tablet and check each row above with a finger. Then
do the same after each new group is built. A chore is not done until the child
can see what to do and see the world answer.
