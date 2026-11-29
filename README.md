# system

Portable OpenCode configuration — the "Google AI Mode (brain) + OpenCode
(small-model hands)" setup — synced across machines via a **single `main`
branch** (OS-agnostic core + thin per-OS bootstrap).

## Layout

| Path | What it is |
| --- | --- |
| `AGENTS.md` | Global rules: anti-slop, atomic execution, Google AI Mode bridge (with tab verification), subagent usage + dual UI review, interaction state matrix, tech-debt logging |
| `agents/` | Model-agnostic subagents: `builder`, `tester`, `reviewer`, `ux-auditor` |
| `ARCHITECT_PROMPT.md` | Master prompt: paste into a new Google AI Mode chat → 5–7 clarifying questions → frontier-grade `PLAN.md` |
| `install.sh` | Linux/macOS: symlinks the above into `~/.config/opencode/` |
| `install.ps1` | Windows: same into `%USERPROFILE%\.config\opencode\` (copy fallback) |

Machine-local stuff (skills, commands, plugins, `cli.json`, `opencode.json`)
stays out of this repo on purpose — it is not portable.

## Install

Linux/macOS:

```sh
git clone https://github.com/vijaybarhate/system.git ~/system
cd ~/system && bash install.sh
```

Windows (PowerShell):

```powershell
git clone https://github.com/vijaybarhate/system.git $HOME\system
cd $HOME\system; .\install.ps1
```

Existing files are backed up to `…/opencode/backup-<timestamp>/` first.

## Sync workflow

Symlinks make the repo file *be* the live config, so changes travel with git:

- **Change here** → `git add -A && git commit && git push`
- **Other machine** → `git pull` (that's the whole "automatic" — no branch
  per OS, no merge hell; 99% of this content is OS-agnostic by design)

## Rules

All machines run the same rules. The only OS-specific guidance lives inside
`AGENTS.md` as *detect-at-runtime* notes (process detachment, venv paths) —
never hardcoded commands. After any rule change, commit on `main`; both
machines converge on the next pull.
