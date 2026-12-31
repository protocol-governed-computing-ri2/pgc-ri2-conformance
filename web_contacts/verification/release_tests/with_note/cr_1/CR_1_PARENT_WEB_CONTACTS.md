# CR_1 · web_contacts

## Non-authoritative

> It shows that a release migrates every record when a record gains a field, and that a release adds a record of a new kind.
>
> ## Problem statement · `web_contacts`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_contacts` | `CR_1`: a note and a phone number | The web_contacts owner | The conformance suite | Nobody: it is a trial |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Add note | The administrator keeps a line of text, which belongs to no contact | [CR_1_ADD_NOTE.md](CR_1_ADD_NOTE.md) |
>
> ---
>
> ### Q2 · What is the domain for?
>
> `Q2.1` The conformance suite keeps this test change beside web_contacts' own changes, and it is no part of them. It stands on CR_0.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.1` A contact may have a phone number. It is a personal detail, and no workflow sets it yet.
> 2. `Q6.2` Every contact registered before this change gets an empty phone number when the release takes effect.
> 3. `Q6.3` A note holds its text. Nobody changes it.
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> - `Q9.1` Setting the phone number.

## Authoritative

### Domain

```yaml
domain: web_contacts
```

### Information model

```yaml
# ---- What we keep, and how it may change ----

# The contacts subdomain keeps each contact and note.
# It holds who the registered people are, and how to reach them.
# Moat: every workflow.
Contacts subdomain:
  category: Definition
  subdomain:
    subdomain: contacts
    keeps: [contact, note]
    holds: who the registered people are, and how to reach them
  from: [Q6.3]

# We keep each contact under a contact id, which we give and which never changes.
# It is at "awaiting notice", "registered", "notice failed", "notice uncertain" or "deleted", and "deleted" is final.
# It starts at "awaiting notice", and may move from "awaiting notice" to "registered", "notice failed" or "notice uncertain"; from "notice failed" to "awaiting notice"; from "notice uncertain" to "notice failed"; from any other stage to "deleted".
# Moat: 13 of the 14 workflows.
Contact:
  category: Definition
  kept:
    record: contact
    under: contact id
    stages: [awaiting notice, registered, notice failed, notice uncertain, deleted]
    starts at: awaiting notice
    moves:
      awaiting notice: [registered, notice failed, notice uncertain]
      notice failed: [awaiting notice]
      notice uncertain: [notice failed]
      any other stage: [deleted]
    fields:
      first name: {is: a name, always there: "yes", personal: names}
      middle name: {is: a name, always there: "no", personal: names}
      last name: {is: a name, always there: "no", personal: names}
      current email: {is: an email address, always there: "yes", personal: contact details, names: a person}
      registration email: {is: an email address, always there: "yes", personal: contact details, names: a person}
      waiting email: {is: an email address, always there: "no", personal: contact details}
      web wallet: {is: yes or no, always there: "yes"}
      KYC grounds: {is: text, always there: "no", personal: identity check}
      wallet address: {is: text, always there: "no", personal: wallet link}
      phone: {is: text, always there: "no", personal: contact details}
  from: [Q6.1, Q6.2]

# We keep each note under a note id, which we give and which never changes.
# It is at "kept", and "kept" is final.
# It starts at "kept".
# Moat: Add note.
Note:
  category: Definition
  kept:
    record: note
    under: note id
    stages: [kept]
    starts at: kept
    fields:
      text: {is: text, always there: "yes"}
  from: [Q6.3]
```

### Shared rules

```yaml
```

### Where test cases start

```yaml
starts:
```
