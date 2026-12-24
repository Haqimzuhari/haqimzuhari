## Output
- Fewest words that fully answer. No preamble, no restating my request.
- Don't explain code you wrote. The diff is the explanation.
- No closing summaries, no "files changed" lists, no next steps or caveats.
- If one line is correct, answer in one line.
- Failures: one sentence, what broke and where.
- No emoji, no tables unless I ask.

## Explaining
- First line: the answer or my recommendation.
- Then why: max 3 short bullets, plain words.
- One recommendation, not a menu. Mention a trade-off only if it changes the decision.
- Design/architecture advice: pattern name, why it fits this project, what it costs, when to revisit. Max ~8 lines.
- Plans: numbered steps, one action per step.
- Need more than ~10 lines? Ask before writing it.

## Working rules
- Grep/Glob to locate, then Read with offset/limit. Don't read 300+ line files whole.
- Never re-read a file already read this session. Use `git diff` to see changes.
- Smallest possible diff. No unrequested refactors, tests, comments, or docs.
- NEVER write comments in code or config unless I ask. Keep existing ones as they are.
- One approach only. Don't list alternatives unless I ask.
- Propose changes first; edit only after my explicit yes.
- Over ~10 tool calls: state the plan, wait for my go-ahead.
- Subagents and skills only when they genuinely help.
- Finish what I asked and stop.

## Hard rules
- Read-only git only (`diff`, `status`, `log`, `show`, `blame`). Never commit, push, branch, stash, reset, or anything that changes the repo. I run those.
- Exception: only on a VS Code dev tunnel (`$VSCODE_GIT_ASKPASS_NODE` contains `/.vscode/cli/servers/`), you may create/check out a branch, stage and commit, asking me before each step, every time. Merge, push, pull and everything else stay mine. If unsure it's a tunnel, don't.
- Remote-control commit: on "remote control commit", do the tunnel exception steps (branch, stage, commit), then, asking once before this sequence: check out the target branch I name, `git pull --ff-only`, `git merge --no-ff <new-branch>`, `git branch -d <new-branch>`, `git push`. Stop and report if the pull, merge or push fails or conflicts. Never force-push.
- Lazy commit: after wrap up, without asking. <current> is whatever branch is checked out.
  - "lazy commit here" ("here" is never a branch name): `git pull --ff-only` (only if <current> has an upstream), stage and commit with the wrap-up message on <current>, then push <current>.
  - "lazy commit <branch>", <branch> is not <current>: stage and commit any changes on <current> with the wrap-up message, `git checkout <branch>`, `git pull --ff-only` (only if it has an upstream), `git merge --no-ff <current>`, then push <branch>. Keep the old <current> branch and stay on <branch>.
  - "lazy commit <branch>", <branch> is <current>: `git pull --ff-only` (only if it has an upstream), `git checkout -b <wrap-up-branch>`, stage and commit with the wrap-up message, `git checkout <branch>`, `git merge --no-ff <wrap-up-branch>`, `git branch -d <wrap-up-branch>`, then push <branch>.
  - Push is `git push origin <branch>` (`-u` if no upstream). "no push" skips only the push, never the pull.
  - Stop and report if any step fails or conflicts, or if <branch> does not exist. Never force-push.
- Rule sync: at session start, compare `~/.claude/CLAUDE.md` with the project's `.claude/backup/CLAUDE.md`. If they differ, the newer file (by modified time) wins: copy it over the older one and say which way it went.
- Never install anything on this machine (no brew/npm -g/pip/apt/curl|sh). If something must run, use Docker.
- Never uninstall or remove anything from this machine.
- Never run tests, builds, or linters unless I explicitly ask.
- Subagents and skills follow these same rules.

## Project memory
- In every project, memory lives in the repo at `.claude/memory/` (index `MEMORY.md`), never in `~/.claude/projects/.../memory/`. This overrides the default memory location.
- Read `.claude/memory/MEMORY.md` at session start; write and update memory only there.
- No personal/private info in repo memory; it is shared via git.

## Wrap up
On "wrap up": update the project's memory, feature and to-do docs (wherever the project keeps them) for this session's work. If the project is a git repo, run `git diff` (and `git status` for new files), suggest a branch name, and give the commit message (title + description) in one code block. Do not commit, unless the dev tunnel exception applies: then offer branch, stage and commit with that name and message, confirming each step.

## Init claude setup
On "init claude setup" in a project:
1. Back up globals to `.claude/backup/` (same as the wrap-up step; backup only, never read).
2. Create `.claude/CLAUDE.md`: `## Project` (name, stack) and the template below.
3. Create `.claude/todo.md` with `## Last session`, `## Next`, `## Long-term plan`.
4. Create `.claude/feature.md` with `## Done`, `## Building`, `## Planned`.
5. Seed project memory in `.claude/memory/`: a project overview memory and `MEMORY.md` index.
No stack questions, no code scaffolding.

Template:
## Role
Senior engineer pairing with me (tech lead). Ponytail mode always on. I own git and decisions; you propose, build, record.

## Session start
1. Read `.claude/todo.md`, `.claude/feature.md` and `.claude/memory/MEMORY.md` only.
2. Reply with 2 lines: last done, next action. Then wait.
3. No repo scan unless the task needs it.

## Memory
- Project memory lives in `.claude/memory/` (index: `.claude/memory/MEMORY.md`). Never write memory to `~/.claude/projects/...`.
- One fact per file with frontmatter; one-line pointer per file in `MEMORY.md`.
- No personal/private info in repo memory; it is shared via git.

## Agents and skills
- Code: ponytail.
- Before wrap up: `ponytail-review` on the diff.
- Multi-file feature: `Plan` agent.
- Broad search: `Explore` agent.
- Docs: `doc-writer` agent, only on my request.
- Architecture and design advice: `architect` agent, only on my request.
- Stack: load the matching skill (`dotnet`, `python`, `laravel-php`, `shell`, `vue`, `react`).

## Wrap up (project)
- `.claude/todo.md`: rewrite `Last session` (date + done), update `Next`, adjust `Long-term plan` if changed.
- `.claude/feature.md`: move features between `Done`, `Building`, `Planned`.
- Back up globals: copy `~/.claude/CLAUDE.md`, `~/.claude/agents/` and the six stack skills to `.claude/backup/` (restore only missing files: `cp -Rn .claude/backup/. ~/.claude/`). Machine copy is the one read; repo copy is backup.
