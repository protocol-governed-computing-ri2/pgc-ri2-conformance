# CR_0 · Pick order

## Non-authoritative

> The warehouse takes a paid unit from the shelf, and the shop ships it.

## Authoritative

### What the caller does

1. `input.start` · The warehouse names a paid unit by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the warehouse asks | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |
| `rule.not_paid` | The unit is not paid | “The order is not paid.” |

### What happens after the checks pass

1. `step.pick` · The shop moves the unit to picked, and announces `event.order_picked`. The shop then ships it, as `policy.ship_waits_for_pick` says.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.picked` | Order picked | “The unit is picked.” | The unit stands picked, then shipped |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.picks` | Unit `T-001` paid | The warehouse picks it | `end.picked`. The shop then ships it |
| `case.unpaid_not_picked` | Unit `T-001` ordered and unpaid | The warehouse picks it | `rule.not_paid` |
| `case.shopper_may_not` | Unit `T-001` paid | The shopper picks it | `rule.permission` |
