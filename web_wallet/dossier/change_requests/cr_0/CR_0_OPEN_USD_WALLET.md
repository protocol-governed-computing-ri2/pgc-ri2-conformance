# CR_0 · Open USD wallet

## Non-authoritative

> Every enrolled user needs a USD wallet, and nobody has to ask for it.
>
> ## Problem statement · Open USD wallet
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
> | What | Its name |
> | --- | --- |
> | `Q8.19` Workflow | `DBWF_OPEN_USD_WALLET` |
> | `Q8.22` Event | USD wallet opened |
> | `Q8.25` Public name | `wallet.open_usd` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.16` `a1f4e09c` enrolled | The wallet operator opens a USD wallet through `wallet.open_usd` | Opened; the User_ID holds four wallets |
> | `Q10.19` `a1f4e09c` enrolled | web_contacts opens a USD wallet through `wallet.open_usd` | Refused: "Not authorized." |
> | `Q10.22` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_usd` | Refused: "This operation opens only USD wallets." |
> | `Q10.33` No users | The wallet operator asks to open USD wallet for the User_ID `nobody`, of kind USD | Refused: "No user has this User_ID." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Open USD wallet
why: Every enrolled user needs a USD wallet, and nobody has to ask for it.

# The wallet operator may open a USD wallet.
Who may · wallet operator:
  category: Grant
  may:
    who: the wallet operator
    workflow: open a USD wallet
  because: enrollment opens a user's first one, and the wallet operator may open one again
  from: [Q3.2, Q10.16]

# It starts when "user enrolled" is announced.
On its own · user enrolled:
  category: Trigger
  starts when:
    event: user enrolled
  because: every enrolled user needs a USD wallet, and nobody has to ask for it
  from: [Q4.4]

They give:
  user: {is: a user, if left out: we refuse, means: the User_ID that the wallet opens under}
  kind: {is: text, if left out: USD, means: "the wallet's kind, USD when the entry is empty"}

# The kind must be USD.
We check · kind:
  category: Guard
  must be:
    entry: kind
    value: USD
  otherwise: "This operation opens only USD wallets."
  examples:
    the kind BTC: refused
  from: [Q4.4, Q10.22]

# The user must be at "active".
We check · active user:
  category: Guard
  must be at:
    record: user
    stages: [active]
  otherwise: "No user has this User_ID."
  examples:
    the User_ID nobody, which we never gave: refused
  from: [Q4.18, Q10.33]

# A new wallet is saved, at "open", with the user and the kind.
# "USD wallet opened" is announced, with the wallet.
Then, all or nothing:
  category: Action
  saved:
    record: wallet
    stage: open
    fields: [user, kind]
  announced:
    event: USD wallet opened
    fields: [wallet]
  from: [Q4.4, Q8.22]

# They see "The USD wallet is open."
They see:
  category: Response
  says:
    words: "The USD wallet is open."

# ---- Workflows that work as this one does ----
# Open ETH wallet: ETH in place of USD.
# Open BTC wallet: BTC in place of USD.

# ---- Shared rules that also apply ----
# Nobody opens or closes their own wallet: Nobody may open a wallet or close a wallet for themselves.
# First wallet of each kind: When "user enrolled" is announced, we must open a wallet for each kind within a day.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.opens:
    title: The wallet operator opens a USD wallet again
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls}
    then: USD wallet opened
    keeps: {user: the user of enroll_user/case.enrolls, kind: USD, stage: open}
    shows: The USD wallet is open.
    because: without a kind, this workflow opens its own
    from: [Q10.16]
  case.kind_given:
    title: The wallet operator may name the kind
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: USD}
    then: USD wallet opened
    keeps: {user: the user of enroll_user/case.enrolls, kind: USD, stage: open}
    shows: The USD wallet is open.
    because: it is the kind that this workflow opens
    from: [Q4.4]
  case.only_operator:
    title: web_contacts opens no USD wallet
    caller: web_contacts
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls}
    refused by: no grant
    shows: Not authorized.
    because: enrollment starts it, or the wallet operator does
    from: [Q10.19]
  case.own_wallet:
    title: The wallet operator opens no USD wallet for themselves
    caller: Gomer Adams
    as: the wallet operator
    known as: a1f4e09c
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls}
    refused by: Nobody opens or closes their own wallet
    shows: You may not open or close a wallet of your own. Ask another wallet operator.
    because: the ban holds for every way to open a wallet
    from: [Q3.6]
  case.other_kind:
    title: It opens no wallet of another kind
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: BTC}
    refused by: We check · kind
    shows: This operation opens only USD wallets.
    because: each kind has a workflow of its own
    from: [Q10.22]
  case.unknown_user:
    title: No USD wallet opens for a User_ID that we never gave
    caller: Gomer Adams
    as: the wallet operator
    start: no users
    request: {user: nobody, kind: USD}
    refused by: We check · active user
    shows: No user has this User_ID.
    because: a wallet opens under a known user
    from: [Q10.33]
```
