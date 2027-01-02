# CR_1 · Mark forget request overdue

## Non-authoritative

> A missing answer must show, so somebody follows it up.
>
> ## Problem statement · Mark forget request overdue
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
> | Value | Current setting |
> | --- | --- |
> | `Q4.30` How long a member may take to settle a forget request | One day, 86,400 seconds |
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
> | `Q10.29` A forget request at asked, and one day passes with no answer | web_contacts marks it overdue | Forget request overdue |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Mark forget request overdue
why: A missing answer must show, so somebody follows it up.

# The contacts administrator may mark a forget request overdue.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: mark a forget request overdue
  because: the administrator may know sooner that no answer comes
  from: [Q3.5, Q4.28]

# It starts when a forget request has stood at "asked" for a day.
On its own · no answer in time:
  category: Trigger
  starts when:
    record: forget request
    stage: asked
    time: a day
  because: a missing answer must show, so the contacts administrator follows it up
  from: [Q4.27, Q4.30]

They give:
  forget request: {is: a forget request, if left out: we refuse, means: the forget request's id}

# The forget request must be at "asked".
We check · asked:
  category: Guard
  must be at:
    record: forget request
    stages: [asked]
  otherwise: "This forget request waits for no answer."
  from: [Q4.27]

# The forget request moves to "overdue".
# "forget request overdue" is announced, with the forget request.
Then, all or nothing:
  category: Action
  moves:
    record: forget request
    stage: overdue
  announced:
    event: forget request overdue
    fields: [forget request]
  from: [Q4.27, Q8.25]

# They see "The forget request is overdue."
They see:
  category: Response
  says:
    words: "The forget request is overdue."

# ---- Shared rules that also apply ----
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.waits_too_long:
    title: A request nobody answers for a day becomes overdue
    caller: time
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    then: forget request overdue
    keeps: {stage: overdue}
    because: no answer came in time, so web_contacts marks the request itself
    from: [Q10.29]
  case.marks:
    title: The administrator marks a request overdue
    caller: Bhash Ganti
    as: the contacts administrator
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    then: forget request overdue
    keeps: {stage: overdue}
    because: the administrator knows that no answer comes
    from: [Q4.28]
  case.already_settled:
    title: A settled request never becomes overdue
    caller: Bhash Ganti
    as: the contacts administrator
    start: forget settled
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    refused by: We check · asked
    because: the member already answered
    from: [Q4.27]
  case.person_may_not_mark:
    title: A person may not mark a request overdue
    caller: Bachi Peachy
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    refused by: no grant
    because: only the contacts administrator marks by hand
    from: [Q4.28]
```
