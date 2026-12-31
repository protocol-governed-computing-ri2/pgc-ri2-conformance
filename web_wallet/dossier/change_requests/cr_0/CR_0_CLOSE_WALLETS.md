# CR_0 · Close wallets

## Non-authoritative

> A forgotten user's wallets close on their own, and nobody has to ask for it.
>
> ## Problem statement · Close wallets
>
> The [parent](CR_0_PARENT_WEB_WALLET.md) answers what concerns the domain or several workflows.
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
> | `Q4.14` Close wallets | The wallet operator, for the User_ID of a forgotten user, when the wallets did not close on their own (Q4.15) | The wallet subdomain closes every open wallet under the User_ID | No forgotten user has the User_ID: "No forgotten user has this User_ID." The wallets are the operator's own, as for Q4.8. See also Q4.10 |
>
> 1. `Q4.15` **Close the wallets.** The wallet subdomain hears that a user is forgotten, and closes
>    every wallet the user holds, all at once. No wallet opens under that User_ID again.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.18` Close | End a wallet for good. It stays on record, and no list shows it | Delete a wallet |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.27` Workflow | `DBWF_CLOSE_WALLETS` |
> | `Q8.30` Event | wallets closed |
> | `Q8.34` Public name | `wallet.close_wallets` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.35` `a1f4e09c` enrolled | The wallet operator closes the wallets of its User_ID | Refused: "No forgotten user has this User_ID." The wallets stay open |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Close wallets
why: A forgotten user's wallets close on their own, and nobody has to ask for it.

# The wallet operator may close wallets.
Who may · wallet operator:
  category: Grant
  may:
    who: the wallet operator
    workflow: close wallets
  because: they close on their own, and the wallet operator closes by hand any that did not
  from: [Q3.2, Q4.14]

# It starts when "settled" is announced.
On its own · settled:
  category: Trigger
  starts when:
    event: settled
  because: nobody may use a wallet once its user is forgotten, and nobody has to ask for it
  from: [Q4.15]

They give:
  user: {is: a user, if left out: we refuse, means: the User_ID of a forgotten user}

# The user must be at "forgotten".
We check · forgotten user:
  category: Guard
  must be at:
    record: user
    stages: [forgotten]
  otherwise: "No forgotten user has this User_ID."
  examples:
    an active user: refused, and their wallets stay open
  from: [Q4.14, Q6.6, Q10.35]

# Every wallet of the user moves to "closed".
# "wallets closed" is announced.
Then, all or nothing:
  category: Action
  moves:
    every: wallet
    of: user
    stage: closed
  announced:
    event: wallets closed
  from: [Q4.15, Q6.8, Q8.30]

# They see "Every wallet of this user is closed."
They see:
  category: Response
  says:
    words: "Every wallet of this user is closed."

# ---- Shared rules that also apply ----
# Nobody opens or closes their own wallet: Nobody may open a wallet or close a wallet for themselves.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.none_left:
    title: Closing the wallets again changes nothing
    caller: Gomer Adams
    as: the wallet operator
    start: forgotten
    request: {user: the user of enroll_user/case.enrolls}
    then: wallets closed
    shows: Every wallet of this user is closed.
    because: they closed on their own when the user was forgotten, so none is left
    from: [Q4.14, Q4.15]
  case.own_wallets:
    title: The wallet operator closes no wallets of their own
    caller: Gomer Adams
    as: the wallet operator
    known as: a1f4e09c
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls}
    refused by: Nobody opens or closes their own wallet
    shows: You may not open or close a wallet of your own. Ask another wallet operator.
    because: web_contacts knows them by the reference that this user holds
    from: [Q3.6, Q4.14]
  case.still_active:
    title: Nobody closes the wallets of an active user
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls}
    refused by: We check · forgotten user
    shows: No forgotten user has this User_ID.
    because: the user is active, so their wallets stay open
    from: [Q10.35]
  case.unknown_user:
    title: A User_ID that we never gave gets the same words
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: nobody}
    refused by: We check · forgotten user
    shows: No forgotten user has this User_ID.
    because: nothing shows whether an active user or nobody holds it
    from: [Q4.14]
  case.only_operator:
    title: web_contacts closes no wallets
    caller: web_contacts
    start: forgotten
    request: {user: the user of enroll_user/case.enrolls}
    refused by: no grant
    shows: Not authorized.
    because: the event closes them, or the wallet operator does
    from: [Q4.10, Q4.14]
```
