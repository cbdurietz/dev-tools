# Templates (English)

Replace every `{placeholder}`, and delete optional sections that stay empty.
Send Description and Acceptance Criteria as Markdown. Don't use raw `<` or `>`
in the text (see `ado-mcp.md`).

## Epic

**Title:** short outcome noun phrase.

**Description:**

```markdown
## Hypothesis

For {customers} who {need}, {the solution} is a {what it is} that {value it
gives}. Unlike {how it's done today}, our solution {key difference}.

## Business outcomes

- {measurable outcome the investment should produce}

## Leading indicators

- {early signal that we're on track}

## Scope

**In scope:** {what's included}

**Out of scope:** {what's explicitly not included}

## Non-functional requirements (optional)

- {performance, security, accessibility, compliance}
```

### Example

**Title:** Self-service invoice disputes

```markdown
## Hypothesis

For business customers who want to dispute an invoice, self-service disputes
is a feature of the customer portal that gives them an answer faster. Unlike
today, where disputes go through phone and email to support, our solution lets
the customer file and follow the dispute themselves.

## Business outcomes

- 40 % fewer support calls about invoices within a year
- Disputes resolved in under 5 working days on average

## Leading indicators

- Share of disputes filed in the portal instead of by phone
- Number of disputes that needed a follow-up question

## Scope

**In scope:** filing, attachments, status tracking, support's handling view.

**Out of scope:** automatic credit notes, private customers.
```

## Feature

**Title:** short outcome noun phrase.

**Description:**

```markdown
## Benefit hypothesis

We believe {outcome} will be achieved if {users} achieve {result} with {this
feature}.

## Description

{what the feature does, in a few sentences}

## Out of scope (optional)

- {what's explicitly not included}

## Acceptance criteria

- [ ] {testable statement}
- [ ] {testable statement}
```

### Example

**Title:** Dispute an invoice in the customer portal

```markdown
## Benefit hypothesis

We believe shorter dispute lead times will be achieved if business customers
can file a dispute themselves in the portal.

## Description

A logged-in business customer picks an invoice, gives a reason and can attach
files. Support sees the dispute in their queue and replies in the portal.

## Acceptance criteria

- [ ] The customer can pick an invoice and give a reason
- [ ] The dispute shows up in support's queue within one minute
- [ ] The customer can follow the dispute's status in the portal
```

### Example: enabler (Value Area = Architectural)

**Title:** Move invoice lookups to the payment provider's v3 API

```markdown
## Benefit hypothesis

We believe the portal can show invoice status reliably if invoice lookups use
the payment provider's v3 API before v2 is shut down in the autumn.

## Description

Replace all v2 calls in the billing integration with v3 and remove the v2
client.

## Acceptance criteria

- [ ] No calls to the v2 API remain in production logs for one week
- [ ] Invoice lookups take under 1 second at the 95th percentile
```

## User Story

**Title:** short phrase saying what the user can do.

**Description:**

```markdown
As a {role} I want {capability} so that {benefit}.

## Out of scope (optional)

- {what's explicitly not included}

## Notes (optional)

{context, links}
```

**Acceptance Criteria** (its own field):

```markdown
- [ ] {testable statement}
- [ ] {testable statement}
```

### Example

**Title:** Customer can attach a receipt to a dispute

**Description:**

```markdown
As a **business customer** I want to attach a receipt to my dispute so that
support can decide it without asking me for more information.
```

**Acceptance Criteria:**

```markdown
- [ ] PDF and JPG files can be attached
- [ ] Each file can be at most 10 MB, and a larger file gives a clear message
- [ ] Support can open the attachment from the dispute
```
