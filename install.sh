#!/usr/bin/env bash
# Installs this repo's Claude Code settings into ~/.claude.
# settings.json is merged into ~/.claude/settings.json (one level deep, repo wins); user-claude.md is copied to ~/.claude/CLAUDE.md (not named CLAUDE.md here, so it is not also loaded as project instructions).
# The plugins in .claude-plugin/marketplace.json are installed from this checkout, so keep the checkout in place afterwards.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude"
node - "$here/settings.json" "$HOME/.claude/settings.json" <<'JS'
const fs = require("fs"), [src, dst] = process.argv.slice(2);
const isObj = v => v && typeof v === "object" && !Array.isArray(v);
let s = {};
try { s = JSON.parse(fs.readFileSync(dst, "utf8")); } catch {}
for (const [k, v] of Object.entries(JSON.parse(fs.readFileSync(src, "utf8"))))
  s[k] = isObj(s[k]) && isObj(v) ? { ...s[k], ...v } : v;
fs.writeFileSync(dst, JSON.stringify(s, null, 2) + "\n");
JS
cp "$here/user-claude.md" "$HOME/.claude/CLAUDE.md"
claude plugin marketplace add "$here"
claude plugin install mattpocock-skills@claude-config
