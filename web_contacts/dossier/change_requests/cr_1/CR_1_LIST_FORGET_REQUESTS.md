# CR_1 · List forget requests

## Non-authoritative

> The administrator sees which members still owe an answer.
>
> ## Problem statement · List forget requests
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> None of its own.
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
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.25` Bachi Peachy forgotten | The administrator lists the forget requests | Forget requests listed |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List forget requests
why: The administrator sees which members still owe an answer.

# The contacts administrator may list forget requests.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: list forget requests
  because: only the contacts administrator answers for a missing reply
  from: [Q3.5, Q4.28]

They give:
  member: {is: text, if left out: nothing, means: "the member whose requests to list, or nothing for every member"}

# "forget requests listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: forget requests listed
  from: [Q8.25]

# They see the forget request card of each forget request, at "asked" or "overdue", narrowed by the member they give, the oldest first.
They see:
  category: Response
  sees:
    card: forget request card
    of each: forget request
    stages: [asked, overdue]
    narrowed by: [member]
    order: the oldest first
  from: [Q4.28]

# ---- Shared rules that also apply ----
# Forget request card: The forget request card shows: contact, member, stage.
# Longest list of forget requests: A list must never show more than 100 forget requests.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.administrator_lists:
    title: The administrator lists the requests that wait
    caller: Bhash Ganti
    as: the contacts administrator
    start: forgotten
    request: {}
    then: forget requests listed
    learns: [{member: web_shop, stage: asked}, {member: web_wallet, stage: asked}]
    because: both members still owe an answer
    from: [Q10.25]
  case.person_may_not_list:
    title: A person may not list the requests
    caller: Bachi Peachy
    start: forgotten
    request: {}
    refused by: no grant
    because: only the contacts administrator sees them
    from: [Q4.28]
  case.overdue_shown:
    title: An overdue request still waits
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets, ask_web_wallet_to_forget/case.asks_again, mark_forget_request_overdue/case.marks]
    request: {member: web_wallet}
    then: forget requests listed
    learns: [{member: web_wallet, stage: asked}, {member: web_wallet, stage: overdue}]
    because: the member has not answered yet
    from: [Q4.27, Q4.28]
  case.one_member:
    title: The administrator lists the requests of one member
    caller: Bhash Ganti
    as: the contacts administrator
    start: forgotten
    request: {member: web_shop}
    then: forget requests listed
    learns: [{member: web_shop, stage: asked}]
    because: only web_shop's request is asked for
    from: [Q4.28]
```
