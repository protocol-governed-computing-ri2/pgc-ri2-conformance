# CR_0 · Ship an order

## Non-authoritative

> The shop ships a picked order at once.

## Authoritative

### What the caller does

1. `input.start` · The shop ships an order when it is paid and stands picked. The warehouse may also ship a picked order by hand.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `order` | Order | The order's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the warehouse asks, outside the events | “Not authorized.” |

### What happens after the checks pass

1. `step.ship` · The shop moves the order to shipped, and announces `event.order_shipped`. A shipped order stays on record.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.shipped` | Order shipped | “The order is shipped.” | The order moves to shipped |
| `end.unknown` | Refused, order unknown | “No order has this id.” | Nothing |
| `end.not_picked` | Refused, not picked | “The order is not picked.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.already_shipped` | The order of `pick_order/case.picks`, which the shop shipped | The warehouse ships it by hand | `end.not_picked` |
| `case.shopper_may_not` | The order of `pick_order/case.picks`, which the shop shipped | The customer ships it | `rule.permission` |
