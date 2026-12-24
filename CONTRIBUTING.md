# Working together

## Branches

| Branch | Purpose | Who pushes |
| --- | --- | --- |
| `main` | Always opens and runs. Updated at milestones | Nobody directly. Pull request from `dev`, one approval |
| `dev` | The current state of the project | Nobody directly. Pull request, CI must pass |
| `keshav`, `bendi`, `bepo` | Your own work | Only that person |

### Every time you sit down

```bash
git switch keshav          # your own branch
git pull
git fetch origin
git merge origin/dev       # do this daily: it is what keeps conflicts small
```

### When something works

```bash
git push
gh pr create --base dev    # or use the button on GitHub
```

Open a pull request every day or two. A personal branch that drifts for two weeks is the most likely way for this project to hurt.

Pull requests are merged with a **merge commit**. Squash is switched off because it makes long-lived branches conflict with themselves. If you want to try something risky, branch from your own: `keshav/astar-diagonals`.

## Commits

Say what the commit does, in the present tense, with a type in front:

```text
feat: citizen flees when safety outweighs duty
fix: door stays open after reloading the scene
test: cover paths that have no solution
docs: log what day 3 taught us
chore: update the input package
```

Small and often. The commit history is part of what gets handed in.

## Unity rules

1. **One person per scene at a time.** Say so in the group chat before editing `TrialRoom`. Scenes merge badly even with SmartMerge.
2. **Build things as prefabs.** Two people can edit two prefabs. Two people cannot comfortably edit one scene.
3. **Commit the `.meta` file with its asset.** Always both, or references break for everyone else.
4. **Move and rename inside Unity**, never in Explorer.
5. **Nobody upgrades Unity alone.** Everyone moves together, in its own pull request.

Before a pull request, `bash tools/check-repo.sh` catches missing meta files, duplicate GUIDs and large files that skipped LFS.

## Code

- AI logic goes in `Core`. If it needs `using UnityEngine`, it belongs in `Game`.
- New logic in `Core` comes with a test.
- Private fields are `_camelCase`, everything public is `PascalCase`, one class per file.
- Expose tuning values with `[SerializeField] private`, not `public`.
- Comments explain why. The code already says what.

## Work

Work lives in [issues](https://github.com/KeshavVerma250919/non-serviam/issues). Assign yourself before you start, so two people never build the same thing. A task is finished when its "done when" list is true on `dev`.
