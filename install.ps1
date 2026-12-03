# Bootstrap the OpenCode system config on Windows.
# Symlinks the portable files from this repo into ~\.config\opencode so edits
# flow both ways. Falls back to copying when symlink creation is not permitted
# (Developer Mode off / no admin) — copy mode needs a re-run after changes.
#
# NOTE: skills/ links per-FILE (never the whole folder) so machine-local
# skills already in %USERPROFILE%\.config\opencode\skills are preserved.
# docs/ is repo-only and is never linked.
$ErrorActionPreference = "Stop"

$RepoDir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConfigDir = Join-Path $env:USERPROFILE ".config\opencode"
$BackupDir = Join-Path $ConfigDir ("backup-" + (Get-Date -Format "yyyyMMdd-HHmmss"))

New-Item -ItemType Directory -Force -Path $ConfigDir | Out-Null

function Link-One($name) {
    $src = Join-Path $RepoDir $name
    $dst = Join-Path $ConfigDir $name

    $isLink = (Test-Path $dst) -and ((Get-Item $dst).LinkType -eq "SymbolicLink")
    if ($isLink) { Write-Host "skip (already linked): $name"; return }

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

function Link-File($rel) {
    $src = Join-Path $RepoDir $rel
    $dst = Join-Path $ConfigDir $rel

    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
    $isLink = (Test-Path $dst) -and ((Get-Item $dst).LinkType -eq "SymbolicLink")
    if ($isLink) { Write-Host "skip (already linked): $rel"; return }

    if (Test-Path $dst) {
        $b = Join-Path $BackupDir $rel
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $b) | Out-Null
        Move-Item $dst $b
        Write-Host "backed up existing: $rel -> $b"
    }

    try {
        New-Item -ItemType SymbolicLink -Path $dst -Target $src | Out-Null
        Write-Host "linked: $rel"
    } catch {
        Copy-Item $src $dst
        Write-Host "COPIED (symlink unavailable, enable Developer Mode for symlinks): $rel"
    }
}

Link-One "AGENTS.md"
Link-One "ARCHITECT_PROMPT.md"
Link-One "agents"
Link-File "skills/s-tier-design.md"
Link-File "skills/adversarial-security.md"

Write-Host ""
Write-Host "Done. Verify with: Get-Item $ConfigDir\* | Select Name, LinkType"
Write-Host "Rules sync: edit here, then git add -A; git commit; git push;"
Write-Host "other machines: git pull."
