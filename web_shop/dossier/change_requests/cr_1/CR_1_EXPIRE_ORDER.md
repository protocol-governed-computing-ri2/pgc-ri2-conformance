# CR_1 · Expire an order

## Non-authoritative

> An unpaid order expires after `setting.payment_wait`.

## Authoritative

### What the caller does

1. `input.start` · The shop expires an order left unpaid for `setting.payment_wait`. The shopkeeper may also expire an unpaid order by hand.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `order` | Order | The order's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopkeeper asks, outside the deadline | “Not authorized.” |

### What happens after the checks pass

1. `step.delete` · The shop deletes the order, so the unit may be ordered again, and announces `event.order_expired`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.expired` | Order expired | “The order is expired.” | The order is deleted |
| `end.unknown` | Refused, order unknown | “No order has this id.” | Nothing |
| `end.not_awaiting` | Refused, not awaiting payment | “The order is not awaiting payment.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.shopkeeper_expires` | The order of `place_order/case.orders`, ordered | The shopkeeper expires it | `end.expired` |
| `case.customer_may_not` | The order of `place_order/case.orders`, ordered | The customer expires it | `rule.permission` |
