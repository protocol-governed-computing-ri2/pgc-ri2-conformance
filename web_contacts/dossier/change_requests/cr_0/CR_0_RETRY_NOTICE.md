# CR_0 · Retry notice

## Non-authoritative

> The administrator retries a failed notice.
>
> ## Problem statement · Retry notice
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
> 1. `Q4.34` **Retry.** The contacts administrator retries a failed notice. The contact moves back to
>    awaiting notice, and web_contacts asks for a new notice.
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
> | `Q8.25` Workflow | `DBWF_RETRY_NOTICE` |
> | `Q8.31` Event | "notice retried" |
> | `Q8.39` Public name | `contacts.retry_notice` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.37` Bachi Peachy's notice failed | The administrator retries it | Awaiting notice again; a new notice request |
> | `Q10.38` Bachi Peachy's notice failed | Bachi Peachy retries it | Refused: "Not authorized." |
> | `Q10.39` Bachi Peachy registered, awaiting notice | The administrator retries the notice | Refused: "Only a failed notice is retried." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Retry notice
why: The administrator retries a failed notice.

# The contacts administrator may retry a notice for anyone, themselves included.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: retry a notice
    for: anyone, themselves included
  because: a retry decides nothing about the person, so the administrator may retry their own notice too
  from: [Q3.10, Q4.34]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# The contact must be at "notice failed".
We check · notice failed:
  category: Guard
  must be at:
    record: contact
    stages: [notice failed]
  otherwise: "Only a failed notice is retried."
  from: [Q4.34, Q10.39]

# The contact moves to "awaiting notice".
# "notice retried" is announced, with the contact.
# A notice from web_mail_client is asked for, with the reference.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: awaiting notice
  announced:
    event: notice retried
    fields: [contact]
  asked:
    service: a notice from web_mail_client
    fields: [reference]
  from: [Q4.34, Q8.31]

# They see "The notice is on its way again."
They see:
  category: Response
  says:
    words: "The notice is on its way again."

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Reference: A reference stands for one contact. Each other domain gets its own, and only we can tell which contact it names.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.administrator_retries:
    title: The administrator retries a failed notice
    caller: Bhash Ganti
    as: the contacts administrator
    start: notice failed
    request: {contact: bachi.peachy@omnibachi.org}
    then: notice retried
    keeps: {stage: awaiting notice}
    because: a failed notice may be sent again
    from: [Q10.37]
  case.person_may_not_retry:
    title: Only the administrator retries a notice
    caller: Bachi Peachy
    start: notice failed
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: only the administrator retries a notice
    from: [Q10.38]
  case.pending_not_retried:
    title: A pending notice is not retried
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: We check · notice failed
    because: only a failed notice is retried
    from: [Q10.39]
```
