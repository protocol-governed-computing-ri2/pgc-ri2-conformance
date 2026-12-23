# CR_1 · Complete registration

## Non-authoritative

> A sent notice completes the registration.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies that the notice was sent, web_contacts completes the registration of the contact the request was about.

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
| `end.completed` | Registration completed | Accepted | The contact moves to registered. `event.registration_completed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_sent` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
| `case.gomer_notice_sent` | Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
| `case.person_may_not_complete` | Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | `rule.permission` |
