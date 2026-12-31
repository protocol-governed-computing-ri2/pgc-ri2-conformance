# CR_0 · List contacts

## Non-authoritative

> The administrator sees who is registered, and finds the contact to view or forget.
>
> ## Problem statement · List contacts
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
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.20` List | The administrator | The service shows the contacts at the stage the administrator gives, or every contact when they give none: at most 100, in the order they registered, each with the fields a view shows. It announces "contacts listed" | See Q4.24 |
>
> 1. `Q4.38` **List** shows contacts at every stage but deleted.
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
> | `Q8.3` Workflow | `DBWF_LIST_CONTACTS` |
> | `Q8.9` Event | "contacts listed" |
> | `Q8.18` Public name | `contacts.list` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.15` Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | Both contacts |
> | `Q10.16` Bachi Peachy registered | Bachi Peachy lists contacts | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List contacts
why: The administrator sees who is registered, and finds the contact to view or forget.

# The contacts administrator may list contacts for anyone.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: list contacts
    for: anyone
  because: only the administrator sees every contact
  from: [Q3.2, Q4.20]

# The contacts administrator may learn the names and contact details of any contact.
Who may learn · contacts administrator:
  category: Grant
  may learn:
    who: the contacts administrator
    what: [names, contact details]
    of: any contact
  because: the administrator finds the contact to view, help or forget
  from: [Q4.20, Q6.34]

They give:
  stage: {is: text, if left out: nothing, means: "the stage to list, or nothing for every stage"}

# "contacts listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: contacts listed
  from: [Q4.20, Q8.9]

# They see the contact card of each contact, at any stage but "deleted", narrowed by the stage they give, the oldest first.
They see:
  category: Response
  sees:
    card: contact card
    of each: contact
    any stage but: [deleted]
    narrowed by: [stage]
    order: the oldest first
  from: [Q4.20, Q4.38]

# ---- Shared rules that also apply ----
# Contact card: The contact card shows: first name, middle name, last name, current email, waiting email, registration email, web wallet, stage.
# Longest list: A list must never show more than 100 contacts.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.administrator_lists:
    title: The administrator lists contacts
    caller: Bhash Ganti
    as: the contacts administrator
    start: two contacts
    request: {}
    then: contacts listed
    learns: [the contact of register_contact/case.wants_wallet, the contact of register_contact/case.wallet_left_out]
    because: with no stage given, the list holds every contact
    from: [Q10.15]
  case.person_may_not_list:
    title: A person may not list contacts
    caller: Bachi Peachy
    start: one contact
    request: {}
    refused by: no grant
    because: only the administrator lists contacts
    from: [Q10.16]
  case.one_stage:
    title: The administrator lists contacts at one stage
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, register_contact/case.wallet_left_out, complete_registration/case.notice_sent]
    request: {stage: awaiting notice}
    then: contacts listed
    learns: [the contact of register_contact/case.wallet_left_out]
    because: Bachi Peachy is registered, and only Gomer awaits a notice
    from: [Q4.20]
  case.waiting_address_shown:
    title: The list shows an address that waits
    caller: Bhash Ganti
    as: the contacts administrator
    start: new address waits
    request: {}
    then: contacts listed
    learns: [the contact of register_contact/case.wants_wallet]
    because: the list shows the fields that a view shows
    from: [Q4.19, Q4.20]
```
