# CR_1 · Mark forget request overdue

## Non-authoritative

> A missing answer must show, so somebody follows it up.

## Authoritative

### What the caller does

1. `input.start` · When a forget request has stood at asked for `setting.forget_wait`, web_contacts marks it overdue. The contacts administrator may mark one by hand sooner.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `forget_request` | Forget request | The forget request's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator marks by hand | “Not authorized.” |

### What happens after the checks pass

1. `step.mark` · web_contacts moves the request to overdue, and announces `event.forget_request_overdue`. The list keeps showing it until an answer settles it.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.overdue` | Forget request overdue | “The forget request is overdue.” | The request moves to overdue |
| `end.not_asked` | Refused, not waiting | “This forget request waits for no answer.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.marks` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again` | The administrator marks it overdue | `end.overdue` |
| `case.waits_too_long` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again`, and `setting.forget_wait` passes with no answer | web_contacts marks it overdue | `end.overdue` |
| `case.already_settled` | The request of `settle_forget_request/case.settles`, settled | The administrator marks it overdue | `end.not_asked` |
| `case.person_may_not_mark` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again` | Bachi Peachy marks it overdue | `rule.permission` |
