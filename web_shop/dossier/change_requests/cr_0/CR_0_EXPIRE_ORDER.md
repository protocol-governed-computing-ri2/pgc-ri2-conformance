# CR_0 · Expire an order

## Non-authoritative

> An unpaid order expires after `setting.payment_wait`.
>
> ## Problem statement · Expire an order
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
> `Q4.31` **Values.** The business may change this value without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.32` How long an order waits for payment | 1 hour, 3,600 seconds |
>
> 1. `Q4.48` **Expire.** Time expires an order left unpaid for an hour, and moves it to cancelled.
>    The shopkeeper may also expire an unpaid order by hand.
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
> `Q7.4` **An unpaid order waits an hour.** When an order has stood ordered for an hour, the shop
> cancels it, and its unit may be ordered again. An order paid in time never cancels. A customer who
> orders the unit again starts a new hour.
>
> `Q7.11` **An unpaid order waits an hour,** as before. Time then expires the order.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.61` The order of Q10.41, ordered | The shopkeeper expires it | The order is expired. |
> | `Q10.62` The order of Q10.41, ordered | The customer expires it | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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

1. `step.keep` · The shop keeps the order and moves it to cancelled, so its unit may be ordered again. It announces `event.order_expired`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.expired` | Order expired | “The order is expired.” | The order moves to cancelled |
| `end.unknown` | Refused, order unknown | “No order has this id.” | Nothing |
| `end.not_awaiting` | Refused, not awaiting payment | “The order is not awaiting payment.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.shopkeeper_expires` | The order of `place_order/case.orders`, ordered | The shopkeeper expires it | `end.expired` |
| `case.customer_may_not` | The order of `place_order/case.orders`, ordered | The customer expires it | `rule.permission` |
