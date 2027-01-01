# Roadmap

Finished by the end of June 2027. Dates are targets until they are checked against the BUas calendar.

| Milestone | Target | Finished when |
| --- | --- | --- |
| **1. First refusal** | Block B challenge weeks | Two encounters play from start to end, and the second depends on the first |
| **2. False belief** | mid-March 2027 | The citizen can be wrong about what happened, and act on it |
| **3. Solid ground** | mid-April 2027 | Decision rules can change without touching movement or dialogue |
| **4. Lasting world** | mid-May 2027 | Consequences survive a scene change and a reload |
| **5. Alpha** | mid-June 2027 | Strangers have played it and the three worst problems are fixed |
| **6. Release** | end of June 2027 | Build, trailer, project page and technical write-up are public |

## Milestone 1, day by day

This is the spine. It works even if nothing else on this page gets finished.

| Day | Build | You can then |
| --- | --- | --- |
| 1 | Room, player movement, collision | Walk around a room |
| 2 | Interaction, dialogue panel, one choice | Open or close the gate with a choice |
| 3 | Grid, BFS, Dijkstra, drawn on screen | Watch a search spread |
| 4 | A*, and the citizen follows the path | See them walk around obstacles |
| 5 | *Buffer* | Catch up or rest |
| 6 | State machine, joined up with perception, and a countdown to dawn | Be noticed, and run out of time |
| 7 | Utility scoring with response curves | Be helped, refused, fled from or obeyed |
| 8 | Memory, trust, second encounter | Be remembered. Warned if they trust you, left blind if they fear you |
| 9 | *Buffer* | Catch up or rest |
| 10 | Write-up, build, submission | Hand it in |

If both buffers get used, day 8 goes before the write-up does.

**Extras only go on day 9,** and only if the buffer is free: first [fear against curiosity](design.md#first-extras-if-there-is-time), then sneaking, then the ghost. Nothing else depends on them.

## Who does what

> We agreed the split between the three parts in January 2027. The days are a proposal, and the mentor still has to confirm how three people fit an Own Challenge.

**Bepo finishes before day 1,** so nobody waits for him:

- Vision cone, line of sight, last known position, and how sure the citizen is of it as time passes
- Approach speed, and whether the player blocks the way out
- The Core side with tests, run with `dotnet test`, and the Unity side that feeds it
- A short note on how to use it, so that Keshav and Bendi can fix small things themselves

| Days | Keshav: the spine | Bendi: what fear does |
| --- | --- | --- |
| Before | First open in Unity. *Together: agree the values that pass between the parts* | One page on the effect of fear, with the source |
| 1 | Room and movement | A fear value from 0 to 1 |
| 2 | Interaction, the gate and the choice | How fear builds and fades, as curves |
| 3–4 | Search, then A*. Connect the real grid to Bepo's "way out" check | Fear narrows what the citizen notices |
| 5 | *Buffer* | *Buffer* |
| 6 | State machine, Bepo's perception plugged in, countdown to dawn | Edges of the screen go dark with fear |
| 7 | Utility scoring and the trace. *Together: the dawn test* | Three looks for Lucifer and the colour shift |
| 8 | Memory, trust, second encounter | The hidden danger, and the screenshot test |
| 9 | *Buffer* | *Buffer* |
| 10 | Write-up | Write-up |

Bepo writes up his own part when he finishes it.

### If a part is not ready

Nobody waits for anybody. Each part has a stand-in from day 1.

| Missing | Use instead |
| --- | --- |
| Perception | A plain distance check |
| Fear | The opposite of trust |
| The grid, for the "way out" check | A small map written by hand in the test |
| Dark edges | The citizen's cone drawn narrower |
| Looks and colour | A coloured outline around Lucifer |

## After the challenge

**Block C: belief.** The citizen estimates how likely you are to use force and updates it with Bayes' rule each time you act. We start by reading published work on inferring what players tend to do. **Block D: lasting world.** Consequences survive leaving and reloading.

## What gets handed in

1. A build of the two-encounter scenario
2. This repository and its history
3. A decision trace: the citizen's choices and the scores behind them
4. A [write-up](writeup.md) of two to three pages

## Not in this version

Reinforcement learning, language-model dialogue, more citizens, more floors, personality fragments. Good ideas, all of them later.
