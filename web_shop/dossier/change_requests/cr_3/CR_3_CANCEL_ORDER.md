# CR_3 · Cancel an order

## Non-authoritative

> A cancelled order stays on record.

## Authoritative

### What happens after the checks pass

1. `step.keep` · This amends CR_1's cancel: the shop keeps the order and moves it to cancelled, so its unit may be ordered again. It announces `event.order_cancelled`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.cancelled` | Order cancelled | “The order is cancelled.” | The order moves to cancelled |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.cancels` | The order of `place_order/case.orders`, ordered | The customer cancels | `end.cancelled` |
