# CR_0 · Pick an order

## Non-authoritative

> The warehouse picks a paid order.
>
> ## Problem statement · Pick an order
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
> | When | The person is told |
> | --- | --- |
> | `Q4.24` A pick names an order that is not paid | "The order is not paid." |
> | `Q4.25` The order is picked | "The order is picked." |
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
> | `Q10.50` The order of Q10.47, paid | The warehouse picks it | The order is picked. |
> | `Q10.51` The order of Q10.41, ordered and unpaid | The warehouse picks it | Refused: "The order is not paid." |
> | `Q10.52` The order of Q10.47, paid | The customer picks it | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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
