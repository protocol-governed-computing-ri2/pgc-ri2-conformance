# CR_0 · List wallets

## Non-authoritative

> The wallet operator sees which wallets exist, by User_ID and never by person.

## Authoritative

### What the caller does

1. `input.start` · The wallet operator may give a User_ID. Without one, the list holds every wallet.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, compared exactly | No | List every wallet | List every wallet |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows the wallets of the User_ID given, or every wallet when none is given: at most `setting.list_size`, in the order they opened, each with its wallet address, kind and User_ID. It announces `event.wallets_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Wallets listed | The wallets, each with its wallet address, kind and User_ID | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.operator_lists` | – | The wallet operator lists the wallets | `end.listed`: three wallets, each with its kind and User_ID |
| `case.only_operator` | – | web_contacts lists the wallets | `rule.permission` |
