# CR_0 · List the orders

## Non-authoritative

> The shopkeeper and the warehouse list the orders.
>
> ## Problem statement · List the orders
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
> 1. `Q4.50` **List the orders.** The shopkeeper and the warehouse list the orders, at most 100,
>    each with its id, unit and stage. The list never shows a customer.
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
> | `Q10.64` The order of Q10.47, paid | The warehouse lists the paid orders | Orders listed |
> | `Q10.65` The order of Q10.41 | The customer lists every order | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.warehouse_lists` | The order of `pay_order/case.pays`, paid | The warehouse lists the paid orders | `end.listed` |
| `case.customer_may_not` | The order of `place_order/case.orders` | The customer lists every order | `rule.permission` |
