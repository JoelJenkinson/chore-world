# House, doors, collision and turning things

Brainstorm and plan, 24 December 2026. Covers three asks: where the house sits
and how the child goes inside, what the child can walk through, and fence
orientation.

> **Status 26 December 2026 (slice 0.21.0):** every step in §6 is built and seen on
> the tablet, including the mop chore. The house can also be edited in build mode
> (floor, walls, furniture) and the mop job now has a floating mop picture inside
> the house, which starts in the child's hand. The mop picture draws over the house
> even from outside, because it has `no_depth_test` on.

## 1. Where the house sits

The house is at the back of the plot (front wall at z = -22, centre z = -25).
The yard is z = -18 to +18. **Keep the house where it is.** Reasons:

- The back of the plot is where a house belongs. The front yard is for playing.
- All starter props and the lawn already fit in front of it. No save changes.
- The child walks from the middle of the yard to the door in about four
  seconds. That is a short walk.

What did not work: the house was one solid box, so there was no way in.
The fix is a **cutaway house** (the dollhouse trick that children's games use):

- Walls are real walls with a gap for the door, not one box.
- The back, left and right walls always show.
- The **roof and the front wall hide while the child is inside**, so the camera
  (in front and above) always sees the child in the room.
- When the child walks out, the roof and front wall come back.
- One room for now (about 11 x 5 m, tile floor). It is the room the mop chore
  will use later. Furniture inside comes later.

## 2. The door

- The door is a real leaf on a hinge. It starts **closed**.
- Tap the door to open it. It swings inward. Tap again (from outside) to shut
  it. The door never shuts while the child is inside.
- While a prop card is chosen, a tap places a prop; the door is only tapped
  when no card is chosen and Remove is off.
- A hint shows near a shut door: "Tap the door to open it."
- Closed door: blocks the doorway. Open door: no block, the child walks in.
- This needs a **tap ray** (a straight line from the camera through the finger
  to the world) so a finger can point at a thing in 3D, not just at the ground.

## 3. What the child can walk through

Rule for a child: **big solid things block; flat or low things do not.**
Every placed prop can be tapped. Tapping a prop says its name.

| Prop | Blocks? | Note |
| --- | --- | --- |
| Tree | yes | trunk only, not the leaves |
| Bush, Rock, Hay, Barrel | yes | |
| Fence | yes | rotates with the fence |
| Bench, Table, Chair, Lamp, Sign | yes | |
| Swing, Shed, Doghouse, Well, Veg plot | yes | |
| Flowers, Ball, Sandbox, Pool | **no** | walk over, or stand in the sand and water |

- The child cannot place a prop in the cell the child is standing in.
- Each blocking prop gets a static body with a box shape about its footprint.

## 4. Turning things (fences)

- A **Turn** button sits next to Remove. It shows only while a prop card is
  chosen.
- Each tap turns the chosen prop a quarter turn (0, 90, 180, 270). The green
  ghost turns too, before the child places it.
- Works for all props. Fence, bench, table, swing and sign are the useful ones.
- The turn is saved with the prop: `{"id":"fence","x":3,"z":-4,"rot":90}`.
- The block box turns with the prop (a fence turned 90 degrees blocks along z).

## 5. Save changes

- `world.json` version 2. A property may carry `rot` in degrees. Old saves
  load with rot 0. No migration code needed.

## 6. Work order

| Step | Job | Status |
| --- | --- | --- |
| 1 | Walls with a door gap, floor, roof, cutaway while inside | [x] |
| 2 | Door leaf on a hinge, tap to open and close | [x] |
| 3 | Tap ray: door opens, a tapped prop says its name | [x] |
| 4 | Block boxes per prop kind; no placing under the child | [x] |
| 5 | Turn button, turn the ghost, save and load `rot` | [x] |
| 6 | Hint near the door and on entering and leaving | [x] |
| 7 | Mop the tiles inside: tap "Mop the floor", walk on the dirty tiles, +10 points | [x] |
| 8 | Rooms and furniture inside (Phase 2) | built: furniture goes in through build mode |

Step 8 is planned in [house-build-mode.md](house-build-mode.md): house plan file,
build mode, rooms, floors, and whether Tiled helps.
