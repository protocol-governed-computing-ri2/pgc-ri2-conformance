# CR_0 · Open BTC wallet

## Non-authoritative

> Every enrolled user needs a BTC wallet, and nobody has to ask for it.

## Authoritative

### What the caller does

1. `input.start` · The workflow runs when it hears `event.user_enrolled`, which fills the User_ID, because every enrolled user needs a BTC wallet. The wallet operator may also start it for a User_ID. The kind is an optional entry that defaults to BTC.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, kept and compared exactly | Yes | Refused | Refused |
| `kind` | Kind | BTC | No | BTC | BTC |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks, outside the event | “Not authorized.” |
| `rule.own_record` | The user is the wallet operator themselves, as `policy.own_record` says | “You may not open or close a wallet of your own. Ask another wallet operator.” |
| `rule.only_btc` | The kind is not BTC | “This operation opens only BTC wallets.” |

### What happens after the checks pass

1. `step.find_user` · The wallet subdomain finds the active user the User_ID names, and opens nothing when no active user has it. After enrollment the check always passes, since the event names the user just enrolled.
2. `step.open` · The wallet subdomain opens a BTC wallet under the User_ID, with a new wallet address, in a run of its own. It announces `event.btc_wallet_opened`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.opened` | BTC wallet opened | “The BTC wallet is open.” | A new BTC wallet at open |
| `end.user_unknown` | Refused, user unknown | “No user has this User_ID.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.opens` | – | The wallet operator opens a BTC wallet through `wallet.open_btc` | `end.opened`; the User_ID holds four wallets |
| `case.only_operator` | – | web_contacts opens a BTC wallet through `wallet.open_btc` | `rule.permission` |
| `case.other_kind` | – | The wallet operator opens a wallet of kind USD through `wallet.open_btc` | `rule.only_btc` |
| `case.unknown_user` | No users | The wallet operator opens a BTC wallet through `wallet.open_btc` of kind BTC for the User_ID `nobody`, which web_wallet never assigns | `end.user_unknown` |
