# CR_1 · List my orders

## Non-authoritative

> A customer lists their own orders.

## Authoritative

### What the caller does

1. `input.start` · A customer lists their own orders, and may give a stage.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `stage` | Stage | Ordered, paid, picked or shipped | No | List every order | List every order |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a signed-in shopper who joined: the shopkeeper, the warehouse, a person nobody vouches for, or a wallet holder who never joined | “Only a customer may do this. Join the shop first.” |

### What happens after the checks pass

1. `step.list` · The shop shows the customer's own orders, in the same way as the list of orders. It announces `event.my_orders_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | My orders listed | Their orders | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.lists` | The order of `place_order/case.orders` | The customer lists their orders | `end.listed` |
| `case.not_joined` | The order of `place_order/case.orders` | A wallet holder who never joined lists their orders | `rule.permission` |
