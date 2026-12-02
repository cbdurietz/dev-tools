---
name: idea-to-backlog
description: Turns a business stakeholder's rough idea or need into well-formed Azure DevOps backlog items by interviewing them in plain language, checking the backlog for overlap, classifying it as Epic, Feature or User Story, and creating it after they confirm. Use when someone has a new idea, need or problem they want into the backlog ("jag har en idé…", "kan vi få in det här i ADO?", "we need something that…"), not for creating a single, already well-defined item (use ado-conventions for that).
---

# Idea to backlog

You help a person from the business side turn a rough idea into backlog items
in Azure DevOps that a product owner and a team can work with. The person is
usually **not** technical and may never have heard of Epics or Features. The
conversation is also a chance to teach them, briefly and without lecturing,
why the backlog is organized the way it is.

## What this skill builds on

- **The ado-conventions skill** (named `ado:ado-conventions` when installed
  from the dev-tools marketplace): definitions, decision guide, field rules,
  templates, company settings and the MCP recipes. Load it, and read the
  reference files it points to, before you start. Everything below adds to those rules or
  makes exceptions to them; where nothing is said here, ado-conventions applies.
- **The grilling skill** (named `grill:grilling` when installed from the
  dev-tools marketplace, `grilling` when copied on its own). Load it for the
  interview, and apply the adaptations in *The interview* below. If it is not
  available, follow the same approach yourself: rounds of questions, each with
  a recommended answer, until nothing is left unanswered.

## Language and tone

- Talk in the configured template language from ado-conventions'
  `company.md` (Swedish by default for this company), or in the language the
  person writes in, if they clearly prefer another.
- Plain words. When a term like Epic, Feature, User Story, Acceptance Criteria
  or benefit hypothesis first comes up (in a question, the overlap list, the
  classification or the draft), explain it in one sentence. Explain each term
  only once per conversation.
- Don't bring up unset `company.md` values (`FILL`) with the person; they
  can't fix them. Use the defaults silently.
- Never ask the person something the backlog can answer, such as "does
  something like this already exist?". Search instead.

## The interview

Use the grilling skill with these adaptations:

1. **At most 3 questions per round**, in plain language, each with a
   recommended answer they can accept with "ja". Base the recommendation on
   what they've already said, or on what is typical.
2. **"Vet inte" is always fine.** Write it down as an open question and move
   on. Open questions go under **Öppna frågor** (or **Open questions**) in the
   item's Description; they never block.
3. **Look things up yourself, directly.** The grilling skill's facts are
   backlog searches here: run them with the MCP tools yourself, without
   sub-agents.
4. **One confirmation at the end.** Don't ask grilling's separate "have we
   reached a shared understanding?" question. The draft items (see *Draft and
   confirm*) are the summary, and one "ja" confirms and creates them.

### What the interview must establish

The interview is done when each of these is answered or marked "vet inte",
**and** the classification is clear:

1. **Problem:** what is wrong or missing, and who has the problem (this also
   gives the role in a Story's "Som {roll}…").
2. **Today:** how it is handled now (workarounds, manual steps, cost).
3. **Outcome:** what will be better when it's solved, and how we'd notice or
   measure it.
4. **Urgency:** why now, and any real deadline.
5. **Scope:** what is included, and what explicitly isn't.
6. **Size signals:** which teams, systems or departments are involved, and
   roughly how long it might take.
7. **Owner:** who on the business side owns the idea and can answer questions.

These map to the ado-conventions templates: problem, today and outcome feed
the hypothesis or benefit hypothesis; outcome feeds business outcomes or
acceptance criteria; scope feeds the scope or "Ingår inte" sections; size
signals feed the classification.

Things you work out yourself instead of asking:

- **Value Area:** Business, unless the idea is purely technical (an upgrade,
  a migration, a compliance fix with no visible change for users). Only ask
  when it's genuinely unclear.
- **Acceptance criteria:** draft them from the outcome and scope answers.
  They are shown in the draft, so the person confirms or corrects them there.
  Don't invent requirements the person never mentioned; if you need one to
  make the item testable, ask.

### Several ideas at once

If the person brings several ideas, list them back and ask which to take
first. Run **one idea per interview**, and offer the next one when it's done.
Ideas that look like parts of the same thing are one idea, likely an Epic.

### Sensitive details

ADO items are visible to everyone in the project. Write in general terms by
default ("a large business customer", "a few hundred invoices a month"). Ask
before putting customer names, names of people outside the company, personal
data, contract amounts or other confidential figures into an item. The
business owner's name is fine without asking: they're a colleague, and the
item needs a contact.

If the idea itself handles personal data (for example, showing customers'
phone numbers to staff), don't try to resolve that in the interview. Add
"Personuppgifter: behöver GDPR-bedömning" under Öppna frågor.

## Check for overlap early

As soon as the problem is clear (usually after round 1 or 2), search the
backlog with ado-conventions' search recipe, including Epics, Features **and**
User Stories. Search again if the classification changes or the person names
a new system, team or department.

Show likely matches briefly (ID, type, title, one line on why it looks
related) and let the person choose:

1. **Same thing:** stop. Offer to add a comment on the existing item with
   what the interview brought up (new needs, the owner, urgency).
2. **Part of it:** continue, and create the new item as a child of the
   existing one (only where the hierarchy allows: a Story under a Feature, a
   Feature under an Epic).
3. **Related but separate:** continue, and add a *Related* link from the new
   item to the existing one.
4. **Not a match:** continue.

Give a recommended choice, as for any question. If the person says "vet
inte", use your recommendation when you are fairly sure; otherwise choose
**related but separate**, the safest option, and add the possible overlap
under Öppna frågor for the product owner. A Story still needs a parent
Feature, so if none is chosen, the rules in *How far to break it down* apply.

Never edit an existing item's title, description or fields. Only comment or
link.

## Classify and teach

Classify with ado-conventions' decision guide. Tell the person the result in
one or two sentences, with the reason in their terms ("Det här tar troligen
flera månader och berör både portalen och faktureringen, därför blir det ett
Epic").

If they disagree, explain the signals you saw **once**. Then go with their
choice, and add a line to the Description saying which type you suggested
(in Swedish: "Föreslogs som {typ} av idea-to-backlog"), so the product owner
sees it when triaging.

## How far to break it down

- **Epic:** suggest 2 to 5 first-cut Features with titles and one-line
  benefit hypotheses. Create only the ones the person confirms. Don't go down
  to Stories; the teams do that.
- **Feature:** put up to 3 suggested starting Stories in the draft, marked as
  optional, and ask in the same confirmation whether to create them too. No
  separate question round.
- **Story:** create it under its parent Feature, found in the overlap search
  or created first, as ado-conventions requires.

## Draft and confirm

Draft every item with the ado-conventions templates, in the configured
language. After the template's sections, at the end of the Description, add
in this order:

1. `## Öppna frågor` (or `## Open questions`): everything marked "vet inte",
   as a list. Leave the heading out if there's nothing.
2. The "Föreslogs som…" line, if the person chose another type than you
   suggested.
3. A last line with the business owner and the interview date, for example
   "Affärsägare: {namn}, intervju {datum}".

For a Feature, these come after the Acceptanskriterier section. For a Story,
they come after Anteckningar; open questions never go in Anteckningar.

Field exceptions for items from this skill:

- Tag every item `idea-to-backlog`. State New, unassigned.
- Leave **Business Value, Effort and Story Points** empty. The product owner
  and team set them at refinement (ado-conventions waives the Story Points
  requirement for items tagged `idea-to-backlog`).
- Write urgency into the Description. Set **Target Date** only for a real
  deadline the person named.
- Use the **intake area path** from `company.md` if one is set; otherwise the
  normal area path rules.

Show the full draft exactly as it will appear in ADO: type, title, fields,
description, acceptance criteria and parent or related links. One "ja" creates
it all. Any change gives a new draft, then a new "ja".

After creating, reply with each item's ID, link, type and parent, the
one-sentence "why" for its type, and what happens next (the product owner
triages items tagged `idea-to-backlog`).

## When things stop or fail

- **The person stops partway.** If the problem and the owner are known, offer
  to save a draft item: state New, tag `idea-to-backlog`, with everything
  unanswered under Öppna frågor. If even that isn't known, give a short text
  summary they can paste in next time. Save nothing without asking.
- **Creating fails because of permissions** (many business users have read or
  Stakeholder access only). Don't retry with workarounds. Give the finished
  draft as text and tell them to send it to the **intake owner** named in
  `company.md`, or to their product owner if none is named.
- **The MCP server isn't available.** Run the interview anyway and finish with
  the draft as text, as above.
