# CR_1 · Reject KYC

## Non-authoritative

> The administrator rejects KYC, and web_wallet hears nothing.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator rejects KYC for a registered contact, with the KYC grounds.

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
| `end.rejected` | KYC rejected | “KYC is rejected. The person gets no wallet.” | The contact moves to KYC rejected with its KYC grounds. `event.kyc_rejected` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_rejects` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | The administrator rejects KYC, with the grounds `document expired` | KYC rejected |
| `case.own_kyc` | Bhash Ganti, the administrator, registered as in `register_contact/case.administrator_registers` | The administrator rejects their own KYC | `rule.own_record` |
| `case.person_may_not_reject` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | Bachi Peachy rejects her own KYC | `rule.permission` |
