# CR_0 · List wallets

## Non-authoritative

> The wallet operator sees which wallets exist, by User_ID and never by person.
>
> ## Problem statement · List wallets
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
> | `Q4.9` List wallets | The wallet operator | The service shows the open wallets of the User_ID the operator gives, or every open wallet when they give none: at most 100, in the order they opened, each with its wallet address, kind and User_ID. It announces that the wallets are listed | See Q4.10 |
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
> | `Q8.4` Workflow | `DBWF_LIST_WALLETS` |
> | `Q8.8` Event | wallets listed |
> | `Q8.14` Public name | `wallet.list` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.11` `a1f4e09c` enrolled | The wallet operator lists the wallets | Three wallets, each with its kind and User_ID |
> | `Q10.12` `a1f4e09c` enrolled | web_contacts lists the wallets | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List wallets
why: The wallet operator sees which wallets exist, by User_ID and never by person.

# The wallet operator may list wallets for anyone.
Who may · wallet operator:
  category: Grant
  may:
    who: the wallet operator
    workflow: list wallets
    for: anyone
  because: only the wallet operator sees the wallets of every user
  from: [Q3.2, Q4.9, Q6.19]

They give:
  user: {is: a user, if left out: nothing, means: "the User_ID whose wallets to list, or nothing for every user"}

# "wallets listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: wallets listed
  from: [Q4.9, Q8.8]

# They see the wallet card of each wallet, at "open", narrowed by the user they give, the oldest first.
They see:
  category: Response
  sees:
    card: wallet card
    of each: wallet
    stages: [open]
    narrowed by: [user]
    order: the oldest first
  from: [Q4.9, Q6.18, Q6.19]

# ---- Shared rules that also apply ----
# Wallet card: The wallet card shows: wallet address, kind, user.
# Most wallets in a list: A list must never show more than 100 wallets.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.operator_lists:
    title: The wallet operator lists the wallets
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {}
    then: wallets listed
    learns: [{kind: BTC, user: the user of enroll_user/case.enrolls}, {kind: ETH, user: the user of enroll_user/case.enrolls}, {kind: USD, user: the user of enroll_user/case.enrolls}]
    because: enrollment opened three
    from: [Q10.11]
  case.only_operator:
    title: web_contacts lists no wallets
    caller: web_contacts
    start: enrolled
    request: {}
    refused by: no grant
    shows: Not authorized.
    because: web_contacts never learns which wallet a person holds
    from: [Q10.12]
  case.person_refused:
    title: A person never lists everybody's wallets
    caller: Bachi Peachy
    known as: a1f4e09c
    start: enrolled
    request: {}
    refused by: no grant
    shows: Not authorized.
    because: a person sees only their own
    from: [Q3.3, Q4.10]
  case.every_user:
    title: Without a User_ID, the list holds the open wallets of every user
    caller: Gomer Adams
    as: the wallet operator
    after: [enroll_user/case.enrolls, enroll_user/case.second_person, open_wallet/case.another_wallet]
    request: {}
    then: wallets listed
    learns: [{kind: BTC, user: the user of enroll_user/case.enrolls}, {kind: ETH, user: the user of enroll_user/case.enrolls}, {kind: USD, user: the user of enroll_user/case.enrolls}, {kind: BTC, user: the user of enroll_user/case.second_person}, {kind: ETH, user: the user of enroll_user/case.second_person}, {kind: USD, user: the user of enroll_user/case.second_person}, {kind: ETH, user: the user of enroll_user/case.enrolls}]
    because: they stand in the order in which they opened
    from: [Q4.9]
  case.one_user:
    title: With a User_ID, the list holds the wallets of that user
    caller: Gomer Adams
    as: the wallet operator
    start: two users
    request: {user: the user of enroll_user/case.second_person}
    then: wallets listed
    learns: [{kind: BTC, user: the user of enroll_user/case.second_person}, {kind: ETH, user: the user of enroll_user/case.second_person}, {kind: USD, user: the user of enroll_user/case.second_person}]
    because: the wallet operator asked for one user
    from: [Q4.9]
  case.closed_left_out:
    title: No list shows a closed wallet
    caller: Gomer Adams
    as: the wallet operator
    start: forgotten
    request: {}
    then: wallets listed
    learns: []
    because: the user is forgotten, and their wallets are closed
    from: [Q6.18]
```
