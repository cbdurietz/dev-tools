# dev-tools

Personal development tools. The `claude/` folder holds Claude Code plugins,
published through the marketplace in `.claude-plugin/marketplace.json`.

## Plugins

### agent-team
A five-person agent team: architect, security, builder (who also scouts new tech), ux and skeptic,
with areas of authority, majority voting and vetoes.

**One-time setup per machine**

1. Enable agent teams in `~/.claude/settings.json`:
   ```json
   { "env": { "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1" } }
   ```
2. In Claude Code:
   ```
   /plugin marketplace add cbdurietz/dev-tools
   /plugin install agent-team@dev-tools
   ```

**Use in any project**
```
/agent-team:start-team Review how we handle login and propose improvements
```

**Offer the plugin automatically in a shared repo**

Add this to the project's `.claude/settings.json`. Team members are prompted to
install the marketplace and plugin when they trust the folder:
```json
{
  "extraKnownMarketplaces": {
    "dev-tools": {
      "source": { "source": "github", "repo": "cbdurietz/dev-tools" }
    }
  },
  "enabledPlugins": { "agent-team@dev-tools": true }
}
```
Each person still needs agent teams enabled (step 1 above).

**Updating:** bump `version` in `claude/agent-team/.claude-plugin/plugin.json`,
push, then run `/plugin marketplace update dev-tools` on each machine.
