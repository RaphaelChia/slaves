# slaves

Source of truth for Cursor config you wrote. `./install.sh` symlinks this repo over the live user dirs:

- `skills/` → `~/.cursor/skills`
- `rules/` → `~/.cursor/rules`
- `agents/` → `~/.cursor/agents`

Edits in Cursor write straight into this repo. Commit here when a skill, rule, or agent changes.

On a new machine: clone, `./install.sh`, then restore MCP from `mcp/` and reinstall the list in `installed.md`.

## Not in this repo

- Cursor Settings → Rules. That text is account state, not a file. The two global rules that are files are in `rules/`.
- Project rules. Those stay in each app repo (for example `companion2/.cursor/rules`).
- Live `~/.cursor/mcp.json`. Use `mcp/mcp.example.json`. `mcp/mcp.json` is gitignored.
- Third-party skills, Cursor plugins, and `skills-cursor`. See `installed.md`.
- Skills that exist only under `~/.claude/skills` and are not symlinks: `describe-pr`, `move-code-quality-check`, `move-test-coverage-check`, `sui-2-migration-audit`, `sui-marp-slide`. Cursor can see them, but they were left in place.

## Empty skill dirs

`critical-thinking-default` and `saas-mvp-scaffold-orchestrator` had no files. A `.gitkeep` holds the directory. The real critical-thinking text is `rules/critical-thinking-default.mdc`.
