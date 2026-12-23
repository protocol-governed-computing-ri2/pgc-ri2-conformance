# CR_0 · Enroll user

## Non-authoritative

> KYC has accepted a person who asked for a wallet, and web_contacts hands web_wallet a reference
> that names nobody to anyone but web_contacts.

## Authoritative

### What the caller does

1. `input.start` · web_contacts asks web_wallet to enroll a person, through the service `enroll`, which the platform relays and names by its sender. The request holds one field, the reference: web_contacts' own reference for the person, which no other member shares.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact_reference` | Reference | Text, kept and compared exactly | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_contacts asks | “Not authorized.” |
| `rule.already_enrolled` | A user already holds the reference, as `policy.one_user` says. Nothing is announced | “This person is already enrolled.” |

### What happens after the checks pass

1. `step.create` · The identity subdomain creates a user with a new User_ID, and the user keeps the reference. It announces `event.user_enrolled` with the User_ID alone. Its reply to web_contacts gives the outcome and nothing else.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.enrolled` | User enrolled | The outcome alone | A new user at active; its three wallets then open |

### Test cases

1. `testing.defaults` · Each case starts independently with no users, unless its setup says otherwise.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.enrolls` | – | web_contacts enrolls `a1f4e09c` | `end.enrolled` under a new User_ID; three wallets open under it, ETH, BTC and USD |
| `case.enrolled_once` | `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | `rule.already_enrolled`. No second wallet |
| `case.only_web_contacts` | – | The wallet operator enrolls `a1f4e09c` | `rule.permission` |
