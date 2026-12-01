# dev-tools

Personal development tools. The `claude/` folder holds Claude Code plugins,
published through the marketplace in `.claude-plugin/marketplace.json`.

Both plugins are **agent teams**: roles with distinct personalities and areas of
authority that work together through a decision protocol (owners decide inside
their area, cross-area questions go to a majority vote, some roles can veto).
Each plugin holds a library of roles, and a session uses only the roles suited
to the work: a fixed **constellation** in dev-team, and a different set per
**stage** in creative-writing.

## Setup (once per machine)

1. Enable agent teams in `~/.claude/settings.json`:
   ```json
   { "env": { "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1" } }
   ```
2. Add the marketplace and install the plugins you want. In a terminal:
   ```
   claude plugin marketplace add cbdurietz/dev-tools
   claude plugin install dev-team@dev-tools
   claude plugin install creative-writing@dev-tools
   ```
   Add `--scope project` to an install to share it with everyone on a project
   (written to its `.claude/settings.json`), or `--scope local` for just you in
   that project. In the terminal version of Claude Code, `/plugin` does the
   same through a menu.
3. Turn on auto-update so new pushes arrive by themselves: in `claude`, open
   `/plugin`, go to the **Marketplaces** tab, select `dev-tools` and enable
   auto-update. It's off by default for non-official marketplaces.

## Running a team

**Run teams from `claude` in a terminal**, not from an IDE extension. In the
VS Code extension the agents start as ordinary subagents: they can't message
each other, there's no shared task list, and the protocol breaks down. The
lead checks that a real team formed and stops if it didn't.

Start a team with `/<plugin>:start-team <constellation or form> <task>`. Leave
out the constellation or form and the lead asks which one to use. Put the
goal, limits and what "done" means in the task: teammates only see what the
lead passes on.

The lead always stops at a **checkpoint** and asks you before the team goes
on: in dev-team between deciding and building, in creative-writing after every
stage. For review-only work, say so in the task, or stop at the checkpoint.

**Fewer permission prompts.** Teammates' permission prompts appear in your
session, and in-process teammates follow your allow rules. To stop the
read-only roles from asking for every shell command, allow read-only commands
in the project's `.claude/settings.json` (add your stack's test and audit
commands as you see fit):
```json
{
  "permissions": {
    "allow": [
      "Bash(git log *)", "Bash(git diff *)", "Bash(git show *)",
      "Bash(git status *)", "Bash(git blame *)", "Bash(ls *)"
    ]
  }
}
```
In creative-writing, only the rules-designer and the playtester use the shell,
to run dice and probability scripts (usually Python). Running scripts isn't
read-only, so approve those prompts as they come rather than allowing them
wholesale.

## Plugins

### dev-team
A software development team. Six roles: architect, security, builder (the only
one who edits code, and who also scouts new tech), database, ux and skeptic.

| Constellation | Teammates | Use for |
|---|---|---|
| `backend` | architect, security, builder, database, skeptic | Services, APIs, data, infrastructure |
| `frontend` | architect, security, builder, ux, skeptic | User interfaces |
| `full` | all six | Work that spans both |

`full` has six voters, so a vote can tie. Until there's a better rule, a tied
vote goes to you to decide.

```
/dev-team:start-team backend Review how we handle login and propose improvements
```

Decisions are logged in `docs/decisions.md` in the project.

### creative-writing
A creative writing team for fiction, scripts and tabletop RPGs. Eleven roles:

- **writer**: drafts the text; the only one who edits the work item
- **dramaturge**: story structure and meaning: outline, arcs, theme, pacing
- **script-doctor**: scenes, dialogue and script format
- **lore-keeper**: consistency with the fictional world; the only one who edits
  the world bible (`lore/` by default)
- **continuity-keeper**: consistency inside the work item; keeps a continuity
  file (`notes/continuity/<work-item>.md` by default) so later sessions can
  pick up where it left off
- **fact-checker**: accuracy about the real world, with sources
- **rules-designer**: game mechanics, maths and balance
- **audience-advocate**: the reader's or player's experience, accessibility and
  content safety
- **proofreader**: spelling, grammar, consistency and formatting
- **playtester**: breaks rules and adventures the way real players would
- **critic**: devil's advocate for ideas and drafts

You pick a **form**, and the team works through up to four **stages**, with
only the roles each stage needs active. The lead brings roles in and lets them
go as stages change, and stops for your approval after each stage.

| Form | develop | draft | revise | polish |
|---|---|---|---|---|
| `fiction` | writer, dramaturge, critic | writer, dramaturge, continuity-keeper | writer, dramaturge, continuity-keeper, audience-advocate, critic | writer, proofreader, fact-checker |
| `script` | writer, dramaturge, critic | writer, dramaturge, script-doctor | writer, dramaturge, script-doctor, audience-advocate, critic | writer, proofreader, continuity-keeper |
| `adventure` | writer, lore-keeper, dramaturge | writer, rules-designer, continuity-keeper | writer, lore-keeper, continuity-keeper, audience-advocate, playtester | writer, proofreader, continuity-keeper |
| `ttrpg-rules` | rules-designer, writer, critic | rules-designer, writer, playtester | rules-designer, writer, playtester, audience-advocate, critic | writer, proofreader, rules-designer |
| `world` | lore-keeper, writer, critic | lore-keeper, writer, continuity-keeper | lore-keeper, writer, continuity-keeper, audience-advocate, critic | writer, proofreader, continuity-keeper |

A session starts at `develop` unless you name another stage, and can cover one
stage or several:
```
/creative-writing:start-team adventure Write a one-shot heist in the harbour district for four level-3 characters
/creative-writing:start-team fiction polish Proofread and fact-check chapters 1-3 in manuscript/
```
If a stage needs a role that isn't active (a canon question during polish, for
example), the lead brings it in for that decision.

Decisions are logged in `docs/decisions.md` in the project, and approved canon
in the world bible.

**Voice profiles.** For a distinct voice, such as an in-world author's notes,
a narrator or a character, add a profile to `voices/` in your writing project.
The writer follows it for passages in that voice, and the rest of the team
reviews against it. See
[claude/creative-writing/examples/voices/](claude/creative-writing/examples/voices/)
for how to write one and a complete example (an in-world scholar).

## Offer a plugin automatically in a shared repo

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
  "enabledPlugins": { "dev-team@dev-tools": true }
}
```
Use `creative-writing@dev-tools` (or both) for writing projects. Each person
still needs agent teams enabled (setup step 1).

## Updating

Plugins here have no `version` field, so Claude Code uses the git commit as the
version: every push counts as an update. Don't add `version` to a plugin.json
or a marketplace entry, or that plugin stops updating until the number changes.

- **With auto-update on**, pushed changes arrive automatically. Run
  `/reload-plugins` to pick them up in a session that's already open, or start a
  new one.
- **To update by hand:** open `/plugin`, go to **Marketplaces**, select
  `dev-tools` and choose **Update marketplace** (updates all its plugins), or run
  `claude plugin update <plugin>@dev-tools`. Then `/reload-plugins`.
  `/plugin marketplace update dev-tools` alone only refreshes the plugin list;
  it doesn't update installed plugins.
- **New skills, agents or hooks** in an existing plugin arrive with a normal
  update. **A new plugin** in the marketplace needs a one-time
  `/plugin install <name>@dev-tools` on each machine.

## Developing locally

Load a plugin straight from this checkout, without installing it, so edits take
effect at the next session start or after `/reload-plugins`:

- One session: `claude --plugin-dir claude/dev-team` (or `claude/creative-writing`)
- Across sessions: add the marketplace from its local path, e.g.
  `/plugin marketplace add ./dev-tools` from the parent folder.

New plugins go in `claude/<plugin-name>/` with their own
`.claude-plugin/plugin.json`, plus an entry in `.claude-plugin/marketplace.json`.

**The team protocol lives in one file per plugin:** `claude/<plugin>/protocol.md`.
A copy sits in every agent definition and in the start-team skill, between
`<!-- team-protocol:start -->` and `<!-- team-protocol:end -->`, so teammates
have it without the lead pasting it into each spawn prompt. Edit only
`protocol.md`, then run:
```
scripts/sync-protocol.sh
```
New agent files need the two marker lines at the end to receive the protocol.

Before pushing, check the copies are in sync and validate:
```
scripts/sync-protocol.sh --check
claude plugin validate .
claude plugin validate claude/dev-team
claude plugin validate claude/creative-writing
```
