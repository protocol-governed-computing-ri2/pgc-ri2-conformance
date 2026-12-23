# CR_0 · Forget user

## Non-authoritative

> When web_contacts forgets a person, web_wallet forgets them too, so no record links the User_ID to them.

## Authoritative

### What the caller does

1. `input.start` · When web_contacts forgets a person, it asks web_wallet to forget them. The request holds web_contacts' own reference for the person, and nothing else. web_wallet trusts that decision.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | Contact reference | Text, compared exactly with the user's contact reference | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_contacts asks | “Not authorized.” |

### What happens after the checks pass

1. `step.delete` · The platform finds the user whose contact reference matches, and web_wallet deletes that user with its contact reference. It announces `event.user_forgotten`.
2. `step.wallets_stay` · The person's wallets stay, under the User_ID, with their addresses, kinds and stages. The wallet operator still lists them. No person can list them as their own, because no user holds the reference any more.
3. `step.reply` · web_wallet replies with the outcome only.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | User forgotten | The outcome | The user moves to deleted, without its contact reference |
| `end.not_enrolled` | Refused, not enrolled | “No user holds this reference.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.forgets` | – | web_contacts asks web_wallet to forget `a1f4e09c` | `end.forgotten`; the three wallets stay |
| `case.not_enrolled` | – | web_contacts asks web_wallet to forget `5c7d2e81` | `end.not_enrolled` |
| `case.only_web_contacts` | – | The wallet operator asks to forget `a1f4e09c` | `rule.permission` |
