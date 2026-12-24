# Setup

## First time

1. Install **Unity 6000.5.9f1** through Unity Hub. A different version rewrites project files for everyone.
2. Sign in to Unity Hub and check there is an active licence under *Preferences > Licenses*. The free Personal licence is enough.
3. Clone somewhere short and local, such as `D:\non-serviam`. Avoid OneDrive and other synced folders: they fight with Unity's `Library` folder.
4. From the repo root, run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\setup.ps1
   ```

5. In Unity Hub choose *Add project from disk* and pick the folder. The first import takes several minutes.
6. Open `Assets/_Project/Scenes/TrialRoom.unity`.
7. Open *Window > General > Test Runner*, choose *EditMode* and run everything. One passing test means you are set up.

## On a Mac

Steps 1, 2, 5, 6 and 7 are the same. Replace the script with:

```bash
git lfs install --local && git lfs pull
git config merge.unityyamlmerge.name "Unity SmartMerge"
git config merge.unityyamlmerge.driver "'/Applications/Unity/Hub/Editor/6000.5.9f1/Unity.app/Contents/Tools/UnityYAMLMerge' merge -h -p --force --fallback none %O %B %A %A"
```

If that file is not there, right-click `Unity.app`, choose *Show Package Contents* and look for `UnityYAMLMerge`.

## Python

This project does not use Python. Nothing here reads, creates or changes a Python environment.

## When something is wrong

| Symptom | Fix |
| --- | --- |
| Images are tiny text files | `git lfs pull` |
| Pink materials or strange import errors | Close Unity, delete `Library`, open again. It is rebuilt every time |
| "Missing script" on an object | Someone forgot a `.meta` file. Run `bash tools/check-repo.sh` |
| Unity offers to upgrade the project | You have the wrong version. Say no and install the right one |

## Running Core tests without Unity

Optional. With the [.NET 10 SDK](https://dotnet.microsoft.com/download): `dotnet test dotnet/Core.Tests`. CI runs the same command.
