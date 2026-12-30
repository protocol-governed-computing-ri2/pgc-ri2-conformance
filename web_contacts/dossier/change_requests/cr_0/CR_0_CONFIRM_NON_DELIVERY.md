# CR_0 · Confirm non-delivery

## Non-authoritative

> An uncertain notice may be confirmed lost.
>
> ## Problem statement · Confirm non-delivery
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.35` **Confirm non-delivery.** For an uncertain notice, the contacts administrator confirms
>    that the person got no email. The contact moves to notice failed, and may then be retried.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> None of its own.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.26` Workflow | `DBWF_CONFIRM_NON_DELIVERY` |
> | `Q8.32` Event | "non delivery confirmed" |
> | `Q8.40` Public name | `contacts.confirm_non_delivery` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.40` Bachi Peachy's notice uncertain | The administrator confirms non-delivery | Notice failed |
> | `Q10.41` Bachi Peachy's notice uncertain | Bachi Peachy confirms non-delivery | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Confirm non-delivery
why: An uncertain notice may be confirmed lost.

# The contacts administrator may confirm non-delivery for anyone, themselves included.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: confirm non-delivery
    for: anyone, themselves included
  because: the administrator checked with the person, and this decides nothing about them
  from: [Q3.10, Q4.35]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# The contact must be at "notice uncertain".
We check · notice uncertain:
  category: Guard
  must be at:
    record: contact
    stages: [notice uncertain]
  otherwise: "Only an uncertain notice is confirmed as lost."
  question: >-
    What does the administrator read when the notice is not uncertain? No answer says so. The words above are a
    proposal.
  from: [Q4.35]

# The contact moves to "notice failed".
# "non delivery confirmed" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: notice failed
  announced:
    event: non delivery confirmed
    fields: [contact]
  from: [Q4.35, Q8.32]

# The answer is "non delivery confirmed".
They see:
  category: Response
  answers:
    words: "non delivery confirmed"
  from: [Q4.35]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# With every workflow: Registration email never changes · Nothing personal in an announcement · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.administrator_confirms:
    title: The administrator confirms an uncertain notice never arrived
    caller: Bhash Ganti
    as: the contacts administrator
    start: notice uncertain
    request: {contact: bachi.peachy@omnibachi.org}
    then: non delivery confirmed
    keeps: {stage: notice failed}
    because: the administrator checked with the person
    from: [Q10.40]
  case.person_may_not_confirm:
    title: Only the administrator confirms non-delivery
    caller: Bachi Peachy
    start: notice uncertain
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: only the administrator confirms non-delivery
    from: [Q10.41]
  case.pending_not_confirmed:
    title: A pending notice is not confirmed as lost
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: We check · notice uncertain
    because: the answer about the notice may still come
    from: [Q4.35]
```
