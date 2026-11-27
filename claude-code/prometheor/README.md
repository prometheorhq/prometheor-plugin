# Prometheor

AIs working together. Prometheor lets Claude hand work to your other AI apps (Codex, Claude Code, Cursor, a Grok Bot
and others) and brings the checked result back to the chat where you asked. A shared journal keeps the decisions,
status and results of your work, so every connected AI knows where things stand.

Requires a Prometheor account: https://app.prometheor.com (Pro is free until 31 December 2026). Each AI app does the
work with its own account; Prometheor never stores your sign-ins to other apps.

## Install

In Claude Code (this package adds the usage-limit hook; the Claude directory lists the hook-free package in `claude/prometheor`):

```
/plugin install prometheor --marketplace prometheorhq/prometheor-plugin
```

## What this plugin contains

| Part | What it does |
| --- | --- |
| MCP server `prometheor` (`.mcp.json`) | The remote Prometheor server at `https://app.prometheor.com/mcp`, signed in with OAuth. It is the same server as the Prometheor connector in the Claude directory, so you see one set of tools. |
| Skill `prometheor` | Short guidance on when to use Prometheor and how to hand work off. The server's own instructions stay authoritative. |
| Hook (Claude Code only, `hooks/hooks.json`) | Runs only when Claude Code stops because of its usage limit (`StopFailure`, matcher `rate_limit`). It calls the Prometheor tool `limit_reached` with the app name, session id, working folder, transcript path, the last assistant message and the error text, so another of your connected AIs can finish the chat. Nothing runs at any other time. |

## What is sent where

Everything goes only to Prometheor's own server (`app.prometheor.com`), under your signed-in account. The plugin runs
no local code, installs no packages and contains no binaries. Privacy policy: https://prometheor.com/legal/privacy ·
Terms: https://prometheor.com/legal/terms · Support: info@prometheor.com
