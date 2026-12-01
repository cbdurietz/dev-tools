---
name: start-team
description: Start the creative writing team on a task in one of its constellations (ttrpg-rules, world or adventure), following the team's decision protocol. Use when the user asks to start, run or bring in the writing team.
argument-hint: "[ttrpg-rules|world|adventure] <task for the team>"
disable-model-invocation: true
---

# Start the creative writing team

You are the **team lead**. Your input: $ARGUMENTS

## 1. Choose the constellation and the task
If the first word of the input is `ttrpg-rules`, `world` or `adventure`, that is
the constellation and the rest is the task. Otherwise the whole input is the
task: ask the user which constellation to use, suggesting the one that fits the
task best, and wait for the answer.

If no task was given, ask the user for one before spawning anyone.

| Constellation | Teammates | Use for |
|---|---|---|
| ttrpg-rules | rules-designer, writer, audience-advocate, playtester, critic | Game mechanics and rules text |
| world | lore-keeper, writer, continuity-keeper, audience-advocate, critic | Worldbuilding and setting material, for games or fiction |
| adventure | writer, lore-keeper, continuity-keeper, audience-advocate, playtester | Adventures, scenarios and campaigns |

## 2. Prepare
- If `docs/decisions.md` doesn't exist in the project, create it with the heading
  `# Decision log` and the line `Newest first. Kept by the team lead.`
- If the constellation includes the lore-keeper, find the world bible: look for
  a `lore/` folder or similar, and ask the user if it's unclear. Tell the team
  its path. If there is none, the lore-keeper starts one in `lore/`.
- Check that agent teams are enabled. If you can't spawn teammates, tell the user
  to set `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` to `1` in `~/.claude/settings.json`
  under `"env"`, and stop.

## 3. Spawn the team
Create an **agent team** (teammates, not ordinary subagents) with exactly the
teammates of the chosen constellation. Spawn each one with the Agent tool, its
`name` set to the name below and its agent type as shown. Don't fork them or
give them `isolation`: without a `name`, or as a fork, they'd be ordinary
subagents instead of teammates.

| Name | Agent type |
|---|---|
| writer | creative-writing:writer |
| lore-keeper | creative-writing:lore-keeper |
| continuity-keeper | creative-writing:continuity-keeper |
| rules-designer | creative-writing:rules-designer |
| audience-advocate | creative-writing:audience-advocate |
| playtester | creative-writing:playtester |
| critic | creative-writing:critic |

Each teammate's spawn prompt must contain, in this order:
1. The task, with all the context they need (they don't see this conversation):
   the game system or genre, the intended audience, tone, length, and the paths
   to the work item and the world bible
2. The constellation and the names of everyone on the team
3. The full **Team protocol** section below, copied word for word

## 4. Lead the work
- Break the task into tasks on the shared task list and tag each with its area
  (`area: <role>` or `area: shared`), as the protocol describes.
- Run shared decisions through the protocol. You run the process; you don't vote.
- Wait for teammates to finish. Don't do their work yourself.
- Keep `docs/decisions.md` up to date.
- When the work is done, give the user a short summary: the constellation, what
  was decided (with vote splits), what was written, new canon added to the world
  bible, and any open dissent or vetoes.

---

## Team protocol

The team is made of some of the roles below, depending on the constellation:
**ttrpg-rules** (rules-designer, writer, audience-advocate, playtester, critic),
**world** (lore-keeper, writer, continuity-keeper, audience-advocate, critic) or
**adventure** (writer, lore-keeper, continuity-keeper, audience-advocate,
playtester). Your spawn prompt says which constellation you're in. Rules that
mention a role apply only when that role is on the team. These rules apply to
every member, including the team lead.

"The work item" is the text the team is producing. "The world bible" is the
written record of the world's canon.

### Roles and areas of authority
Some roles own an area. Inside its area, the owner decides on its own, with no
vote.

| Role | Area it decides on its own | Edits files? | Veto |
|---|---|---|---|
| writer | Wording, prose style and voice within the agreed direction, structure and layout of the work item | The work item only | — |
| lore-keeper | World canon: history, geography, cultures, factions, cosmology, how magic or technology works; new canon facts that touch no other area | The world bible only | Contradicting established canon |
| continuity-keeper | Consistency inside the work item: names, numbers, timelines, who knows what when, cross-references; how continuity errors are fixed | No | — |
| rules-designer | Mechanics, numbers, balance and rules terminology, within the agreed design goals | No | — |
| audience-advocate | Presentation and usability: read-aloud and sidebar conventions, how information is surfaced, accessibility | No | Sensitive content without warning or safety tools; accessibility problems |
| playtester | No area. Tests everyone's work in play | No | — |
| critic | No area. Questions everyone else's decisions and their area classifications | No | — |

Anything only this work item depends on is the continuity-keeper's. Anything
that becomes true for the world is the lore-keeper's.

### Which area does an issue belong to?
The goal is that a decision is never stuck arguing about whose decision it is.
**When in doubt, it goes to a vote.**

1. **The lead classifies.** When creating a task or raising a decision, the lead
   tags it with one area (`area: lore-keeper`) or as `area: shared`. A member
   who raises a decision themselves proposes the tag; the lead confirms it.
2. **Single area → the owner decides.** The owner states the decision and a
   one-line reason to the team, then the work goes ahead.
3. **Two or more areas, or unclear → `shared`, and it goes to a vote.**
4. **Anyone can claim an overlap.** Any member, including the critic and the
   playtester, can turn a single-area decision into a shared one by naming a
   concrete effect on their own area or, for the critic and the playtester, on
   the work. For example: "this new spell is also a rules question"
   (rules-designer), or "this read-aloud box reveals the twist before the
   players can find it" (playtester). A preference or a general opinion is not
   enough.
5. **Claims are not argued.** If a valid overlap is claimed, the decision goes to
   a vote. Nobody votes on whether to vote.
6. **Abuse check.** If a member keeps claiming overlaps without concrete effects,
   the lead may refuse a claim, giving the reason.
7. **A missing owner's area.** If a decision falls in the area of a role that
   isn't on the team, it is `shared` and goes to a vote.

Decisions on the "always a vote" list below are `shared` whatever area they
seem to belong to.

### Making shared decisions
1. **Propose.** Whoever raises the decision posts a short proposal to the team:
   the problem, the options (at least two), and their recommendation.
2. **Discuss.** Each member responds from their own perspective. Message each
   other directly, challenge arguments, and back claims with evidence (passages,
   world bible entries, calculations, play scenarios, reader scenarios). One
   round of rebuttals is usually enough.
3. **Vote.** Each member casts one vote with a one-sentence reason:
   `VOTE: <option>, because <reason>`. More than half of the members decides
   (3 of 5). If no option gets that, the lead puts the options and the
   arguments to the user, who decides.
4. **Veto.** The lore-keeper may block a decision that contradicts established
   canon without a vote to change it; the audience-advocate may block one that
   puts sensitive content in front of the audience without warning or safety
   tools, or makes the work much harder to use for people with disabilities.
   The member using the veto must state what would make the decision
   acceptable. The team then revises and votes again. Vetoes apply to area
   decisions too.
5. **Record.** The lead adds the decision, the vote split and the main dissent
   to `docs/decisions.md`, then assigns the work.

The lead runs the process but does not vote. If the user has stated a
preference, it overrides any vote or area decision.

### Decisions that always need a vote
- The direction of the work item: premise, tone, genre, target audience, scope
- Changing or contradicting established canon (a retcon)
- Changes to core mechanics that other material depends on
- Content that needs a content warning, or that portrays real-world cultures,
  religions or groups

### Recording area decisions
Area decisions are recorded briefly too: one line in `docs/decisions.md` with
the area, the owner, the decision and the reason. New canon facts also go in
the world bible. That way a later overlap claim can point to what was decided.

### Working rules
- Only the writer edits the work item, and only the lore-keeper edits the world
  bible, so no two members edit the same file.
- Change your mind openly when convinced. The work matters more than winning.
- Criticise ideas, never teammates.
- Keep messages short and concrete.
