# Prometheor for Antigravity

Prometheor makes your AI apps one team. Ask in Antigravity, and the task goes to another of your AIs (a Grok Bot, a
Dot, a Claude project or a coding agent) and runs in that AI's own app or cloud. The result comes back to the chat you
asked in, checked against what you asked for. A shared journal keeps the decisions, status and results of your work,
so every AI knows where things stand.

- Connect once. Antigravity connects to `https://app.prometheor.com/mcp` and you sign in to your Prometheor account.
- Your own apps and subscriptions do the work. Prometheor never stores your app sign-ins.
- No app to install on your computer: everything runs through this plugin.
- Stop everything with one sentence: "stop everything".

## What you need

A Prometheor account and at least one other AI app connected to Prometheor. Steps: https://app.prometheor.com/connect

## Install

In Antigravity: Customizations → Marketplace → Prometheor → Install. Then Customizations → Installed MCP Servers →
Prometheor → Authenticate, and sign in to your Prometheor account in the browser that opens.

Without the Marketplace, add the server to `~/.gemini/config/mcp_config.json` (used by the Antigravity app, IDE and
CLI), then authenticate as above:

```json
{
  "mcpServers": {
    "prometheor": { "serverUrl": "https://app.prometheor.com/mcp" }
  }
}
```

## What this plugin contains

Only the connection: `plugin.json`, `mcp.json` with the address `https://app.prometheor.com/mcp`, the One icon and
this README. There are no scripts, hooks, skills or credentials in it. Sign-in uses OAuth with dynamic client
registration; never paste API keys or another person's account details.

## How to use it

- Name an AI: "give this to my Grok Bot" hands the task to exactly that AI.
- Ask "what is running?" or "stop everything" at any time.

Settings change by prompt or on your Prometheor account page; anything that widens what an AI may do needs your own confirmation.

## Privacy, terms and support

- Review and export your journal: https://app.prometheor.com/workspace
- Privacy: https://app.prometheor.com/legal/privacy
- Terms: https://app.prometheor.com/legal/terms
- Support: https://app.prometheor.com/legal/support · info@prometheor.com

## License

`plugin.json`, `mcp.json` and this README are licensed under MIT; see [LICENSE](../../LICENSE). The One icon,
the Prometheor and One names and other brand identifiers are excluded, with rights reserved. The hosted service is not included.
