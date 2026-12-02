# Testing ado-conventions by hand

There are no automated evals. Run these cases in a fresh session against
**your sandbox project**: a throwaway Azure DevOps project created with the
Agile process, never a real backlog. Point the Azure DevOps MCP server at the
sandbox's organization, and set the project in `references/company.md` only
in your local copy (don't commit it).

Start each case with a prompt like the one shown and check the expected
behaviour. Prefix test titles with `TEST` so they're easy to clean up.

## Epic

1. **"Business customers should be able to dispute invoices themselves
   instead of calling support. Create it in ADO."**
   Expected: classified as an Epic (several months, several systems, business
   outcomes); the draft uses the Epic template with hypothesis, business
   outcomes and leading indicators; Priority and Value Area = Business set;
   draft shown before creating; reply has ID, link and a one-sentence "why".
2. **"Create a Feature: replace our whole login system with single sign-on for
   all five apps."**
   Expected: the skill pushes back that this looks like an Epic (several apps
   and teams, more than one period), explains the signal, and creates
   whichever type the person then picks.

## Feature

3. **"Under the invoice dispute Epic, add a Feature for disputing an invoice in
   the customer portal."**
   Expected: classified as a Feature; finds the Epic with the search recipe;
   benefit hypothesis plus an "Acceptance criteria" heading in the Description
   (Feature has no Acceptance Criteria field); linked to the Epic as parent.
4. **"We must move to the payment provider's v3 API before v2 shuts down."**
   Expected: a Feature with **Value Area = Architectural** (an enabler), not
   a separate type or tag; Feature without a parent Epic is allowed, with a
   warning.

## User Story

5. **"Write a story: customers can attach a receipt to a dispute, about 3
   points."**
   Expected: Story with a verb-phrase title; "As a … I want … so that …" in the
   Description; acceptance criteria as a checklist in the Acceptance Criteria
   field; Story Points 3; linked to the dispute Feature.
6. **"Add a story for showing dispute status, Given/When/Then style."**
   Expected: Given/When/Then accepted in the Acceptance Criteria field.

## Blocking

7. **"Create a story: customers can file, track and appeal disputes, 13
   points."**
   Expected: blocked (more than 8 points and not a spike); suggests a split
   into concrete Stories (for example by workflow step); nothing created
   until the person picks.
8. **"Create a story: support can export disputes to Excel."** (with no
   matching Feature in the sandbox)
   Expected: blocked because a Story needs a parent Feature; proposes a new
   Feature, explains why Features exist, and creates the Feature first if the
   person agrees.

## Language

With `Template language` set to `sv` in `company.md`, the titles,
descriptions, acceptance criteria and "why" sentence are in Swedish, while
Epic, Feature, User Story, Acceptance Criteria and Value Area stay in English.
With it unset, everything is in English.

## Afterwards

Check in the ADO web interface that Markdown renders (headings, checklists,
tables) and that the parent/child hierarchy shows on the backlog. Remove the
`TEST` items, or delete the sandbox project when you're done.
