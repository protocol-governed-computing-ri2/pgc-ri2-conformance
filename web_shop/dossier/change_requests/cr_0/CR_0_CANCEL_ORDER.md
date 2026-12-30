# CR_0 · Cancel an order

## Non-authoritative

> A customer cancels an order until they pay.
>
> ## Problem statement · Cancel an order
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
> | `Q4.28` The order is cancelled, and its unit may be ordered again | "The order is cancelled." |
>
> 1. `Q4.47` **Cancel.** A customer cancels an order until they pay. The shop keeps the order and
>    moves it to cancelled, and the unit may be ordered again.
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
> | `Q10.28` The order of Q10.41, ordered | The warehouse cancels it | Refused: "Only a customer may do this. Join the shop first." |
> | `Q10.55` The order of Q10.41, ordered | The customer cancels | The order is cancelled. |
> | `Q10.56` The order of Q10.47, paid | The customer cancels | Refused: "The order is not awaiting payment." |
> | `Q10.57` The order of Q10.41, and a second customer | The second customer cancels it | Refused: "You have no such order." |
> | `Q10.58` The order of Q10.41 | A wallet holder who never joined cancels it | Refused: "Only a customer may do this. Join the shop first." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · A customer cancels their own unpaid order.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `order` | Order | The order's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a signed-in shopper who joined: the shopkeeper, the warehouse, a person nobody vouches for, or a wallet holder who never joined | “Only a customer may do this. Join the shop first.” |

### What happens after the checks pass

1. `step.keep` · The shop keeps the order and moves it to cancelled, so its unit may be ordered again. It announces `event.order_cancelled`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.cancelled` | Order cancelled | “The order is cancelled.” | The order moves to cancelled |
| `end.unknown` | Refused, order unknown | “You have no such order.” | Nothing |
| `end.not_awaiting` | Refused, not awaiting payment | “The order is not awaiting payment.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.cancels` | The order of `place_order/case.orders`, ordered | The customer cancels | `end.cancelled` |
| `case.paid_not_cancelled` | The order of `pay_order/case.pays`, paid | The customer cancels | `end.not_awaiting` |
| `case.another_customer` | The order of `place_order/case.orders`, and a second customer | The second customer cancels it | `end.unknown` |
| `case.not_joined` | The order of `place_order/case.orders` | A wallet holder who never joined cancels it | `rule.permission` |
