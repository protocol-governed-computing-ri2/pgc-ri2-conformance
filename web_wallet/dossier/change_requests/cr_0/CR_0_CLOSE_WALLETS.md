# CR_0 · Close wallets

## Non-authoritative

> A forgotten user's wallets close on their own, and nobody has to ask for it.

## Authoritative

### What the caller does

1. `input.start` · The workflow runs when it hears `event.settled`, which fills the User_ID. The wallet operator may also start it by hand for a forgotten user.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, kept and compared exactly | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks, outside the event | “Not authorized.” |
| `rule.own_record` | The user is the wallet operator themselves, as `policy.own_record` says | “You may not open or close a wallet of your own. Ask another wallet operator.” |

### What happens after the checks pass

1. `step.find_user` · The wallet subdomain finds the forgotten user the User_ID names, and closes nothing when no forgotten user has it. So an active user's wallets stay open.
2. `step.close` · The wallet subdomain closes every open wallet under the User_ID, all in one commit. It announces `event.wallets_closed`. No wallet opens after that, because every opening needs an active user.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.closed` | Wallets closed | “Every wallet of this user is closed.” | Each open wallet of the user moves to closed. When none is open, nothing changes |
| `end.no_forgotten_user` | Refused, no forgotten user | “No forgotten user has this User_ID.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.none_left` | `forget_user/case.forgets` | The wallet operator closes the wallets of the forgotten user again | `end.closed`; nothing is left to close |
| `case.own_wallets` | web_contacts knows the wallet operator as `a1f4e09c` | The wallet operator closes the wallets of its User_ID | `rule.own_record` |
| `case.still_active` | – | The wallet operator closes the wallets of an active user | `end.no_forgotten_user`; the wallets stay open |
| `case.only_operator` | `forget_user/case.forgets` | web_contacts closes the wallets of the forgotten user | `rule.permission` |
| `case.none_opens_after` | `forget_user/case.forgets` | The wallet operator opens another ETH wallet for the forgotten user | `open_wallet/end.user_unknown` |
