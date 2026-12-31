# CR_1 · Settle forget request

## Non-authoritative

> A member's answer closes the request, early or late.
>
> ## Problem statement · Settle forget request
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
> | `Q10.28` A forget request at asked | web_wallet replies "settled" | Forget request settled |
> | `Q10.30` A forget request overdue | The administrator settles it | Forget request settled |
> | `Q10.31` A forget request settled | The administrator settles it again | Refused: "This forget request waits for no answer." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Settle forget request
why: A member's answer closes the request, early or late.

# The contacts administrator may settle a forget request.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: settle a forget request
  because: the administrator settles one by hand once the member's owner confirms that the member forgot the person
  from: [Q3.5, Q4.28]

# It starts when the answer to the service forget from web_wallet is "settled".
On its own · web_wallet settled:
  category: Trigger
  starts when:
    service: the service forget from web_wallet
    answer: settled
  because: web_wallet holds nothing that names the person any more, and a late answer still counts
  from: [Q4.18, Q4.26, Q4.27]

# It starts when the answer to the service forget from web_shop is "settled".
On its own · web_shop settled:
  category: Trigger
  starts when:
    service: the service forget from web_shop
    answer: settled
  because: web_shop holds nothing that names the person any more, and a late answer still counts
  from: [Q4.18, Q4.26, Q4.27]

They give:
  forget request: {is: a forget request, if left out: we refuse, means: the forget request's id}

# The forget request must be at "asked" or "overdue".
We check · waiting:
  category: Guard
  must be at:
    record: forget request
    stages: [asked, overdue]
  otherwise: "This forget request waits for no answer."
  from: [Q4.27, Q10.31]

# The forget request moves to "settled".
# "forget request settled" is announced, with the forget request.
Then, all or nothing:
  category: Action
  moves:
    record: forget request
    stage: settled
  announced:
    event: forget request settled
    fields: [forget request]
  from: [Q4.26, Q8.25]

# They see "The forget request is settled."
They see:
  category: Response
  says:
    words: "The forget request is settled."

# ---- Shared rules that also apply ----
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.settles:
    title: The administrator settles a request by hand
    caller: Bhash Ganti
    as: the contacts administrator
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    then: forget request settled
    keeps: {stage: settled}
    because: the member's owner confirmed that the member forgot the person
    from: [Q4.28]
  case.member_settles:
    title: A member's answer settles its request
    caller: web_wallet
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    then: forget request settled
    keeps: {stage: settled}
    because: web_wallet holds nothing that names the person any more
    from: [Q10.28]
  case.settles_overdue:
    title: An overdue request still settles
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets, ask_web_wallet_to_forget/case.asks_again, mark_forget_request_overdue/case.marks]
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    then: forget request settled
    keeps: {stage: settled}
    because: a late answer still counts
    from: [Q10.30]
  case.settled_once:
    title: A settled request waits for nothing
    caller: Bhash Ganti
    as: the contacts administrator
    start: forget settled
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    refused by: We check · waiting
    because: the member already answered
    from: [Q10.31]
  case.person_may_not_settle:
    title: A person may not settle a request
    caller: Bachi Peachy
    start: forget asked
    request: {forget request: the forget request of ask_web_wallet_to_forget/case.asks_again}
    refused by: no grant
    because: only the contacts administrator settles by hand
    from: [Q4.28]
  case.web_shop_settles:
    title: web_shop's answer settles its request
    caller: web_shop
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets, ask_web_shop_to_forget/case.asks_again]
    request: {forget request: the forget request of ask_web_shop_to_forget/case.asks_again}
    then: forget request settled
    keeps: {stage: settled}
    because: web_shop holds nothing that names the person any more
    from: [Q4.18]
```
