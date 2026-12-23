# CR_2 · Request wallet notice

## Non-authoritative

> web_wallet's enrollment starts the wallet notice.

## Authoritative

### What the caller does

1. `input.start` · When web_wallet replies "user enrolled", web_contacts moves the contact the enrollment was about to wallet notice pending, and asks web_mail_client for the wallet notice in the same commit.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_wallet | “Not authorized.” |

### What happens after the checks pass


| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.requested` | Wallet notice requested | Accepted | The contact moves to wallet notice pending, and a wallet notice request goes to web_mail_client. `event.wallet_notice_requested` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.user_enrolled` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | web_wallet replies that it enrolled her | Wallet notice pending; a wallet notice request to web_mail_client |
| `case.person_may_not_request` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy requests her own wallet notice | `rule.permission` |
