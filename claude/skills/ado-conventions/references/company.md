# Company settings

Fill in the values marked `FILL`. Until a value is filled in, the skill uses the
default named in the same row and mentions once that it isn't set.

| Setting | Value | Default when not set |
|---|---|---|
| Azure DevOps organization URL | `FILL` | Ask the person |
| Project | `FILL` | Ask the person |
| Area path root | `FILL` | The project root |
| Sprint length | `FILL` | 2 weeks |
| Planning period (Feature time box) | `FILL` (quarter, PI of N sprints, …) | One quarter |
| Template language | `sv` | `en` |
| Who approves new Epics | `FILL` | Nobody named; mention that Epics usually need an owner's approval |
| Intake area path (items from idea-to-backlog) | `FILL` | The area path root |
| Intake owner (who triages items tagged `idea-to-backlog`, and gets drafts when someone can't write to ADO) | `FILL` | The person's own product owner |

`sv` uses [templates.sv.md](templates.sv.md) and `en` uses
[templates.en.md](templates.en.md).

## Custom or missing fields

List fields the company's process adds, removes or makes mandatory, and say
whether each is required or recommended for this skill. Check a type's
real fields with the MCP server's `get_type` action (see
[ado-mcp.md](ado-mcp.md)).

| Type | Field (reference name) | Required or recommended | Notes |
|---|---|---|---|
| `FILL` | | | |

## Tag conventions

`FILL`: tags the company uses on purpose (team, product, customer), and
whether any are required. The skill always uses `spike` on spikes.

## WSJF

`FILL`: whether the company uses WSJF and how it records risk reduction /
opportunity enablement (a custom field, a tag, or not at all). Leave as `FILL`
to treat WSJF as unused.
