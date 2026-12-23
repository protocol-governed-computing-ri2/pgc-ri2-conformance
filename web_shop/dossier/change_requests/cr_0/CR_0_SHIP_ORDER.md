# CR_0 · Ship order

## Non-authoritative

> A picked unit leaves the shop, at once or by the warehouse's hand.

## Authoritative

### What the caller does

1. `input.start` · The shop starts this workflow when a paid unit stands picked. The warehouse may also ship a picked unit by hand, naming it by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the warehouse asks, outside the shop's own step | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |
| `rule.not_picked` | The unit is not picked | “The order is not picked.” |

### What happens after the checks pass

1. `step.ship` · The shop moves the unit to shipped, where it stays, and announces `event.order_shipped`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.shipped` | Order shipped | “The order is shipped.” | The unit stands shipped |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.already_shipped` | Unit `T-001` picked, which the shop shipped | The warehouse ships it by hand | `rule.not_picked` |
| `case.shopper_may_not` | Unit `T-001` picked, which the shop shipped | The shopper ships it | `rule.permission` |
