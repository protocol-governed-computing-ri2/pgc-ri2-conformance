# CR_0 · List my wallets

## Non-authoritative

> A person who signed in sees their own wallets, and never another person's.

## Authoritative

### What the caller does

1. `input.start` · A person who signed in lists their wallets. The platform finds the person's user by web_contacts' reference for them, which web_wallet sees, before the operation runs. The person may give a kind.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `kind` | Kind | Text, compared exactly | No | List every kind | List every kind |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a person whose reference names a user: the wallet operator, web_contacts, or a person who holds no wallet | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows only the open wallets the person's user holds: at most `setting.list_size`, in the order they opened, each with its kind and stage. It announces `event.my_wallets_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | My wallets listed | Their wallets, each with its kind and stage | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.own_wallets` | – | The person under `a1f4e09c` lists their wallets | `end.listed`: their three wallets, ETH, BTC and USD |
| `case.no_wallet` | – | The person under `5c7d2e81` lists their wallets | `rule.permission` |
| `case.operator_refused` | – | The wallet operator lists their own wallets | `rule.permission` |
| `case.forgotten` | `forget_user/case.forgets` | The person under `a1f4e09c` lists their wallets | `rule.permission` |
