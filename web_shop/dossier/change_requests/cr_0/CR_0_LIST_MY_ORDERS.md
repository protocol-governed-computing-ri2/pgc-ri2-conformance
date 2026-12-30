# CR_0 · List my orders

## Non-authoritative

> A customer lists their own orders.
>
> ## Problem statement · List my orders
>
> The [parent](CR_0_PARENT_WEB_SHOP.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.51` **List my orders.** A customer lists their own orders in the same way.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> None of its own.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.66` The order of Q10.41 | The customer lists their orders | My orders listed |
> | `Q10.67` The order of Q10.41 | A wallet holder who never joined lists their orders | Refused: "Only a customer may do this. Join the shop first." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.lists` | The order of `place_order/case.orders` | The customer lists their orders | `end.listed` |
| `case.not_joined` | The order of `place_order/case.orders` | A wallet holder who never joined lists their orders | `rule.permission` |
