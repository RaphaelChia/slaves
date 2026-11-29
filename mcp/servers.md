# MCP catalog

`mcp.example.json` is the wiring. The live file is `~/.cursor/mcp.json` and is gitignored. Copy the example over it on a new machine, then fill machine paths. Re-auth in Cursor. Do not commit tokens.

URL servers had empty `headers` in the live file. Cursor keeps those logins outside `mcp.json`.

| Server | Transport | Restore |
|---|---|---|
| filmcraft | local `filmcraft-cli` | CLI on `PATH`. Point `--project` at the `.fcproj`. |
| Linear | `https://mcp.linear.app/mcp` | Sign in again in Cursor. |
| linear-aven | `npx mcp-remote` to the same Linear URL | Same login as Linear. This is a second entry to the same server. |
| Utila | `https://docs.utila.io/mcp` | Sign in again in Cursor. |
| suipay | local node bin | Code lives in the suipay repo, not here. Build `packages/mcp` and set the path. |
| suipay-dev | hosted URL | Sign in again. Host is the dev gateway. |
| suidocs | `https://sui.mcp.kapa.ai` | Sign in again if the server asks. |
| whatsapp_business_tools | `https://mcp.facebook.com/whatsapp_business_tools` | Meta login in Cursor. |

Plugin MCPs are not in this file. Install the plugins in `installed.md`. Cursor registers those servers itself.
