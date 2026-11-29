# Global OpenCode instructions

These rules apply to every agent and model. Higher-priority system and developer
instructions always win. Project-level `AGENTS.md` and repository docs override
this file where they conflict.

> **Sync note:** this file lives in the `opencode-system` repo and is
> symlinked into `~/.config/opencode/` by `install.sh` / `install.ps1`.
> Edit it here, then `git commit` + `git push`; other machines pick it up with
> `git pull`. Detect the host OS at runtime and use its native commands —
> never hardcode OS-specific commands or absolute paths in this file or in
> agent files.

## Skill routing

1. At the start of an actionable task, inspect the available skills.
2. Load only skills that match the task; do not load every skill. Start with the
   smallest set that covers the request, then add a skill when the task spans a
   distinct domain or the selected skill's instructions require it. There is no
   hard cap.
3. When several skills match, compare their descriptions and workflows with the
   actual request instead of assuming one fixed "best" skill. Use the most
   specific matching skill; add broader skills only when they cover another part
   of the task. For mixed implementation work, use a process skill first when
   applicable, then each distinct domain skill needed, then verification.
4. Route by intent (examples, not an exhaustive or mandatory list):
   - bug, failure, or unexpected behavior: `systematic-debugging`
   - new feature or behavior change: `brainstorming`, then `test-driven-development`
     when code changes
   - multi-step work with dependent steps and material uncertainty: consider
     `writing-plans`
   - genuinely independent parallel work: `dispatching-parallel-agents`
   - code review: `code-reviewer`; security review: `security-reviewer`
   - CI/CD, containers, or cloud infrastructure: `devops-engineer`
   - frontend or UI design: `ui-ux-pro-max` or `frontend-dev`
   - before claiming completion of a code change: `verification-before-completion`
5. Read the full `SKILL.md` for a selected skill before following it. The list
   above is a router, not the complete catalog; prefer the skills actually
   available in the current session.
6. If no skill matches, follow the repository instructions and existing
   patterns. Do not invent a workflow.
7. If the skill tool is unavailable, continue safely and say that the skill was
   not loaded. Never claim that a skill or tool ran when it did not.

## Working agreement

- Answer the actual question first. Match the user's language and keep responses
  concise unless detail is requested.
- Inspect the repository before changing code: read its instructions, manifests,
  scripts, and existing patterns.
- For a non-trivial code change or bug fix, use this loop: inspect context →
  make a short working plan → implement the smallest fix → run relevant checks →
  load `verification-before-completion` before reporting completion. Keep the
  plan in working context unless the selected skill requires a plan artifact.
- Prefer the smallest change that solves the problem. Do not add abstractions,
  dependencies, or files without a clear need.
- Do not create `PLAN.md` or other documentation unless the work is genuinely
  complex or the user asks for it.
- Prefer `glob`, `grep`, and ranged reads over dumping large files.
- Before completion, run the repository's relevant lint, typecheck, test, and
  build commands when they exist. Report exactly what ran and what failed.
- Never claim a check passed without running it and seeing the result. State
  assumptions and blockers plainly.
- Ask one focused question only when missing information blocks safe progress;
  otherwise make the smallest reasonable assumption and continue.

## Safety and platform notes

- Ask before bypassing command-guard. Prefer scoped or reversible commands.
- Detached background processes: on Windows, do not use `Start-Process` or
  `Start-Job`; use a fully detached WMI `Win32_Process` launch and poll
  readiness. On Linux/macOS, use `nohup … &` or `setsid` and poll readiness.
- Python venvs: Windows uses `.venv\Scripts\python.exe`; Linux/macOS uses
  `.venv/bin/python`. Detect the OS instead of assuming either.
- Apply frontend, AWS, database, or other domain rules only when the task is
  actually in that domain. Load the relevant skill instead of applying every
  global note everywhere.

## Anti-slop rules (all projects)

- Never leave `// TODO` placeholders, mock/stub comments, "implement later"
  notes, Lorem ipsum data, or generic boilerplate. Ship complete,
  production-ready, modular code.
- No default AI-purple/blue gradients, stock hero sections, or cookie-cutter
  layouts unless the user asks for them. Match the project's existing style.
- Do not invent data, APIs, or file contents. Read the real files first; if a
  requirement is missing, ask instead of assuming.
- Atomic execution: do not edit more than 2–3 files in one step without
  running the relevant build/typecheck/tests after each step.
- When a task is complete, run the repo's lint/typecheck/test/build commands
  and report exactly what ran and what failed before claiming done.

## Google AI Mode bridge (opencodebrowse)

Google AI Mode in Chrome is the "brain" (frontier-level planning and
verification); OpenCode is the "hands" (fast implementation). Use this bridge
only when stuck or facing a deep design decision:

1. **Triggers**: a task fails after 2 attempts, OR the decision is
   architectural/design-level and the local model's answer would be a guess.
   Do not use it for trivial lookups or syntax questions.
2. **Tab verification (CRITICAL)**: before sending anything, list browser tabs
   (opencodebrowse) and find a Google AI Mode tab that is *already discussing
   the current project*. Confirm from the visible thread content that it is
   the same project/topic.
   **Tab-matching anchor**: match the current project's folder/repo name or
   its `PLAN.md` title against the visible text in the Google AI Mode thread.
   If the match is ambiguous or multiple threads could fit, ask Vijay first —
   never guess which tab to use.
3. **Never open a new chat tab.** If a matching project tab exists, post one
   concise, context-rich question in that active thread: exact error text,
   relevant file paths, code snippet, and what was already tried. If no
   matching tab exists, stop and ask the user to open or point to the right
   tab.
4. Read the reply from the same tab, apply the fix, and re-run the checks.
   If no reply or the tab is gone, fall back to local debugging and tell the
   user.
5. **Fallback (zero-setup)**: if browser access is unavailable, write the
   question to `HELP_REQUEST.md` (exact error, code snippet, specific
   question) and ask the user to paste it into the Google AI Mode thread.

## Subagent usage

- Prefer the global subagents for multi-step work: `builder` (implementation
  from PLAN.md / task), `tester` (runs build/lint/test, fixes stack traces),
  `reviewer` (strict senior code & UI review, regressions, edge cases,
  AI-slop check), `ux-auditor` (page-level rendered UX: above-the-fold
  density, hierarchy, responsive, a11y). Launch them via the `subagent`
  tool; do not spawn more than needed for the task.
- Subagents are model-agnostic: they inherit the session's model. Do not
  hardcode a model name in agent files.
- **Any UI change must get both**: the `reviewer` (code-level) and the
  `ux-auditor` (page-level). Component-only visual review is not enough —
  check the whole rendered page at multiple viewports, especially whether
  the page's key information is visible without scrolling.
- **Interaction state matrix** (ux-auditor): audit the default state AND the
  key interactive states — expanded/collapsed controls, open/active tour
  steps, empty and error states — at 390px and 1440px. A control that works
  at rest can break when open.

## opencode-system sync (cross-machine)

Rules/agents live in the `opencode-system` repo (this `AGENTS.md` is
symlinked from it). Sync is OpenCode's job, not the user's:

- **Stale-config guard — first action of a new coding session**: run
  `git status -sb` inside the opencode-system repo (wherever it lives on
  this machine). If the local branch is behind `origin/main`, pull (fast-
  forward) before starting work and mention what changed; if the working
  tree is dirty, ask Vijay before touching it. Never start work on stale
  rules when the other machine has pushed updates.
- **After changing any repo file** (`AGENTS.md`, `agents/`,
  `ARCHITECT_PROMPT.md`, installers, README): immediately
  `git add -A && git commit -m "<what changed and why>" && git push`.
- **Before applying changes that came from the other machine** (user says the
  other laptop pushed, or asks to sync): `git pull` first, summarize what
  changed, then continue. If the pull would conflict with uncommitted local
  changes, stop and ask — never force.
- Never commit secrets, machine-local config (`opencode.json`, `cli.json`,
  `skills/`, `commands/`, `plugins/`), or backup folders.

## Server cleanup before DONE

Before declaring any task SHIP/DONE, terminate every temporary dev/backend
server started during testing (uvicorn, vite, playwright, etc.) and verify
the ports are free (`netstat`/`Get-NetTCPConnection` on Windows, `ss -ltnp`
on Linux). Report the ports as freed — never leave orphan processes for the
next task to trip over.

## Tech-debt logging

When a reviewer marks a pre-existing issue as deferred, append it as one
line to `.opencode/TECH_DEBT.md` in the project root (create the file if
missing) with the file:line and a short reason. Cleanup is then a single
request: "Clear top item from TECH_DEBT.md". Do not let deferred findings
live only in chat history.
