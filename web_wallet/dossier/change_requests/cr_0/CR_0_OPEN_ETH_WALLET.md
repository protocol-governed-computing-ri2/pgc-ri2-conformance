# CR_0 · Open ETH wallet

## Non-authoritative

> Every enrolled user needs a ETH wallet, and nobody has to ask for it.
>
> ## Problem statement · Open ETH wallet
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
> | `Q8.17` Workflow | `DBWF_OPEN_ETH_WALLET` |
> | `Q8.20` Event | ETH wallet opened |
> | `Q8.23` Public name | `wallet.open_eth` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.14` `a1f4e09c` enrolled | The wallet operator opens an ETH wallet through `wallet.open_eth` | Opened; the User_ID holds four wallets |
> | `Q10.17` `a1f4e09c` enrolled | web_contacts opens an ETH wallet through `wallet.open_eth` | Refused: "Not authorized." |
> | `Q10.20` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_eth` | Refused: "This operation opens only ETH wallets." |
> | `Q10.31` No users | The wallet operator asks to open ETH wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The workflow runs when it hears `event.user_enrolled`, which fills the User_ID, because every enrolled user needs a ETH wallet. The wallet operator may also start it for a User_ID. The kind is an optional entry that defaults to ETH.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, kept and compared exactly | Yes | Refused | Refused |
| `kind` | Kind | ETH | No | ETH | ETH |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks, outside the event | “Not authorized.” |
| `rule.own_record` | The user is the wallet operator themselves, as `policy.own_record` says | “You may not open or close a wallet of your own. Ask another wallet operator.” |
| `rule.only_eth` | The kind is not ETH | “This operation opens only ETH wallets.” |

### What happens after the checks pass

1. `step.find_user` · The wallet subdomain finds the active user the User_ID names, and opens nothing when no active user has it. After enrollment the check always passes, since the event names the user just enrolled.
2. `step.open` · The wallet subdomain opens a ETH wallet under the User_ID, with a new wallet address, in a run of its own. It announces `event.eth_wallet_opened`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.opened` | ETH wallet opened | “The ETH wallet is open.” | A new ETH wallet at open |
| `end.user_unknown` | Refused, user unknown | “No user has this User_ID.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.opens` | – | The wallet operator opens a ETH wallet through `wallet.open_eth` | `end.opened`; the User_ID holds four wallets |
| `case.only_operator` | – | web_contacts opens a ETH wallet through `wallet.open_eth` | `rule.permission` |
| `case.other_kind` | – | The wallet operator opens a wallet of kind BTC through `wallet.open_eth` | `rule.only_eth` |
| `case.unknown_user` | No users | The wallet operator opens a ETH wallet through `wallet.open_eth` of kind ETH for the User_ID `nobody`, which web_wallet never assigns | `end.user_unknown` |
