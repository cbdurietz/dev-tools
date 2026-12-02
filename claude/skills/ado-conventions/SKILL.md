---
name: ado-conventions
description: SAFe-style conventions for Azure DevOps (Agile process) Epics, Features and User Stories, covering definitions, how to tell them apart, sizing rules, required fields, description templates, and how to create and link them through the Azure DevOps MCP server. Use whenever someone wants to create, write, size, classify, split, link or review an ADO work item or backlog item ("is this an Epic or a Feature?", "create a Feature for…", "write a user story", "this story is too big"), including requests in Swedish, and whenever another skill needs these conventions.
---

# ADO conventions: Epic, Feature, User Story

These are the conventions for planning work in Azure DevOps with the **Agile**
process template. They are a light version of SAFe: SAFe's definitions and
templates, without its ceremony vocabulary (no ART, PI or Lean Business Case).

Many people in the organization put almost everything in as User Stories. Part
of this skill's job is to **teach** the difference, so whenever you classify,
create or review an item, say in one sentence *why* it is an Epic, a Feature or
a Story.

## Before anything else

1. Read [references/company.md](references/company.md). It holds the org,
   project, area path, sprint length, planning cadence, template language,
   custom fields and owners. A value still marked `FILL` is not set: use the
   generic default named next to it, and mention once that it isn't set.
2. Pick the template file for the configured language:
   [references/templates.sv.md](references/templates.sv.md) for `sv`,
   [references/templates.en.md](references/templates.en.md) for `en` or when
   no language is set.
3. For the MCP tool calls, read [references/ado-mcp.md](references/ado-mcp.md).

**Language rule:** these instructions are English, but everything people will
read (titles, descriptions, acceptance criteria and your one-sentence "why")
is written in the configured language. Keep ADO's type and field names and the
SAFe terms in English (Epic, Feature, User Story, Acceptance Criteria, Value
Area), because that is what the ADO interface and the training material use.

## The three levels

| | Epic | Feature | User Story |
|---|---|---|---|
| **What it is** | A large initiative that needs an investment decision, with business outcomes measured over time | A service or capability that delivers a measurable benefit to users | A small, testable piece of value from a user's point of view |
| **Time box** | More than one planning period (quarter), or several teams | Fits in one planning period, ideally one team | Fits in one sprint |
| **Size field** | Effort (recommended) | Effort (recommended) | Story Points (required) |
| **Describes value as** | Hypothesis statement + business outcomes + leading indicators | Benefit hypothesis + acceptance criteria | "As a … I want … so that …" + acceptance criteria |
| **Parent** | None | Epic (recommended) | Feature (**required**) |

Read the planning period and sprint length from `company.md`. Defaults: one
quarter, two-week sprints.

**Bugs** sit at the same level as User Stories, under a Feature, and follow the
Story rules for parent and Area Path. **Tasks** belong to the team that does
the work and are out of scope here.

**Enablers** (technical work such as architecture, infrastructure,
compliance, or research that business work depends on) use the same three
types with **Value Area = Architectural**. All other items use Value Area =
Business. Don't create separate enabler types or tags.

## Epic, Feature or Story? The decision guide

Ask these in order, and stop at the first yes:

1. **Can one team deliver it within one sprint, and can a user (or a test)
   tell that it works?** → **User Story.**
2. **Can it be delivered within one planning period, ideally by one team, and
   can you state one benefit that will be measurable once it ships?** →
   **Feature.**
3. **Otherwise** (it spans several periods or teams, needs an investment
   decision, or has several separate benefits) → **Epic.**

Signals that the type is wrong:

- **Too big for a Story:** more than 8 points, several user roles, "and" in the
  title, more than about seven acceptance criteria, or needs work from several
  teams. Split it (see *Splitting stories*) or make it a Feature.
- **Too small for a Feature:** it would only ever have one Story, or its
  benefit hypothesis just repeats the Story. Make it a Story under an existing
  Feature.
- **Too big for a Feature:** it needs more than one planning period, several
  teams, or has several separate benefit hypotheses. Make it an Epic and split
  the Features out.
- **Too small for an Epic:** it would contain only one Feature. Make it a
  Feature.

When someone asks for a specific type and the signals disagree, say so, explain
which signal you saw, suggest the type you think fits, and let them decide.

**Worked example.** "Business customers should be able to dispute invoices
themselves instead of calling support."

- That is several months of work across the customer portal and the billing
  system, with business outcomes (fewer calls, shorter lead time): an **Epic**.
- "Dispute an invoice in the customer portal" can ship within a quarter by the
  portal team, with one measurable benefit: a **Feature** under that Epic.
- "Customer can attach a receipt to a dispute" fits in one sprint and can be
  tested: a **User Story** under that Feature.

## Field rules

**Required** fields block creation: don't create the item, ask for what is
missing. **Recommended** fields only give a warning: create the item and list
what was left out.

| Field (reference name) | Epic | Feature | User Story |
|---|---|---|---|
| Title (`System.Title`) | required | required | required |
| Description (`System.Description`) | required | required | required |
| Acceptance Criteria (`Microsoft.VSTS.Common.AcceptanceCriteria`) | n/a | required, as a section in Description | required, in its own field |
| Area Path (`System.AreaPath`) | required | required | required |
| Value Area (`Microsoft.VSTS.Common.ValueArea`) | required | required | required |
| Priority (`Microsoft.VSTS.Common.Priority`) | required | recommended | recommended |
| Story Points (`Microsoft.VSTS.Scheduling.StoryPoints`) | | | required |
| Parent link | | recommended (Epic) | required (Feature) |
| Target Date (`Microsoft.VSTS.Scheduling.TargetDate`) | recommended | recommended | |
| Effort (`Microsoft.VSTS.Scheduling.Effort`) | recommended | recommended | |
| Business Value (`Microsoft.VSTS.Common.BusinessValue`) | recommended | recommended | |
| Tags (`System.Tags`) | recommended | | |
| Iteration Path (`System.IterationPath`) | leave at the project root | leave at the project root | recommended |

Notes:

- The Agile process's Feature type has **no Acceptance Criteria field**. Put
  Feature acceptance criteria under their own heading in the Description, as
  the Feature template does.
- Always set Value Area and Priority explicitly, even where ADO has a default.
  Priority is 2 unless the person gives a reason for 1 (a hard deadline, or
  something broken that blocks work) or says it can wait (3).
- Target Date must be a concrete date. When the person names a vague deadline
  ("by the annual closing in February"), propose a specific date as your
  recommended answer and let them confirm it.
- Add the custom or extra fields that `company.md` lists, with the same
  required or recommended status it gives them.
- Area Path defaults to the root in `company.md`. Ask when the item clearly
  belongs to a specific team's area.

### Titles

- **Epic and Feature:** a short noun phrase naming the outcome, such as
  "Self-service invoice disputes". No "As a…", no ticket jargon.
- **User Story:** a short phrase saying what the user can do, such as
  "Customer can attach a receipt to a dispute". The full "As a … I want … so
  that …" sentence goes in the Description.

### Acceptance criteria

Default to a checklist of short, testable statements (`- [ ] …`). Accept
Given/When/Then when a team prefers it; don't require it. Each criterion must
be something a tester can check as true or false.

## Sizing

- **Story Points** use the Fibonacci scale: 1, 2, 3, 5, 8, 13.
- **More than 8 points blocks creation.** Suggest a split (below) instead.
- **Exception:** Stories tagged `idea-to-backlog` (created from a business
  interview by the idea-to-backlog skill) may be created without Story Points.
  The team estimates them at refinement. When reviewing, flag one that is
  still unestimated once it's in a sprint.
- **13 is allowed only on a spike** (a time-boxed investigation whose result
  is knowledge, not shippable function). Start the title with "Spike:", add
  the tag `spike`, and warn that a 13 is a risk.
- **Features and Epics** are sized by the time box in the table above, with
  Effort as an optional estimate.
- **WSJF** (optional prioritization aid): (Business Value + Time Criticality +
  risk reduction) ÷ Effort. Business Value, Time Criticality and Effort are
  built-in fields on Epic and Feature. Risk reduction has no built-in field,
  so use WSJF only when `company.md` says how the company records it.

### Splitting stories

Offer one or two of these splits, with concrete Story titles:

- **Workflow steps:** one Story per step a user goes through.
- **Business rules:** the simple rule first, the exceptions as later Stories.
- **Data variations:** one data type, format or channel at a time.
- **Happy path vs. edge cases:** the main flow first, error handling after.
- **Spike first:** when the size is uncertain, a small spike to learn, then
  the real Stories.

## Creating items

1. **Classify** using the decision guide, unless the type was given and the
   signals agree.
2. **Find the parent.** A Story needs a parent Feature. Search for existing
   Features with the *Search recipe* in `ado-mcp.md`. If none fits, propose a
   new Feature and create it first, because a missing Feature is a good
   moment to teach why Features exist. A Feature should get a parent Epic when
   one fits. If none does, create the Feature on its own and mention it.
3. **Draft** every field from the template, in the configured language.
4. **Check** the field rules: list the required fields that are missing (and
   stop) and the recommended ones that are missing (and warn).
5. **Show the draft** and create only after the person confirms. Creating an
   item writes to a shared backlog that other people see.
6. **Create top-down**: Epic, then Features, then Stories. Link each child to
   its parent right after creating it.
7. **Reply** with each item's ID, link, type and parent, plus one sentence on
   why it is that type.

Defaults when creating: state **New**, **unassigned** unless the person names
someone, Epics and Features at the project root iteration with a Target Date
instead, Stories in the iteration the person names, or the project root
iteration if they name none.

## Reviewing existing items

When asked to review or tidy items, check them against the decision guide,
field rules and sizing. For each problem, name the rule and suggest the fix.
Existing Stories without a parent Feature get a **warning**, never a block:
suggest a Feature they could go under. Change items only when asked.

Bulk restructuring of an existing backlog (grouping many orphan Stories into
Features) is out of scope for this skill.
