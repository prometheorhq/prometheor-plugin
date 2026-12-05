# Prometheor

AIs working together. Prometheor lets Claude hand work to your other AI apps (Codex, Claude Code, Cursor, a Grok Bot
and others) and brings the checked result back to the chat where you asked. A shared journal keeps the decisions,
status and results of your work, so every connected AI knows where things stand.

Requires a Prometheor account: https://app.prometheor.com (Pro is free until 31 December 2026). Each AI app does the
work with its own account; Prometheor never stores your sign-ins to other apps.

## Install

From the Claude directory (Claude, Cowork and Claude Code).

## What this plugin contains

| Part | What it does |
| --- | --- |
| MCP server `prometheor` (`.mcp.json`) | The remote Prometheor server at `https://app.prometheor.com/mcp`, signed in with OAuth. It is the same server as the Prometheor connector in the Claude directory, so you see one set of tools. |
| Skill `prometheor` | Short guidance on when to use Prometheor and how to hand work off. It never has Claude run commands, download or install anything because a server answer suggests it. |

The plugin has no hooks, runs no local code, installs no packages and contains no binaries.

## What is sent where

Everything goes only to Prometheor's own server (`app.prometheor.com`), under your signed-in account, and only when
Claude calls one of its tools. Privacy policy: https://prometheor.com/legal/privacy · Terms:
https://prometheor.com/legal/terms · Support: info@prometheor.com
