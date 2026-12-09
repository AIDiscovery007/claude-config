# claude-config

Personal Claude Code settings shared by local and cloud sessions. They mirror the local Mac's `~/.claude`, except what needs `rtk` (its hooks and `RTK.md`), which cloud sessions do not install.

- `settings.json`: merged into `~/.claude/settings.json` (one level deep, repo wins): autocompact windows, auto mode rules, `permissions.allow`, prompt cache TTL, theme.
- `user-claude.md`: copied to `~/.claude/CLAUDE.md`. Deliberately not named `CLAUDE.md`, so sessions in this repo do not load it twice.
- `plugins/mattpocock-skills`: Matt Pocock's skills (v1.2.3, MIT, from https://github.com/mattpocock/skills), listed in `.claude-plugin/marketplace.json`. Installed as `mattpocock-skills@claude-config`, so skill names match the local `mattpocock-skills:` ones. The plugin loads in place from this checkout: keep it where it was installed.
- `install.sh`: does all three; run `bash install.sh`. It stops on the first error.

## Cloud environment setup script

Every cloud session installs this repo itself, whichever repository the session is for:

```bash
git clone --depth 1 https://github.com/AIDiscovery007/claude-config "$HOME/claude-config" && bash "$HOME/claude-config/install.sh"
```

## Keeping it in step with the Mac

The Mac's `~/.claude` is the source. After changing it, copy the change here (leaving out `rtk` hooks and the `RTK.md` lines) and push.
