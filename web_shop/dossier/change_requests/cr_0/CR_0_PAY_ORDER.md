# CR_0 · Pay order

## Non-authoritative

> The shopper pays for the unit they ordered. Payment is a pretence: no money moves.

## Authoritative

### What the caller does

1. `input.start` · The shopper names an ordered unit by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopper asks | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |
| `rule.not_awaiting_payment` | The unit is not ordered and unpaid | “The order is not awaiting payment.” |

### What happens after the checks pass

1. `step.pay` · The shop moves the unit to paid, and announces `event.order_paid`. The shop takes no step on the payment while the unit is not picked, as `policy.ship_waits_for_pick` says.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.paid` | Order paid | “The order is paid.” | The unit stands paid |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.pays` | Unit `T-001` ordered | The shopper pays | `end.paid`. The shop takes no step, since the unit is not picked |
| `case.not_awaiting_payment` | Unit `T-001` on the shelf | The shopper pays | `rule.not_awaiting_payment` |
| `case.shopkeeper_may_not` | Unit `T-001` ordered | The shopkeeper pays for it | `rule.permission` |
