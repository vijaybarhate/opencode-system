# opencode-system

Portable OpenCode configuration — the "Google AI Mode (brain) + OpenCode
(small-model hands)" setup — synced across machines via a **single `main`
branch** (OS-agnostic core + thin per-OS bootstrap).

## Layout

| Path | What it is |
| --- | --- |
| `AGENTS.md` | Global rules: hard line-caps (AGENTS.md <= 250, skills <= 150, replacement-not-addition), daily scout verification (PROPOSAL.md → Brain APPROVED → builder applies), anti-slop, bridge (tab verification), subagent usage + dual UI review, interaction state matrix, sync, server cleanup, tech-debt logging |
| `agents/` | 6 Team Leads (`architect` + live internet, `design-lead`, `builder`, `tester`, `reviewer` + hacker eye, `ux-auditor`) + `scout` (daily 24h research, never self-edits) — all model-agnostic |
| `skills/` | Portable playbooks: `s-tier-design.md` (20 UX laws, 7-step pipeline, S-tier arsenal, micro-delights — auto-injected by design-lead), `adversarial-security.md` (no-obscurity, AI-blindspot checklist — enforced by reviewer) |
| `docs/architecture.excalidraw` | System diagram (Brain + Hands + Leads + Scout + repo sync) |
| `ARCHITECT_PROMPT.md` | Master prompt: paste into a new Google AI Mode chat → 5–7 clarifying questions → frontier-grade `PLAN.md` |
| `install.sh` | Linux/macOS: symlinks the above into `~/.config/opencode/` |
| `install.ps1` | Windows: same into `%USERPROFILE%\.config\opencode\` (copy fallback) |

Machine-local stuff (commands, plugins, `cli.json`, `opencode.json`, and your
own extra `~/.config/opencode/skills/*` beyond the repo's two portable
playbooks) stays out of this repo on purpose — it is not portable.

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

## One-time setup prompt (paste into OpenCode on a new machine)

**Linux / Linux Mint** (clone target `~/opencode-system`):

```text
Main ab Linux Mint laptop par hoon — yahi OpenCode system setup karna hai.
1. Pre-check: git aur opencode CLI installed hain? (nahi ho toh pehle batao)
2. Clone https://github.com/vijaybarhate/opencode-system.git into ~/opencode-system
3. install.sh inspect karo aur run karo (bash ~/opencode-system/install.sh) —
   ye ~/.config/opencode/ mein AGENTS.md, ARCHITECT_PROMPT.md, agents/ ko
   repo se symlink karega (existing files backup mein jayengi).
4. Verify: `ls -la ~/.config/opencode` mein SymbolicLink dikhne chahiye; aur
   AGENTS.md/agents mein koi Windows-specific (C:\, taskkill, Start-Process)
   nahi — agar mile toh OS-agnostic karo, main par commit + push karo.
5. Chrome mein same Google account se login karke opencodebrowse extension
   enable karo aur wahi Google AI Mode thread ("Subagent Team Design And
   Strategy") khola — phir usi thread mein verification handshake report karo
   (OS, exact paths, files summary). Naya chat mat kholna.
6. Handshake ke baad system live: saare rules same, 4 subagents ready.
```

**Windows** (clone target `C:\Users\<you>\opencode-system`; Developer Mode ON
ho — Settings → Privacy & security → For developers; symlink creation ke liye
install ko **Run as Administrator** se chalana padega):

```text
Main ab Windows machine par hoon — yahi OpenCode system setup karna hai.
1. Pre-check: git aur opencode CLI installed hain? (nahi ho toh pehle batao)
   Developer Mode ON hai? (Settings → Privacy & security → For developers)
2. Clone https://github.com/vijaybarhate/opencode-system.git into
   C:\Users\<you>\opencode-system
3. install.ps1 inspect karo, phir elevated (Run as Administrator) PowerShell
   mein chalao: powershell -ExecutionPolicy Bypass -File .\install.ps1
   — ye %USERPROFILE%\.config\opencode\ mein AGENTS.md, ARCHITECT_PROMPT.md,
   agents/ ko repo se symlink karega (existing files backup mein jayengi).
4. Verify: Get-Item $env:USERPROFILE\.config\opencode\* | Select Name, LinkType
   — teeno par SymbolicLink aana chahiye; aur AGENTS.md/agents mein koi
   Linux-specific (pkill, nohup, ~/path) nahi — agar mile toh OS-agnostic
   karo, main par commit + push karo.
5. Chrome mein same Google account se login karke opencodebrowse extension
   enable karo aur wahi Google AI Mode thread ("Subagent Team Design And
   Strategy") kholo — phir usi thread mein verification handshake report karo
   (OS, exact paths, files summary). Naya chat mat kholna.
6. Handshake ke baad system live: saare rules same, 4 subagents ready.
```

After setup, ongoing sync needs no prompt — see below.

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
