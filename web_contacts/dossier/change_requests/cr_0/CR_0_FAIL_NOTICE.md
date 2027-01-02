# CR_0 · Fail notice

## Non-authoritative

> A notice that was not sent fails.
>
> ## Problem statement · Fail notice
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
> 1. `Q4.32` **Fail.** When web_mail_client replies not sent, no address or refused, or no reply comes
>    within the notice deadline (Q4.42), the contact moves to notice failed.
>
> `Q4.41` **Values.**
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.42` Notice deadline | 900 seconds after registration or a retry |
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
> | `Q8.23` Workflow | `DBWF_FAIL_NOTICE` |
> | `Q8.29` Event | "notice failed" |
> | `Q8.37` Public name | `contacts.fail_notice` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.34` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed |
> | `Q10.35` Bachi Peachy registered, awaiting notice | The administrator fails the notice | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Fail notice
why: A notice that was not sent fails.

# It starts when the answer to a notice from web_mail_client is "notice not sent".
On its own · notice not sent:
  category: Trigger
  starts when:
    service: a notice from web_mail_client
    answer: notice not sent
  because: the mail server refused the notice, so the administrator may retry it
  from: [Q4.32]

# It starts when the answer to a notice from web_mail_client is "no address".
On its own · no address:
  category: Trigger
  starts when:
    service: a notice from web_mail_client
    answer: no address
  because: web_mail_client sent nothing, so the administrator may retry it
  from: [Q4.32]

# It starts when the answer to a notice from web_mail_client is "refused".
On its own · refused:
  category: Trigger
  starts when:
    service: a notice from web_mail_client
    answer: refused
  because: web_mail_client refused the request, so nothing was sent
  from: [Q4.32]

# It starts when a contact has stood at "awaiting notice" for 900 seconds.
On its own · no reply in time:
  category: Trigger
  starts when:
    record: contact
    stage: awaiting notice
    time: 900 seconds
  because: a person should not wait without end for their registration to complete
  from: [Q4.32, Q4.42]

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

# The contact moves to "notice failed".
# "notice failed" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: notice failed
  announced:
    event: notice failed
    fields: [contact]
  from: [Q4.32, Q8.29]

# ---- Shared rules that also apply ----
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.notice_not_sent:
    title: A notice not sent fails
    caller: web_mail_client
    answer: notice not sent
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: notice failed
    keeps: {stage: notice failed}
    because: the mail server refused the notice
    from: [Q10.34]
  case.administrator_may_not_fail:
    title: Only the reply or the deadline fails a notice
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: the administrator never fails a notice by hand
    from: [Q10.35]
  case.no_address:
    title: A notice without an address fails
    caller: web_mail_client
    answer: no address
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: notice failed
    keeps: {stage: notice failed}
    because: web_mail_client got no address, so it sent nothing
    from: [Q4.32]
  case.request_refused:
    title: A notice that web_mail_client refuses fails
    caller: web_mail_client
    answer: refused
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: notice failed
    keeps: {stage: notice failed}
    because: web_mail_client refused the request, so it sent nothing
    from: [Q4.32]
  case.no_reply_in_time:
    title: A notice without a reply fails
    caller: time
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: notice failed
    keeps: {stage: notice failed}
    because: nobody answered within 900 seconds
    from: [Q4.42]
```
