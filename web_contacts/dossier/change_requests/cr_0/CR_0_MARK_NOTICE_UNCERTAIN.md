# CR_0 · Mark notice uncertain

## Non-authoritative

> A lost answer leaves the notice uncertain.
>
> ## Problem statement · Mark notice uncertain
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
> 1. `Q4.33` **Uncertain.** When web_mail_client replies that the mail server's answer was lost, the
>    contact moves to notice uncertain. Nobody sends that notice again on their own.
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
> | `Q8.24` Workflow | `DBWF_MARK_NOTICE_UNCERTAIN` |
> | `Q8.30` Event | "notice uncertain" |
> | `Q8.38` Public name | `contacts.mark_notice_uncertain` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.36` Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain |
> | `Q10.46` Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Mark notice uncertain
why: A lost answer leaves the notice uncertain.

# It starts when the answer to a notice from web_mail_client is "notice uncertain".
On its own · notice uncertain:
  category: Trigger
  starts when:
    service: a notice from web_mail_client
    answer: notice uncertain
  because: the person may have the email, so nobody sends it again on their own
  from: [Q4.33]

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

# The contact moves to "notice uncertain".
# "notice uncertain" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: notice uncertain
  announced:
    event: notice uncertain
    fields: [contact]
  from: [Q4.33, Q8.30]

# ---- Shared rules that also apply ----
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.answer_lost:
    title: A lost answer leaves the notice uncertain
    caller: web_mail_client
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: notice uncertain
    keeps: {stage: notice uncertain}
    because: the person may have the email
    from: [Q10.36]
  case.administrator_may_not_mark:
    title: Only the notice's reply marks a notice uncertain
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: the administrator never marks a notice uncertain by hand
    from: [Q10.46]
```
