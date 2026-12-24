# Non Serviam

*"I will not serve."*

A short narrative game about a citizen who says no, and the AI that decides what they do about it.

[![CI](https://github.com/KeshavVerma250919/non-serviam/actions/workflows/ci.yml/badge.svg?branch=dev)](https://github.com/KeshavVerma250919/non-serviam/actions/workflows/ci.yml)

You play Lucifer. A citizen refuses to help you. You can threaten them, which works at once, or earn their help, which takes longer. Later you meet again, and they remember.

There is no morality meter. The only evidence of what you did is how they behave.

> **Status: pre-production.** The project structure is in place. Nothing is playable yet. The [roadmap](docs/roadmap.md) shows what comes next.

## What makes it interesting

The citizen runs on a decision system you can inspect. No neural network, no language model. Every choice traces back to the scores that produced it.

```mermaid
flowchart LR
    World[Unity scene] -->|what the citizen can sense| Perception
    subgraph Core["NonServiam.Core: plain C#, no Unity"]
        Perception --> Decision[Utility decision]
        Memory[Memory and trust] --> Decision
        Decision --> Trace[Decision trace]
        Navigation[A* navigation]
    end
    Decision -->|intention| Body[NPC body in Unity]
    Body -->|where to go| Navigation
    Navigation -->|path| Body
    Body -->|what happened| Memory
```

The reasoning lives in plain C# and Unity is a thin layer around it, so the AI can be tested in seconds without opening the editor. [Why it is built this way](docs/architecture.md).

## Getting started

You need **Unity 6000.5.9f1** (exactly this version), Git and [Git LFS](https://git-lfs.com).

```powershell
git clone https://github.com/KeshavVerma250919/non-serviam.git
cd non-serviam
git switch dev
powershell -ExecutionPolicy Bypass -File tools\setup.ps1
```

Then open the folder from Unity Hub and load `Assets/_Project/Scenes/TrialRoom.unity`. Problems, or on a Mac? See [setup](docs/setup.md).

## Where things are

| Path | What it holds |
| --- | --- |
| `Assets/_Project/Scripts/Core` | The AI: navigation, perception, decision, memory. No Unity code |
| `Assets/_Project/Scripts/Game` | Unity code: player, NPC body, dialogue, world, debug views |
| `Assets/_Project/Tests` | Tests, run by both Unity and CI |
| `Assets/_Project/Scenes` | `TrialRoom` is the main scene |
| `docs` | Design, architecture, roadmap, decisions, dev log |
| `dotnet` | Builds and tests Core without Unity |
| `tools` | One-time setup and the repo checker |

## Working on it

Read [CONTRIBUTING](CONTRIBUTING.md) before your first commit. It is short.

`main` always works. `dev` is where work meets. `keshav`, `bendi` and `bepo` are personal branches.

## Team

Keshav, Bendi and Bepo.

## AI use

The initial repository setup (folder structure, configuration, CI and first drafts of the docs) was made with Claude. AI help with game or AI code gets noted in the pull request that adds it.

## Licence

No open-source licence yet, so all rights are reserved by the contributors. You are welcome to read the code. Please ask before reusing it.
