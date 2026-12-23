# CR_1 · List the orders

## Non-authoritative

> The shopkeeper and the warehouse list the orders.

## Authoritative

### What the caller does

1. `input.start` · The shopkeeper or the warehouse lists the orders, and may give a stage.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `stage` | Stage | Ordered, paid, picked or shipped | No | List every order | List every order |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopkeeper and the warehouse asks | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The shop shows the orders of that stage, or every order: at most 100, each with its id, unit and stage. It never shows a customer. It announces `event.orders_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Orders listed | The orders | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.warehouse_lists` | The order of `pay_order/case.pays`, paid | The warehouse lists the paid orders | `end.listed` |
| `case.customer_may_not` | The order of `place_order/case.orders` | The customer lists every order | `rule.permission` |
