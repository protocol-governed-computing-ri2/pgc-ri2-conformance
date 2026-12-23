# CR_0 · Cancel order

## Non-authoritative

> An order nobody pays for gives its unit back to the shelf.

## Authoritative

### What the caller does

1. `input.start` · The shopper names an unpaid order's unit by its id. The shop also starts this workflow when a unit has stood ordered for `setting.payment_wait`, as `policy.unpaid_waits` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopper asks, outside the shop's own wait | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |
| `rule.not_awaiting_payment` | The unit is not ordered and unpaid | “The order is not awaiting payment.” |

### What happens after the checks pass

1. `step.cancel` · The shop puts the unit back on the shelf, erases its customer, and announces `event.order_cancelled`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.cancelled` | Order cancelled | “The order is cancelled.” | The unit stands on shelf, with no customer |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.cancels` | Unit `T-001` ordered | The shopper cancels | `end.cancelled`: the unit is back on the shelf |
| `case.paid_not_cancelled` | Unit `T-001` paid | The shopper cancels | `rule.not_awaiting_payment` |
| `case.warehouse_may_not` | Unit `T-001` ordered | The warehouse cancels it | `rule.permission` |
