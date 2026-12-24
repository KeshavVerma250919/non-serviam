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

## The parts of Core

| Folder | Holds | Built on |
| --- | --- | --- |
| `Navigation` | The grid, BFS, Dijkstra and A* | Days 3 and 4 |
| `Perception` | What the citizen knows about right now | Day 6 |
| `Decision` | State machine, then utility scoring, and the trace | Days 6 and 7 |
| `Memory` | The event log and trust | Day 8 |

These folders are empty until those days. Types get designed when the work reaches them, not before.

## Words we keep separate

| Word | Meaning |
| --- | --- |
| Personality | A stable tendency. Does not change during play |
| Emotion | An immediate state. Fades |
| Memory | A record of something that happened |
| Belief | An interpretation of what happened. Can be wrong |
| Trust | Where the relationship with the player stands now |

Mixing these up is the easiest way to end up with a citizen nobody can explain. Belief arrives in Block C.
