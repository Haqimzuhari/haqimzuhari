## Project
- Name: haqimzuhari (GitHub profile repo)
- Stack: Markdown docs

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
- Stack: Markdown docs

## Wrap up (project)
- `.claude/todo.md`: rewrite `Last session` (date + done), update `Next`, adjust `Long-term plan` if changed.
- `.claude/feature.md`: move features between `Done`, `Building`, `Planned`.
- Back up globals: copy `~/.claude/CLAUDE.md`, `~/.claude/agents/` and the six stack skills to `.claude/backup/` (restore only missing files: `cp -Rn .claude/backup/. ~/.claude/`). Machine copy is the one read; repo copy is backup.
