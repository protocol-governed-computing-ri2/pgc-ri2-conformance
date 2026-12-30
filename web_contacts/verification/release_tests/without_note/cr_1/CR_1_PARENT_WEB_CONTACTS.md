# CR_1 · web_contacts, with a phone number and no note

## Non-authoritative

> The conformance suite keeps this test change beside web_contacts' own changes, and it is no part of them. It stands on CR_0.
> A release that follows the one with a note then retires the note, and it holds back while one remains.
>
> 1. `Q6.1` A contact may have a phone number. It is a personal detail, and no workflow sets it yet.
> 2. `Q6.2` Every contact registered before this change gets an empty phone number when the release takes effect.

## Authoritative

### Shared rules

```yaml
domain: web_contacts

# ---- What words mean, what we keep, and who is who ----

# We keep each contact under a contact id, which we give and which never changes.
# It is at "awaiting notice", "registered", "notice failed", "notice uncertain" or "deleted", and "deleted" is final.
# Moat: every workflow.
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
```

### Where test cases start

```yaml
starts:
```
