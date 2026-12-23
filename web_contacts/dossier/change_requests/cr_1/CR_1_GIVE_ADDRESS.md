# CR_1 · Give address

## Non-authoritative

> web_mail_client learns the address only to send a pending notice.

## Authoritative

### What the caller does

1. `input.start` · web_mail_client asks for the address under web_contacts' reference. web_contacts finds the contact the reference names, and gives its current email only while the contact awaits its notice. web_mail_client keeps the address nowhere.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact web_mail_client names by web_contacts' reference | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client | “Not authorized.” |

### What happens after the checks pass


| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.given` | Address given | The current email, to the sending run alone | Nothing. `event.address_given` is announced |
| `end.not_pending` | Refused, notice not pending | Refused | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.pending_notice` | Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email |
| `case.notice_settled` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | web_mail_client asks for her address | `end.not_pending` |
| `case.administrator_may_not_ask` | Bachi Peachy registered, awaiting notice | The administrator asks for her address | `rule.permission` |
| `case.forgotten_person` | Bachi Peachy forgotten as in `forget_contact/case.notice_waits` while her notice waited | web_mail_client asks for her address | `end.not_pending` |
