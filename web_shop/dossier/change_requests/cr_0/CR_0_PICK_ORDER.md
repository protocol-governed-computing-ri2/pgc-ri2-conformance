# CR_0 · Pick an order

## Non-authoritative

> The warehouse picks a paid order.

## Authoritative

### What the caller does

1. `input.start` · The warehouse picks a paid order by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `order` | Order | The order's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the warehouse asks | “Not authorized.” |

### What happens after the checks pass

1. `step.pick` · The shop moves the order to picked, and announces `event.order_picked`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.picked` | Order picked | “The order is picked.” | The order moves to picked |
| `end.unknown` | Refused, order unknown | “No order has this id.” | Nothing |
| `end.not_paid` | Refused, not paid | “The order is not paid.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.picks` | The order of `pay_order/case.pays`, paid | The warehouse picks it | `end.picked` |
| `case.unpaid_not_picked` | The order of `place_order/case.orders`, ordered and unpaid | The warehouse picks it | `end.not_paid` |
| `case.shopper_may_not` | The order of `pay_order/case.pays`, paid | The customer picks it | `rule.permission` |
