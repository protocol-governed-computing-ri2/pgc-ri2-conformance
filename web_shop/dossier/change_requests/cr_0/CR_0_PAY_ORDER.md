# CR_0 · Pay for an order

## Non-authoritative

> Payment moves no money.
>
> ## Problem statement · Pay for an order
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
> | `Q4.23` The order is paid | "The order is paid." |
>
> 1. `Q4.45` **Pay.** Payment still moves no money.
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
> | `Q10.26` The order of Q10.41, ordered | The shopkeeper pays for it | Refused: "Only a customer may do this. Join the shop first." |
> | `Q10.47` The order of Q10.41, ordered | The customer pays | The order is paid. |
> | `Q10.48` The order of Q10.47, paid | The customer pays again | Refused: "The order is not awaiting payment." |
> | `Q10.49` The order of Q10.41, and a second customer | The second customer pays for it | Refused: "You have no such order." |
> | `Q10.59` The order of Q10.41 | A wallet holder who never joined pays | Refused: "Only a customer may do this. Join the shop first." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Pay for an order
why: Payment moves no money.

# A shopper may pay for an order only as a customer at "joined".
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: pay for an order
    as: customer
    at: joined
  otherwise: "Only a customer may do this. Join the shop first."
  because: a customer pays for their own order
  from: [Q3.2, Q4.43]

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
    an order that they paid for already: refused
  from: [Q4.22]

# The order moves to "paid".
# "order paid" is announced, with the order.
Then, all or nothing:
  category: Action
  moves:
    record: order
    stage: paid
  announced:
    event: order paid
    fields: [order]
  from: [Q4.17, Q4.45, Q7.9, Q8.2]

# They see "The order is paid."
They see:
  category: Response
  says:
    words: "The order is paid."
  from: [Q4.23]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.pays:
    title: A customer pays for their order
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {order: the order of place_order/case.orders}
    then: order paid
    keeps: {stage: paid}
    shows: The order is paid.
    because: the order then waits for the warehouse, so nothing follows yet
    from: [Q10.47, Q7.3]
  case.twice:
    title: Nobody pays twice
    caller: Bachi Peachy
    known as: d4b81f37
    start: paid
    request: {order: the order of place_order/case.orders}
    refused by: We check · unpaid order
    shows: The order is not awaiting payment.
    because: the order is paid
    from: [Q10.48]
  case.expired:
    title: Nobody pays for an expired order
    caller: Bachi Peachy
    known as: d4b81f37
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, expire_order/case.time_passes]
    request: {order: the order of place_order/case.orders}
    refused by: We check · unpaid order
    shows: The order is not awaiting payment.
    because: its hour is over, and its unit is free
    from: [Q4.22, Q7.4]
  case.somebody_else:
    title: Nobody pays for another person's order
    caller: Bachi
    known as: 7a90c2ee
    start: two customers
    request: {order: the order of place_order/case.orders}
    refused by: We check · own order
    shows: You have no such order.
    because: it belongs to the first customer
    from: [Q10.49]
  case.unknown_order:
    title: An id that nobody gave gets the same words
    caller: Bachi Peachy
    known as: d4b81f37
    start: one customer
    request: {order: "99"}
    refused by: We check · own order
    shows: You have no such order.
    because: the words never tell whether somebody else has it
    from: [Q4.43]
  case.shopkeeper_refused:
    title: The shopkeeper pays for nothing
    caller: Isha Adams
    as: the shopkeeper
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: no grant
    shows: "Only a customer may do this. Join the shop first."
    because: nobody pays in a role
    from: [Q10.26]
  case.not_joined:
    title: Somebody who never joined pays for nothing
    caller: Bachi
    known as: 7a90c2ee
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: Who may · shopper
    shows: "Only a customer may do this. Join the shop first."
    because: the shop has no customer with their reference
    from: [Q10.59]
```
