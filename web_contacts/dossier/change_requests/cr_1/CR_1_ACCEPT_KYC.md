# CR_1 · Accept KYC

## Non-authoritative

> The administrator accepts KYC, and web_wallet enrolls the person.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator accepts KYC for a registered contact, with the KYC grounds.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | Refused | Refused |
| `kyc_grounds` | KYC grounds | A short note of what the KYC review checked | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |
| `rule.own_record` | The contact is the administrator's own, as `policy.own_kyc` says | “You may not decide your own KYC. Ask another administrator.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.accepted` | KYC accepted | “KYC is accepted. web_wallet opens the person's wallets.” | The contact moves to KYC accepted with its KYC grounds, and an enrollment request goes to web_wallet. `event.kyc_accepted` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_accepts` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | The administrator accepts KYC, with the grounds `passport checked` | KYC accepted; an enrollment request to web_wallet |
| `case.own_kyc` | Bhash Ganti, the administrator, registered as in `register_contact/case.administrator_registers` | The administrator accepts their own KYC | `rule.own_record` |
| `case.person_may_not_accept` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | Bachi Peachy accepts her own KYC | `rule.permission` |
