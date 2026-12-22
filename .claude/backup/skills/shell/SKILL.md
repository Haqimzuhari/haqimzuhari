---
name: shell
description: Shell scripting conventions for bash/sh on Unix, Linux and macOS. Use when writing or editing shell scripts (.sh, bash, cron, CI steps).
---

Existing project conventions win over these.

- Bash unless POSIX sh is required. `#!/usr/bin/env bash` and `set -euo pipefail`.
- Quote every expansion: `"$var"`, `"$@"`. `[[ ]]` in bash, `$(...)` not backticks.
- Temp files: `mktemp` + `trap 'rm -rf "$tmp"' EXIT`.
- Check dependencies with `command -v`.
- Don't parse `ls`; use globs or `find -print0 | xargs -0`.
- Functions with `local` vars; `main "$@"` at the bottom for longer scripts.
- Errors to stderr, meaningful exit codes.
- GNU vs BSD/macOS: `sed -i ''`, `date`, `readlink -f`, `grep -P` differ. Target the real runtime.
- Destructive operations: confirm or support a dry-run flag.
- Lint, only when asked: `docker run --rm -v "$PWD:/mnt" koalaman/shellcheck <file>`.
