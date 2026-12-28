# CR_1 · Give pseudonym

## Non-authoritative

> web_wallet learns only its own reference for a signed-in person.

## Authoritative

### What the caller does

1. `input.start` · The platform asks, on web_wallet's behalf, for web_contacts' reference for the person who signed in. The request holds the sign-in name.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | The name the person signed in with | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_wallet | “Not authorized.” |

### What happens after the checks pass

1. `step.find` · Find the contact at KYC accepted, wallet notice pending or wallet holder whose current email matches the name, ignoring case and repeated spaces.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.given` | Pseudonym given | web_wallet's own reference for the person, or nothing when no contact matches | Nothing. `event.pseudonym_given` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
| `case.person_may_not_ask` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy asks for a pseudonym herself | `rule.permission` |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
