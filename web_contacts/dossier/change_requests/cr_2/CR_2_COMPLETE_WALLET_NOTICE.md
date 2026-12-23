# CR_2 · Complete wallet notice

## Non-authoritative

> A sent wallet notice makes a wallet holder.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies "notice sent" to the wallet notice, web_contacts moves the contact to wallet holder.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client | “Not authorized.” |

### What happens after the checks pass


| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.sent` | Wallet notice sent | Accepted | The contact moves to wallet holder. `event.wallet_notice_sent` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_sent` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | web_mail_client replies that the notice was sent | Wallet holder |
| `case.person_may_not_complete` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | Bachi Peachy completes her own wallet notice | `rule.permission` |
