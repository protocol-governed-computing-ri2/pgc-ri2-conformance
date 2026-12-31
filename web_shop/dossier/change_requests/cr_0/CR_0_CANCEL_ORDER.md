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

### Rules

```yaml
workflow: Cancel an order
why: A customer cancels an order until they pay.

# A shopper may cancel an order only as a customer at "joined".
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: cancel an order
    as: customer
    at: joined
  otherwise: "Only a customer may do this. Join the shop first."
  because: a customer may cancel their own order until they pay
  from: [Q3.2, Q4.43, Q4.47]

They give:
  order: {is: an order, if left out: we refuse, means: the order's id}

# There must be such an order.
We check · own order:
  category: Guard
  must exist:
    record: order
  otherwise: "You have no such order."
  examples:
    another customer's order: refused with the same words as an id that nobody gave
  from: [Q4.43]

# The order must be at "ordered".
We check · unpaid order:
  category: Guard
  must be at:
    record: order
    stages: [ordered]
  otherwise: "The order is not awaiting payment."
  examples:
    an order that they paid for: refused
  from: [Q4.22, Q4.47]

# The order moves to "cancelled".
# "order cancelled" is announced, with the order.
Then, all or nothing:
  category: Action
  moves:
    record: order
    stage: cancelled
  announced:
    event: order cancelled
    fields: [order]
  from: [Q4.17, Q4.47, Q7.9, Q8.2]

# They see "The order is cancelled."
They see:
  category: Response
  says:
    words: "The order is cancelled."
  from: [Q4.28]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.cancels:
    title: A customer cancels an unpaid order
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {order: the order of place_order/case.orders}
    then: order cancelled
    keeps: {stage: cancelled}
    shows: The order is cancelled.
    because: they have not paid
    from: [Q10.55]
  case.paid:
    title: Nobody cancels a paid order
    caller: Bachi Peachy
    known as: d4b81f37
    start: paid
    request: {order: the order of place_order/case.orders}
    refused by: We check · unpaid order
    shows: The order is not awaiting payment.
    because: the warehouse may pick it at any moment
    from: [Q10.56]
  case.somebody_else:
    title: Nobody cancels another person's order
    caller: Bachi
    known as: 7a90c2ee
    start: two customers
    request: {order: the order of place_order/case.orders}
    refused by: We check · own order
    shows: You have no such order.
    because: it belongs to the first customer
    from: [Q10.57]
  case.warehouse_refused:
    title: The warehouse cancels nothing
    caller: Liam Adams
    as: the warehouse
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: no grant
    shows: "Only a customer may do this. Join the shop first."
    because: nobody cancels in a role
    from: [Q10.28]
  case.not_joined:
    title: Somebody who never joined cancels nothing
    caller: Bachi
    known as: 7a90c2ee
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: Who may · shopper
    shows: "Only a customer may do this. Join the shop first."
    because: the shop has no customer with their reference
    from: [Q10.58]
```
