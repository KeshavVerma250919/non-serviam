# Run once after cloning, from the repo root:
#   powershell -ExecutionPolicy Bypass -File tools\setup.ps1
# Changes only this clone's git config. Installs nothing.
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

$version = (Select-String -Path ProjectSettings\ProjectVersion.txt -Pattern '^m_EditorVersion: (.+)$').Matches[0].Groups[1].Value.Trim()

git lfs version | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Git LFS is missing. Get it from https://git-lfs.com and run this again.' }
git lfs install --local | Out-Null
git lfs pull
Write-Host 'Git LFS: ready'

$roots = @("$env:ProgramFiles\Unity\Hub\Editor")
$custom = "$env:APPDATA\UnityHub\secondaryInstallPath.json"
if (Test-Path $custom) {
    $path = Get-Content $custom -Raw | ConvertFrom-Json
    if ($path) { $roots += $path }
}
$editor = $roots | ForEach-Object { Join-Path $_ "$version\Editor" } | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $editor) {
    Write-Warning "Unity $version not found. Install exactly that version from Unity Hub, then run this again."
    exit 1
}
Write-Host "Unity ${version}: found"

$merge = (Join-Path $editor 'Data\Tools\UnityYAMLMerge.exe') -replace '\\', '/'
git config merge.unityyamlmerge.name 'Unity SmartMerge'
git config merge.unityyamlmerge.driver "'$merge' merge -h -p --force --fallback none %O %B %A %A"
git config merge.unityyamlmerge.recursive binary
Write-Host 'Unity SmartMerge: ready'
