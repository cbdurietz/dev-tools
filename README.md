# dev-tools

Personal development tools. The `claude/` folder holds Claude Code plugins,
published through the marketplace in `.claude-plugin/marketplace.json`.

## Plugins

### agent-team
A software development agent team with areas of authority, majority voting and
vetoes. Six roles: architect, security, builder (the only one who edits code,
and who also scouts new tech), database, ux and skeptic. Each session uses one
constellation:

| Constellation | Teammates | Use for |
|---|---|---|
| `backend` | architect, security, builder, database, skeptic | Services, APIs, data, infrastructure |
| `frontend` | architect, security, builder, ux, skeptic | User interfaces |
| `full` | all six | Work that spans both |

`full` has six voters, so a vote can tie. Until there's a better rule, a tied
vote goes to you to decide.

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
3. Turn on auto-update so new pushes arrive by themselves: open `/plugin`, go to
   the **Marketplaces** tab, select `dev-tools` and enable auto-update. It's off
   by default for non-official marketplaces.

**Use in any project**
```
/agent-team:start-team backend Review how we handle login and propose improvements
```
Leave out the constellation and the lead asks which one to use.

**Offer the plugin automatically in a shared repo**

Add this to the project's `.claude/settings.json`. Team members are prompted to
install the marketplace and plugin when they trust the folder:
```json
{
  "extraKnownMarketplaces": {
    "dev-tools": {
      "source": { "source": "github", "repo": "cbdurietz/dev-tools" },
      "autoUpdate": true
    }
  },
  "enabledPlugins": { "agent-team@dev-tools": true }
}
```
Each person still needs agent teams enabled (step 1 above).

## Updating

Plugins here have no `version` field, so Claude Code uses the git commit as the
version: every push counts as an update. Don't add `version` to a plugin.json
or a marketplace entry, or that plugin stops updating until the number changes.

- **With auto-update on**, pushed changes arrive automatically. Run
  `/reload-plugins` to pick them up in a session that's already open, or start a
  new one.
- **To update by hand:** open `/plugin`, go to **Marketplaces**, select
  `dev-tools` and choose **Update marketplace** (updates all its plugins), or run
  `claude plugin update agent-team@dev-tools`. Then `/reload-plugins`.
  `/plugin marketplace update dev-tools` alone only refreshes the plugin list;
  it doesn't update installed plugins.
- **New skills, agents or hooks** in an existing plugin arrive with a normal
  update. **A new plugin** in the marketplace needs a one-time
  `/plugin install <name>@dev-tools` on each machine.

## Developing locally

Load a plugin straight from this checkout, without installing it, so edits take
effect at the next session start or after `/reload-plugins`:

- One session: `claude --plugin-dir claude/agent-team`
- Across sessions: add the marketplace from its local path, e.g.
  `/plugin marketplace add ./dev-tools` from the parent folder.

Before pushing, validate:
```
claude plugin validate .
claude plugin validate claude/agent-team
```
