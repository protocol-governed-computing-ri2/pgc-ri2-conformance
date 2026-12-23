# CR_1 · Fail notice

## Non-authoritative

> A notice that was not sent fails.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies not sent, no address or refused, or no reply comes within `setting.notice_deadline`, the contact moves to notice failed.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client or the notice deadline | “Not authorized.” |

### What happens after the checks pass


| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.failed` | Notice failed | Accepted | The contact moves to notice failed. `event.notice_failed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_not_sent` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed |
| `case.administrator_may_not_fail` | Bachi Peachy registered, awaiting notice | The administrator fails the notice | `rule.permission` |
