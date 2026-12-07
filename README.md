# claude-config

Personal Claude Code settings shared by local and cloud sessions.

- `settings.json`: merged into `~/.claude/settings.json` (model autocompact windows, auto mode rules, and `permissions.allow` for git (including commit and push), `gh api`, CI status, build and test commands, so they run even when the auto mode safety check returns no verdict; `permissions.ask` still confirms ruleset changes and release runs).
- `user-claude.md`: copied to `~/.claude/CLAUDE.md`. Deliberately not named `CLAUDE.md`, so sessions in this repo do not load it twice.
- `install.sh`: does both; run `bash install.sh`.

Cloud sessions run `install.sh` from the environment setup script when this repo is selected for the session.
