# CR_3 · Expire an order

## Non-authoritative

> An expired order stays on record.

## Authoritative

### What happens after the checks pass

1. `step.keep` · This amends CR_1's expiry: the shop keeps the order and moves it to cancelled, so its unit may be ordered again. It announces `event.order_expired`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.expired` | Order expired | “The order is expired.” | The order moves to cancelled |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.shopkeeper_expires` | The order of `place_order/case.orders`, ordered | The shopkeeper expires it | `end.expired` |
