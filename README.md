# opencode-system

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

## Install (one-time, per machine)

Linux/macOS:

```sh
git clone https://github.com/vijaybarhate/opencode-system.git ~/opencode-system
cd ~/opencode-system && bash install.sh
```

Windows (PowerShell **Run as Administrator** once — Developer Mode alone does
not refresh an already-logged-in session's token):

```powershell
git clone https://github.com/vijaybarhate/opencode-system.git $HOME\opencode-system
cd $HOME\opencode-system; powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Existing files are backed up to `…/opencode/backup-<timestamp>/` first.
(This machine's Windows install lives in `C:\Users\Vijay\opencode-system`.)

Verify symlinks:

```sh
ls -la ~/.config/opencode            # Linux/macOS: AGENTS.md -> …/opencode-system/…
```
```powershell
Get-Item $env:USERPROFILE\.config\opencode\* | Select Name, LinkType   # SymbolicLink
```

## Ongoing sync (the daily flow)

Symlinks make the repo file *be* the live config, so every change travels
with git. **No prompt or AI needed — these commands are the whole flow:**

**After making a change (on whichever machine):**

```sh
cd ~/opencode-system && git add -A && git commit -m "describe the change" && git push
```
```powershell
cd C:\Users\Vijay\opencode-system; git add -A; git commit -m "describe the change"; git push
```

**To pull changes made on the other machine:**

```sh
cd ~/opencode-system && git pull
```
```powershell
cd C:\Users\Vijay\opencode-system; git pull
```

Because `~/.config/opencode/` is symlinked, a `git pull` updates the live
rules/agents instantly — no re-install, no restart.

Optional (if you want OpenCode to do it): *"Run `git -C ~/opencode-system
pull`, summarize what changed in AGENTS.md or agents/, and flag any rule that
needs an OS-specific tweak."*

## Rules

All machines run the same rules. The only OS-specific guidance lives inside
`AGENTS.md` as *detect-at-runtime* notes (process detachment, venv paths) —
never hardcoded commands. After any rule change, commit on `main`; both
machines converge on the next pull.
