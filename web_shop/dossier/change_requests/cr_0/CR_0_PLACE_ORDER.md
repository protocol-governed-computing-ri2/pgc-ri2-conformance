# CR_0 · Place order

## Non-authoritative

> A recorded customer claims one unit on the shelf.

## Authoritative

### What the caller does

1. `input.start` · The shopper names one unit by its id, and orders it under their wallet address.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |
| `customer` | Customer | The wallet address of a customer the shop recorded | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopper asks | “Not authorized.” |
| `rule.no_wallet` | No customer has the wallet address | “An order needs a recorded customer, who holds a wallet.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |
| `rule.not_on_shelf` | The unit is not on the shelf | “The unit is not on the shelf.” |

### What happens after the checks pass

1. `step.order` · The shop moves the unit to ordered, keeps its customer, and announces `event.order_placed`. The wait for payment starts, as `policy.unpaid_waits` says.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.ordered` | Order placed | “The unit is ordered for you.” | The unit stands ordered, for the customer |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.orders` | Unit `T-001` on the shelf, and the customer `7be2c41d` recorded | The shopper orders it under `7be2c41d` | `end.ordered` |
| `case.already_ordered` | Unit `T-001` ordered | The shopper orders it again | `rule.not_on_shelf` |
| `case.unit_unknown` | The customer `7be2c41d` recorded | The shopper orders unit `99` | `rule.unit_unknown` |
| `case.warehouse_may_not` | Unit `T-001` on the shelf | The warehouse orders it | `rule.permission` |
| `case.no_wallet` | Unit `T-001` on the shelf | A shopper orders it under `0c93aa5f` | `rule.no_wallet` |
| `case.sells_again` | The order of `T-001` cancelled | The shopper orders the unit again | `end.ordered` |
