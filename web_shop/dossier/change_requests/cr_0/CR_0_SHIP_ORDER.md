# CR_0 · Ship an order

## Non-authoritative

> The shop ships a picked order at once.
>
> ## Problem statement · Ship an order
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
> | `Q4.26` A ship names an order that is not picked | "The order is not picked." |
> | `Q4.27` The order is shipped | "The order is shipped." |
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
> `Q7.3` **Shipping waits for the pick.** When an order is paid or picked, the shop looks at the
> order. It ships the order at once when it stands picked. A paid order waits for the warehouse, so
> the shop takes no step on its payment.
>
> `Q7.10` **Shipping waits for the pick,** as before. The shop now looks at the order's stage.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.53` The order of Q10.50, which the shop shipped | The warehouse ships it by hand | Refused: "The order is not picked." |
> | `Q10.54` The order of Q10.50, which the shop shipped | The customer ships it | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The shop ships an order when it is paid and stands picked. The warehouse may also ship a picked order by hand.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `order` | Order | The order's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the warehouse asks, outside the events | “Not authorized.” |

### What happens after the checks pass

1. `step.ship` · The shop moves the order to shipped, and announces `event.order_shipped`. A shipped order stays on record.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.shipped` | Order shipped | “The order is shipped.” | The order moves to shipped |
| `end.unknown` | Refused, order unknown | “No order has this id.” | Nothing |
| `end.not_picked` | Refused, not picked | “The order is not picked.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.already_shipped` | The order of `pick_order/case.picks`, which the shop shipped | The warehouse ships it by hand | `end.not_picked` |
| `case.shopper_may_not` | The order of `pick_order/case.picks`, which the shop shipped | The customer ships it | `rule.permission` |
