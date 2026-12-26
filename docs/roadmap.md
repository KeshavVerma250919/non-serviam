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
| 6 | State machine, joined up with perception | Be noticed |
| 7 | Utility scoring with response curves | Be helped, refused, fled from or obeyed |
| 8 | Memory, trust, second encounter | Be remembered, and warned if they trust you |
| 9 | *Buffer* | Catch up or rest |
| 10 | Write-up, build, submission | Hand it in |

If both buffers get used, day 8 goes before the write-up does.

**One experiment on day 6:** [you only exist while they can see you](design.md#the-experiment-you-only-exist-while-they-can-see-you). It uses plain squares and Bepo's last known position. If day 6 runs late, it moves to the day 9 buffer or gets dropped. Nothing else depends on it.

## Who does what

> **Proposed.** Bepo and Bendi still have to confirm their parts, and the mentor has to confirm how three people fit an Own Challenge.

| Days | Keshav: the spine | Bepo: what the citizen knows | Bendi: what fear does |
| --- | --- | --- | --- |
| 1 | Room and movement. *Together: agree what data passes between the three parts* | Unity basics, an empty test scene | Pick **one** effect of fear on attention, with a source |
| 2 | Interaction and the choice | Distance and vision cone | One page: what goes in, what comes out |
| 3–4 | Search, then A* | Line of sight, last known position | A fear value from 0 to 1, and its curve |
| 5 | *Buffer* | *Buffer* | *Buffer* |
| 6 | State machine | Plug perception into the citizen | Fear changes how much they notice |
| 7 | Utility scoring and the trace | *Extra:* hearing | Three looks for Lucifer and the colour shift |
| 8 | Memory, trust, second encounter | Playtest and fix | Screenshot test |
| 9 | *Buffer* | *Buffer* | *Buffer* |
| 10 | Everyone writes up their own part | | |

### If a part is not ready

Nobody waits for anybody. Each part has a stand-in from day 1.

| Missing | Use instead |
| --- | --- |
| Perception | A plain distance check |
| Fear | The opposite of trust |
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
