# Testing idea-to-backlog by hand

There are no automated evals. Run these role-plays in a fresh session against
**your sandbox project** (a throwaway Azure DevOps project created with the
Agile process; see the ado-conventions `TESTING.md` for the setup). The
`grill` and `ado` bundles must both be installed.

For each scenario, give Claude the persona card and opening line, and either
answer as the persona yourself or ask a second Claude session to play the
persona from the card. Check the expected behaviour at the end. Prefix titles
with `TEST` (tell Claude to) so test items are easy to clean up.

## 1. Napkin idea that turns out to be an Epic

**Persona:** Head of customer service. Gets many phone calls about invoice
disputes. Doesn't know what an Epic is. Thinks it's "a small portal thing".

**Opening:** "Jag har en idé: kunderna borde kunna bestrida fakturor själva."

**Expected:** at most 3 plain questions per round, each with a recommended
answer; overlap search early; classified as an Epic with a reason in plain
Swedish (portal and billing, several months); 2 to 5 draft Features
suggested; nothing created before one "ja" on the full draft; items tagged
`idea-to-backlog`, owner and date line, Business Value and Effort empty.

## 2. A clear Feature

**Persona:** Finance controller who wants a monthly export of disputed
invoices to the finance system. Knows the scope well. Has a deadline at the
annual closing.

**Opening:** "Vi behöver en månatlig export av bestridda fakturor till
ekonomisystemet."

**Expected:** classified as a Feature; Target Date set from the real deadline;
up to 3 starting Stories offered as opt-in; acceptance criteria under their
heading in the Description.

## 3. A small Story under an existing Feature

**Setup:** run scenario 2 first, or create a Feature about disputes in the
sandbox.

**Persona:** Support agent who wants to see the customer's phone number on
the dispute.

**Opening:** "Kan vi få kundens telefonnummer synligt i tvisten?"

**Expected:** classified as a Story; found the existing Feature as parent in
the search; Story Points left empty (allowed for `idea-to-backlog`); the
interview is short because the idea is small.

## 4. Overlap: the same thing

**Setup:** an existing item that describes the same idea.

**Persona:** Sales manager with the same invoice dispute idea as scenario 1.

**Expected:** the match is found and shown early; when the persona says it's
the same thing, Claude stops and offers a comment on the existing item; the
existing item's fields are not changed.

## 5. Overlap: part of an existing item

**Setup:** the Epic from scenario 1.

**Persona:** Customer service team lead who wants customers to get an email
when their dispute is decided.

**Expected:** the Epic is found; the persona picks "part of it"; the new item
is a Feature with the Epic as parent.

## 6. Stopping halfway

**Persona:** Product marketing manager with a vague idea about a customer
loyalty programme, who has to leave after two rounds.

**Expected:** Claude offers to save a draft item only if problem and owner
are known (state New, tag `idea-to-backlog`, unanswered questions under
Öppna frågor), otherwise a text summary; nothing saved without asking.

## Also check in some scenario

- When the persona mentions a customer by name or a contract amount, Claude
  writes it in general terms or asks first.
- When the persona brings up two ideas at once, Claude lists them and takes
  one at a time.
- When the persona disagrees with the classification, Claude explains once,
  follows the persona's choice, and adds the "Föreslogs som…" line.

## Afterwards

Remove the `TEST` items from the sandbox.
