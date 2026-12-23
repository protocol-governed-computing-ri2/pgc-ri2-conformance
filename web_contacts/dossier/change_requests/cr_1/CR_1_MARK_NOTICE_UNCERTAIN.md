# CR_1 · Mark notice uncertain

## Non-authoritative

> A lost answer leaves the notice uncertain.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies that the mail server's answer was lost, the contact moves to notice uncertain. Nobody sends that notice again on their own.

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
| `end.uncertain` | Notice uncertain | Accepted | The contact moves to notice uncertain. `event.notice_uncertain` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.answer_lost` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain |
| `case.administrator_may_not_mark` | Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | `rule.permission` |
