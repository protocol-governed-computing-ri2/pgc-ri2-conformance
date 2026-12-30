# CR_1 · web_contacts, with a note and a phone number

## Non-authoritative

> The conformance suite keeps this test change beside web_contacts' own changes, and it is no part of them. It stands on CR_0.
> It shows that a release migrates every record when a record gains a field, and that a release adds a record of a new kind.
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Add note | The administrator keeps a line of text, which belongs to no contact | [CR_1_ADD_NOTE.md](CR_1_ADD_NOTE.md) |
>
> 1. `Q6.1` A contact may have a phone number. It is a personal detail, and no workflow sets it yet.
> 2. `Q6.2` Every contact registered before this change gets an empty phone number when the release takes effect.
> 3. `Q6.3` A note holds its text. Nobody changes it.

## Authoritative

### Shared rules

```yaml
domain: web_contacts

# ---- What words mean, what we keep, and who is who ----

# We keep each contact under a contact id, which we give and which never changes.
# It is at "awaiting notice", "registered", "notice failed", "notice uncertain" or "deleted", and "deleted" is final.
# Moat: 13 of the 14 workflows.
Contact:
  category: Definition
  kept:
    record: contact
    under: contact id
    stages: [awaiting notice, registered, notice failed, notice uncertain, deleted]
    final: [deleted]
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
# Moat: Add note.
Note:
  category: Definition
  kept:
    record: note
    under: note id
    stages: [kept]
    final: [kept]
    fields:
      text: {is: text, always there: "yes"}
  from: [Q6.3]
```

### Where test cases start

```yaml
starts:
```
