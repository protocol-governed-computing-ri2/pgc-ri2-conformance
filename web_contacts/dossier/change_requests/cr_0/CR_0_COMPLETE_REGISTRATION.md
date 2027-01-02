# CR_0 · Complete registration

## Non-authoritative

> A sent notice completes the registration.
>
> ## Problem statement · Complete registration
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
> 1. `Q4.31` **Complete.** When web_mail_client replies that the notice was sent, the contact moves to
>    registered, and web_contacts announces "registration completed".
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
> | `Q8.22` Workflow | `DBWF_COMPLETE_REGISTRATION` |
> | `Q8.28` Event | "registration completed" |
> | `Q8.36` Public name | `contacts.complete_registration` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.31` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
> | `Q10.32` Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
> | `Q10.33` Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Complete registration
why: A sent notice completes the registration.

# It starts when the answer to a notice from web_mail_client is "notice sent".
On its own · notice sent:
  category: Trigger
  starts when:
    service: a notice from web_mail_client
    answer: notice sent
  because: a person is registered once the notice reaches them
  from: [Q4.31]

They give:
  contact: {is: a contact, if left out: we refuse}

# The contact must be at "awaiting notice".
We check · awaiting notice:
  category: Guard
  must be at:
    record: contact
    stages: [awaiting notice]
  otherwise: "A late reply changes nothing."
  from: [Q4.36, Q4.45]

# The contact moves to "registered".
# "registration completed" is announced, with the contact and the web wallet.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: registered
  announced:
    event: registration completed
    fields: [contact, web wallet]
  from: [Q4.31, Q7.8, Q8.28]

# ---- Shared rules that also apply ----
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.notice_sent:
    title: A sent notice completes the registration
    caller: web_mail_client
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: registration completed
    keeps: {stage: registered}
    because: the notice reached the person
    from: [Q10.31]
  case.gomer_notice_sent:
    title: Gomer's notice completes his registration
    caller: web_mail_client
    after: [register_contact/case.wallet_left_out]
    request: {contact: the contact of register_contact/case.wallet_left_out}
    then: registration completed
    keeps: {stage: registered}
    because: the notice reached the person
    from: [Q10.32]
  case.person_may_not_complete:
    title: Only the notice's reply completes a registration
    caller: Bachi Peachy
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: only web_mail_client's reply completes a registration
    from: [Q10.33]
```
