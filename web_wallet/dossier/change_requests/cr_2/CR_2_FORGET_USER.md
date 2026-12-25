# CR_2 · Forget user

## Non-authoritative

> When web_contacts forgets a person, web_wallet erases the one field that links a User_ID to them.

## Authoritative

### What happens after the checks pass

1. `step.delete` · The platform finds the user whose contact reference matches. web_wallet erases the reference, moves the user to forgotten, and announces `event.settled` with the User_ID.
2. `step.wallets_stay` · The wallets stay on record under the User_ID. `workflow.close_wallets` hears the event and closes them, in a run of its own.
3. `step.reply` · web_wallet replies settled, as `policy.settled` says. A repeated request gets the same answer.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | Settled | “web_wallet holds nothing that names this person.” | The user moves to forgotten, without its contact reference. Its wallets then close |
| `end.not_enrolled` | Settled | “web_wallet holds nothing that names this person.” | Nothing |

### Test cases

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.forgets` | – | web_contacts asks web_wallet to forget `a1f4e09c` | `end.forgotten`; the three wallets close |
| `case.not_enrolled` | – | web_contacts asks web_wallet to forget `5c7d2e81` | `end.not_enrolled` |
