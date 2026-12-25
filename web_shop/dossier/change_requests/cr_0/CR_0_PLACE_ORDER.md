# CR_0 · Place an order

## Non-authoritative

> A customer orders a unit nobody has ordered.

## Authoritative

### What the caller does

1. `input.start` · A customer orders a unit by its id. The platform finds the customer, and makes them the order's owner.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The unit's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a signed-in shopper who joined: the shopkeeper, the warehouse, a person nobody vouches for, or a wallet holder who never joined | “Only a customer may do this. Join the shop first.” |

### What happens after the checks pass

1. `step.create` · The shop creates an order at ordered for the unit and the customer, and announces `event.order_placed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.placed` | Order placed | “The unit is ordered for you.” | A new order at ordered |
| `end.not_stocked` | Refused, unit not stocked | “No unit has this id.” | Nothing |
| `end.already_ordered` | Refused, unit already ordered | “This unit is already ordered.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.orders` | The unit of `add_unit/case.on_shelf`, and the customer of `join_shop/case.joins` | The customer orders the unit | `end.placed` |
| `case.already_ordered` | The order of `place_order/case.orders`, and a second customer | The second customer orders the same unit | `end.already_ordered` |
| `case.unit_unknown` | The customer of `join_shop/case.joins`, and no units | The customer orders unit `99` | `end.not_stocked` |
| `case.not_joined` | The unit of `add_unit/case.on_shelf`, and no customers | A wallet holder orders before joining | `rule.permission` |
| `case.warehouse_may_not` | The unit of `add_unit/case.on_shelf` | The warehouse orders the unit | `rule.permission` |
| `case.sells_again` | The unit of `cancel_order/case.cancels`, whose order was cancelled | The customer orders the unit again | `end.placed` |
