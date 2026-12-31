# CR_0 · Open wallet

## Non-authoritative

> The wallet operator opens one more wallet for a user who needs it.
>
> ## Problem statement · Open wallet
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
> | `Q4.8` Open wallet | The wallet operator, for a User_ID and a kind | The wallet subdomain opens another wallet of that kind under the User_ID, with a new wallet address. It announces that the wallet is open | The kind is none of ETH, BTC and USD: "The kind is ETH, BTC or USD." No active user has the User_ID: "No user has this User_ID." The wallet would be the operator's own: "You may not open or close a wallet of your own. Ask another wallet operator." See also Q4.10 |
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
> | `Q8.3` Workflow | `DBWF_OPEN_WALLET` |
> | `Q8.7` Event | wallet opened |
> | `Q8.13` Public name | `wallet.open` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.8` `a1f4e09c` enrolled | The wallet operator opens another ETH wallet for its User_ID | Opened; the User_ID holds four wallets |
> | `Q10.10` `a1f4e09c` enrolled | web_contacts opens a wallet for its User_ID | Refused: "Not authorized." |
> | `Q10.13` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind EUR for its User_ID | Refused: "The kind is ETH, BTC or USD." |
> | `Q10.30` No users | The wallet operator asks to open wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." |
> | `Q10.34` web_contacts knows the wallet operator as `a1f4e09c` | The wallet operator opens another ETH wallet for its User_ID | Refused: "You may not open or close a wallet of your own. Ask another wallet operator." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Open wallet
why: A user needs one more wallet.

# The wallet operator may open a wallet.
Who may · wallet operator:
  category: Grant
  may:
    who: the wallet operator
    workflow: open a wallet
  because: only a user's first wallets open on their own
  from: [Q3.2, Q4.8]

They give:
  user: {is: a user, if left out: we refuse, means: the User_ID that the wallet opens under}
  kind: {is: a kind, if left out: we refuse, means: "the wallet's kind, ETH, BTC or USD"}

# The user must be at "active".
We check · active user:
  category: Guard
  must be at:
    record: user
    stages: [active]
  otherwise: "No user has this User_ID."
  examples:
    the User_ID nobody, which we never gave: refused
    the User_ID of a forgotten user: refused with the same words
  from: [Q4.8, Q4.15, Q4.18, Q10.30]

# A new wallet is saved, at "open", with the user and the kind.
# "wallet opened" is announced, with the wallet.
Then, all or nothing:
  category: Action
  saved:
    record: wallet
    stage: open
    fields: [user, kind]
  announced:
    event: wallet opened
    fields: [wallet]
  from: [Q4.8, Q8.7]

# They see "The wallet is open."
They see:
  category: Response
  says:
    words: "The wallet is open."

# ---- Shared rules that also apply ----
# Kind: A kind is one of: ETH, BTC, USD.
# Nobody opens or closes their own wallet: Nobody may open a wallet or close a wallet for themselves.
# With every workflow: No reference in an announcement · No record is deleted · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.another_wallet:
    title: The wallet operator opens one more wallet
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    then: wallet opened
    keeps: {user: the user of enroll_user/case.enrolls, kind: ETH, stage: open}
    shows: The wallet is open.
    because: a user may hold several wallets of one kind, so this one holds four
    from: [Q10.8]
  case.only_operator:
    title: web_contacts opens no wallet
    caller: web_contacts
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    refused by: no grant
    shows: Not authorized.
    because: only the wallet operator opens another wallet
    from: [Q10.10]
  case.own_wallet:
    title: The wallet operator opens no wallet for themselves
    caller: Gomer Adams
    as: the wallet operator
    known as: a1f4e09c
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    refused by: Nobody opens or closes their own wallet
    shows: You may not open or close a wallet of your own. Ask another wallet operator.
    because: web_contacts knows them by the reference that this user holds
    from: [Q10.34]
  case.own_wallet_first:
    title: Whose wallet it is comes before which kind
    caller: Gomer Adams
    as: the wallet operator
    known as: a1f4e09c
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: EUR}
    refused by: Nobody opens or closes their own wallet
    shows: You may not open or close a wallet of your own. Ask another wallet operator.
    because: people see one reason, and a ban comes before what they gave
    from: [Q3.6, Q4.8]
  case.unknown_kind:
    title: No wallet opens for a kind that we do not know
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: EUR}
    refused by: Kind
    shows: The kind is ETH, BTC or USD.
    because: EUR is no kind
    from: [Q10.13]
  case.unknown_user:
    title: No wallet opens for a User_ID that we never gave
    caller: Gomer Adams
    as: the wallet operator
    start: no users
    request: {user: nobody, kind: ETH}
    refused by: We check · active user
    shows: No user has this User_ID.
    because: a wallet opens under a known user
    from: [Q10.30]
  case.forgotten_user:
    title: No wallet opens for a forgotten user
    caller: Gomer Adams
    as: the wallet operator
    start: forgotten
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    refused by: We check · active user
    shows: No user has this User_ID.
    because: the words are the ones that an unknown User_ID gets
    from: [Q4.15, Q4.18]
  case.role_never_held:
    title: Somebody who never held the role opens no wallet
    caller: Gomer Adams
    as: the wallet operator
    holds the role: never
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    refused by: no grant
    shows: You do not hold the role wallet operator.
    because: a person acts in the role only while they hold it
    from: [Q3.4]
  case.role_taken_back:
    title: Somebody whose role the owner took back opens no wallet
    caller: Gomer Adams
    as: the wallet operator
    holds the role: no longer
    start: enrolled
    request: {user: the user of enroll_user/case.enrolls, kind: ETH}
    refused by: no grant
    shows: You do not hold the role wallet operator.
    because: the owner assigns the role and revokes it
    from: [Q3.4]
```
