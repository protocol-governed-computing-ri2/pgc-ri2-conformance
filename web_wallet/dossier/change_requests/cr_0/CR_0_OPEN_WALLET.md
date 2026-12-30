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

### What the caller does

1. `input.start` · The wallet operator gives a User_ID and a kind.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, kept and compared exactly | Yes | Refused | Refused |
| `kind` | Kind | ETH, BTC or USD | Yes | `rule.valid_kind` | `rule.valid_kind` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks | “Not authorized.” |
| `rule.own_record` | The user is the wallet operator themselves, as `policy.own_record` says | “You may not open or close a wallet of your own. Ask another wallet operator.” |
| `rule.valid_kind` | The kind is none of ETH, BTC and USD | “The kind is ETH, BTC or USD.” |

### What happens after the checks pass

1. `step.find_user` · The wallet subdomain finds the active user the User_ID names, and opens nothing when no active user has it.
2. `step.open` · The wallet subdomain opens another wallet of that kind under the User_ID, with a new wallet address. It announces `event.wallet_opened`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.opened` | Wallet opened | “The wallet is open.” | A new wallet at open |
| `end.user_unknown` | Refused, user unknown | “No user has this User_ID.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.another_wallet` | – | The wallet operator opens another ETH wallet for its User_ID | `end.opened`; the User_ID holds four wallets |
| `case.only_operator` | – | web_contacts opens a wallet for its User_ID | `rule.permission` |
| `case.own_wallet` | web_contacts knows the wallet operator as `a1f4e09c` | The wallet operator opens another ETH wallet for its User_ID | `rule.own_record` |
| `case.unknown_kind` | – | The wallet operator opens a wallet of kind EUR for its User_ID | `rule.valid_kind` |
| `case.unknown_user` | No users | The wallet operator opens a wallet of kind ETH for the User_ID `nobody`, which web_wallet never assigns | `end.user_unknown` |
| `case.unheld` | Gomer Adams never held the role | Gomer Adams, acting as the wallet operator, opens another ETH wallet for its User_ID | Refused with “You do not hold the role wallet operator.” Nothing changes |
| `case.revoked` | The owner assigned Gomer Adams the role, then revoked it | Gomer Adams, acting as the wallet operator, opens another ETH wallet for its User_ID | Refused with “You do not hold the role wallet operator.” Nothing changes |
