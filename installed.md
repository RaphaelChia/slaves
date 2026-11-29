# Installed, not vendored

Reinstall these. Do not copy `~/.cursor/plugins/cache`, `~/.cursor/skills-cursor`, or `~/.claude/skills/synced`.

## Cursor plugins

Install from the Cursor marketplace:

- `cursor-public/supabase` (cache was `release_v0.1.17`)
- `cursor-public/vercel`
- `cursor-public/notion-workspace`
- `cursor-public/endorlabs`
- `cursor-public/gsap-skills`

## Third-party skills

These live in `~/.agents/skills`. Claude reaches the shared ones through symlinks in `~/.claude/skills`. None of them had a git remote in the install directory.

| Skill | Upstream found in the files |
|---|---|
| `find-skills` | https://skills.sh/ |
| `next-best-practices` | none recorded |
| `vercel-react-best-practices` | https://skills.sh/vercel-labs/agent-skills/react-best-practices (cited by find-skills) |
| `vercel-composition-patterns` | none recorded |
| `rust-skills` | https://github.com/leonardomso/rust-skills |
| `remotion-*` (13 packs) | none recorded |

## Cursor-managed, never copy

- `~/.cursor/skills-cursor` — ships with Cursor
- `~/.cursor/plugins/cache` — marketplace downloads
- `~/.claude/skills/synced` — Claude plugin copies
