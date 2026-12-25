# CR_0 · Confirm non-delivery

## Non-authoritative

> An uncertain notice may be confirmed lost.

## Authoritative

### What the caller does

1. `input.start` · For an uncertain notice, the contacts administrator confirms that the person got no email. The contact moves to notice failed, and may then be retried.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.confirmed` | Non-delivery confirmed | Accepted | The contact moves to notice failed. `event.non_delivery_confirmed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_confirms` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | The administrator confirms non-delivery | Notice failed |
| `case.person_may_not_confirm` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | Bachi Peachy confirms non-delivery | `rule.permission` |
