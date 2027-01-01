# Architecture

One rule shapes everything: **the citizen's mind does not know Unity exists.**

| Layer | Assembly | Job | May use |
| --- | --- | --- | --- |
| Mind | `NonServiam.Core` | Decide, remember, find paths | Plain C# only |
| Body | `NonServiam.Game` | Sense, move, speak, draw | Core and Unity |

`Game` depends on `Core`, never the other way round. The compiler enforces it: `Core` is built with engine references switched off. The reasons are in [decision 0001](decisions/0001-core-without-unity.md).

## One decision, start to finish

1. **Sense.** `Game` turns the scene into plain data: what is visible, how far, what just happened.
2. **Decide.** `Core` scores each possible action against the citizen's motives and memory, and picks one.
3. **Record.** The scores are written to the decision trace.
4. **Act.** `Game` carries out the intention: walk there, say this, open that.
5. **Remember.** What happened becomes a memory, which changes the next decision.
6. **Show.** `Game` draws the world from the citizen's trust and fear. See [decision 0003](decisions/0003-the-screen-shows-the-citizens-mind.md).

## The parts of Core

| Folder | Holds | Built on |
| --- | --- | --- |
| `Navigation` | The grid, BFS, Dijkstra and A* | Days 3 and 4 |
| `Perception` | What the citizen knows about right now, and how sure they are | Before day 1 |
| `Fear` | How threatening the facts feel, and how much attention is left | Days 1 to 4 |
| `Decision` | State machine, then utility scoring, and the trace | Days 6 and 7 |
| `Memory` | The event log and trust | Day 8 |

These folders are empty until those days. Types get designed when the work reaches them, not before.

## What passes between the three parts

Facts first, then feeling, then action. Each part only reads the one before it.

| From | Value | Meaning |
| --- | --- | --- |
| **Perception** (Bepo) | Can see the player | Yes or no, right now |
| | Distance | In world units |
| | Approach speed | Above zero means coming closer |
| | Way out blocked | 0 is free, 1 is cornered |
| | Last known position | Where they last saw the player |
| | Confidence | 1 when just seen, fading towards 0 |
| **Fear** (Bendi) | Fear | 0 is calm, 1 is terrified |
| | Attention | 1 sees the whole room, 0 sees only the player |
| **Decision and memory** (Keshav) | Trust | Lasts between encounters |
| | Chosen action | Help, refuse, flee or obey |
| | Time until dawn | In seconds |

Three rules keep this simple:

- **Facts carry no opinion.** Perception says how fast the player is coming, never that it is scary.
- **No circles.** Fear narrows attention, and attention changes what perception notices. So the attention from this update is used in the **next** one.
- **Perception does not wait for the grid.** It only asks "can you walk here?" about one cell. Until day 3, a small map in the test answers.

Fear fades and trust stays. When the second encounter starts, the starting fear comes from trust.

## How a decision is scored

The approach follows Dave Mark's Infinite Axis Utility System.

1. Each **consideration** reads one input, such as distance to the player, and scales it to between 0 and 1.
2. A **response curve** turns that input into a score. The curve is where personality lives: a nervous citizen's fear rises early and steeply.
3. An action's considerations are multiplied together, so one score of zero rules the action out.
4. The highest-scoring action wins, and every number goes into the trace.

Curves and weights are data, not code. They are edited in Unity as assets and handed to `Core` as plain values, so tuning never means recompiling.

## What the citizen remembers

Not everything. Memory keeps only the consequences that matter for the next encounter, and trust is worked out from those. The Nemesis system in *Shadow of Mordor* is the inspiration for the idea. The design and code are our own.

## What is true and what the citizen knows

These are stored separately. When the player slips out of sight, the citizen keeps the **last place they saw them**, not where they really are. The gap between the two is where searching, surprise and later false beliefs come from.

## Words we keep separate

| Word | Meaning |
| --- | --- |
| Personality | A stable tendency. Does not change during play |
| Emotion | An immediate state. Fades |
| Memory | A record of something that happened |
| Belief | An interpretation of what happened. Can be wrong |
| Trust | Where the relationship with the player stands now |

Mixing these up is the easiest way to end up with a citizen nobody can explain. Belief arrives in Block C.
