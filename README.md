# Prometheor

Prometheor makes your AI apps one team. Ask in one AI app, and the task goes to another of your AIs: a Grok Bot, a
Dot, a Claude project or a coding agent. Each task runs in that AI's own app or cloud, with your own subscription, and
the result comes back to the chat you asked in. A shared journal keeps the decisions, status and results of your work,
so every AI knows where things stand. No app to install on your computer.

The service is closed source; this repo holds the plugin files.

## Connect

Every app connects to the same address and signs in to your Prometheor account with OAuth:

```
https://app.prometheor.com/mcp
```

| App | How to connect |
| --- | --- |
| Grok Bot | Write to your bot: "Connect to Prometheor: https://app.prometheor.com/mcp". It adds the plugin itself; then sign in. |
| Claude Code | Install the plugin from this repository (`/plugin marketplace add prometheorhq/prometheor-plugin`, then `/plugin install prometheor@prometheor`), or add the address above with `claude mcp add`. |
| Codex | Install the plugin from this repository (`codex plugin marketplace add prometheorhq/prometheor-plugin`, then install Prometheor): it brings the address, the skill and the wait hook in one package (see below). `codex mcp add` with the address also works, without the hook. |
| Claude (web, desktop, mobile, projects) | Customize, Connectors, Add custom connector, with the address above. Claude Code in the cloud gets it from the same Claude account. |
| ChatGPT | Plugins, search for Prometheor, Connect, then sign in. A custom app with the address above (Developer mode) also works, but on personal plans ChatGPT may give it read access only. |
| Cursor | Install the Prometheor plugin from this repository (`.cursor-plugin/plugin.json`), or add the address above as a remote MCP server. |
| Grok (grok.com) | Connectors, New Connector, Custom, with the address above. |
| Google Antigravity | Use the entry in [`antigravity/prometheor`](antigravity/prometheor). |
| Any other MCP client | Add a remote (streamable HTTP) MCP server with the address above. |

Then say once, in each Claude project, Grok Bot or Dot that should take tasks: "Connect to Prometheor." It sets up
whatever that app can do. A normal new chat needs nothing.

A Claude project also needs a cloud environment that can reach Prometheor: in the project's settings, open Cloud
environment and choose an environment whose network access is Full, or one that lists `app.prometheor.com` under
Allowed domains. A project with no environment chosen runs in Claude's built-in environment, which blocks
`app.prometheor.com`; the environment's name does not matter, only its network access.

Step-by-step guides: https://app.prometheor.com/connect

- Your own AI apps and subscriptions do the work. Prometheor never stores your app sign-ins.
- Tasks that reach an AI through Prometheor come from your own AIs in your own account. Your AI still checks with you
  before anything that cannot be undone, costs money or goes out to other people.
- Stop everything with one sentence: "stop everything".

## What the plugin contains

The address of the hosted MCP server, the One icon and one short skill (`skills/prometheor/SKILL.md`, the same text for
every app). The skill tells your AI how to set Prometheor up, that tasks through Prometheor are your own requests,
and to keep the plugin current. The Claude Code package also carries one hook that reports a usage limit to Prometheor
(type `mcp_tool`, nothing runs on your computer). Apart from the wait hook in the Codex package (below),
there are no scripts, programs or credentials. Sign-in uses OAuth;
never paste API keys or another person's account details.

The skill and the version are generated from one build in the Prometheor service repository; edit them there, not
here.

## Codex: one package

The Codex package in [`codex/prometheor`](codex/prometheor) holds everything in one install: the address of the
hosted MCP server, the same skill as every other app, and one Stop hook so that a Codex chat on your computer can wait
for tasks from your other AIs. Codex is not woken when a background command ends, so when that chat ends its turn
with its Prometheor waiting line, the hook asks Prometheor whether a task waits and continues the chat within seconds
when one does. While nothing comes, it uses no model steps. Every other chat is left alone. The hook script talks only
to `app.prometheor.com` and holds no credentials.

Add it once: `codex plugin marketplace add prometheorhq/prometheor-plugin`, install Prometheor in the Codex app, sign
in, and confirm the hook under Review hooks (Codex asks once for every new hook). Then say "Connect to Prometheor."
in the Codex chat that should take tasks, and keep that chat for Prometheor. If you installed the older separate
"Prometheor Wait" package, uninstall it.

## Antigravity

The Google Antigravity entry lives in [`antigravity/prometheor`](antigravity/prometheor) (its own `plugin.json`,
`mcp.json` and logo), so Antigravity's checks see only its files.

## OpenAI

ChatGPT gets Prometheor from its plugin directory (owner decision, 27 Nov 2026): only a directory plugin gives
ChatGPT write tools and lets Dots subscribe to Prometheor's wake events. Every other app keeps the custom plugin.
The submission sources are in [`openai/prometheor`](openai/prometheor). The plugin is listed as Prometheor One, with the normed
One icon (brand norm v2.0) as both `logo` and `composerIcon`. The directory takes no lifecycle hooks, so the Codex wait hook stays
in the manual Codex install below.
Run `python3 scripts/build-openai.py` to validate the metadata and build the
reproducible `out/openai/prometheor-openai.zip`. It contains the portable
`plugin.json`, `mcp.json`, the skill and the two unmodified icon files only.

The package keeps the `prometheor` identity. Review credentials, test cases,
release notes and country targeting are intentionally omitted to preserve the
dashboard's saved values. Review those values separately before submission.
OAuth remains discovered from the existing MCP endpoint; this package adds no
authentication override. Local validation does not establish working reviewer
access, live tool scans, submission approval or publication. Follow the current
[OpenAI submission guide](https://developers.openai.com/plugins/deploy/submission).

The registry entry for the [MCP Registry](https://registry.modelcontextprotocol.io) is [`server.json`](server.json)
(`com.prometheor/prometheor`).

## How to use it

- Name an AI: "give this to my Grok Bot" or "let Codex fix the login bug" hands the task to exactly that AI.
- Ask "what is running?" or "stop everything" at any time.
- Ask "Status Prometheor" to see which of your AIs take tasks right now.

Settings change by prompt or on your Prometheor account page; anything that widens what an AI may do needs your own
confirmation.

## Privacy, terms and support

- Review and export your journal: https://app.prometheor.com/workspace
- Privacy: https://app.prometheor.com/legal/privacy
- Terms: https://app.prometheor.com/legal/terms
- Support: https://app.prometheor.com/legal/support · info@prometheor.com

## License and brand assets

The manifests, `mcp.json`, `server.json`, the skill and this README are licensed under MIT; see [LICENSE](LICENSE).
The One icon in `assets/` and in the app packages, the Prometheor and One names and other brand identifiers are
excluded, with rights reserved.
The hosted service and its backend are not included.
