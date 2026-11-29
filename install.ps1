# Bootstrap the OpenCode system config on Windows.
# Symlinks the portable files from this repo into ~\.config\opencode so edits
# flow both ways. Falls back to copying when symlink creation is not permitted
# (Developer Mode off / no admin) — copy mode needs a re-run after changes.
$ErrorActionPreference = "Stop"

$RepoDir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConfigDir = Join-Path $env:USERPROFILE ".config\opencode"
$BackupDir = Join-Path $ConfigDir ("backup-" + (Get-Date -Format "yyyyMMdd-HHmmss"))

New-Item -ItemType Directory -Force -Path $ConfigDir | Out-Null

foreach ($name in @("AGENTS.md", "ARCHITECT_PROMPT.md", "agents")) {
    $src = Join-Path $RepoDir $name
    $dst = Join-Path $ConfigDir $name

    if (Test-Path $dst -PathType Container) {
        $isLink = (Get-Item $dst).LinkType -eq "SymbolicLink"
    } else {
        $isLink = (Test-Path $dst) -and ((Get-Item $dst).LinkType -eq "SymbolicLink")
    }
    if ($isLink) { Write-Host "skip (already linked): $name"; continue }

    if (Test-Path $dst) {
        New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
        Move-Item $dst (Join-Path $BackupDir $name)
        Write-Host "backed up existing: $name -> $BackupDir\$name"
    }

    try {
        New-Item -ItemType SymbolicLink -Path $dst -Target $src | Out-Null
        Write-Host "linked: $name"
    } catch {
        Copy-Item -Recurse $src $dst
        Write-Host "COPIED (symlink unavailable, enable Developer Mode for symlinks): $name"
    }
}

Write-Host ""
Write-Host "Done. Verify with: Get-Item $ConfigDir\* | Select Name, LinkType"
Write-Host "Rules sync: edit here, then git add -A; git commit; git push;"
Write-Host "other machines: git pull."
