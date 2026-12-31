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

### Rules

```yaml
workflow: Ship an order
why: The shop ships a picked order at once.

# The warehouse may ship an order for anyone, themselves included.
Who may · warehouse:
  category: Grant
  may:
    who: the warehouse
    workflow: ship an order
    for: anyone, themselves included
  because: the warehouse ships by hand, when the shop has not shipped the order itself
  from: [Q3.3, Q3.8, Q4.17]

# It starts when "order paid" is announced.
# An order at "paid" waits for "order picked".
On its own · order paid:
  category: Trigger
  starts when:
    event: order paid
  because: a picked order that is paid for needs nothing more to ship
  from: [Q7.3, Q7.10]

# It starts when "order picked" is announced.
On its own · order picked:
  category: Trigger
  starts when:
    event: order picked
  because: a picked order that is paid for needs nothing more to ship
  from: [Q7.3, Q7.10]

They give:
  order: {is: an order, if left out: we refuse, means: the order's id}

# There must be such an order.
We check · known order:
  category: Guard
  must exist:
    record: order
  otherwise: "No order has this id."
  examples:
    the id "99", which the shop never gave: refused
  from: [Q4.17]

# The order must be at "picked".
We check · picked order:
  category: Guard
  must be at:
    record: order
    stages: [picked]
  otherwise: "The order is not picked."
  examples:
    an order that the shop shipped already: refused
  from: [Q4.26]

# The order moves to "shipped".
# "order shipped" is announced, with the order.
Then, all or nothing:
  category: Action
  moves:
    record: order
    stage: shipped
  announced:
    event: order shipped
    fields: [order]
  from: [Q4.17, Q4.46, Q7.9, Q8.2]

# They see "The order is shipped."
They see:
  category: Response
  says:
    words: "The order is shipped."
  from: [Q4.27]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.shipped_already:
    title: The shop shipped the order before the warehouse did
    caller: Liam Adams
    as: the warehouse
    start: shipped
    request: {order: the order of place_order/case.orders}
    refused by: We check · picked order
    shows: The order is not picked.
    because: the pick shipped it at once
    from: [Q10.53]
  case.unpicked:
    title: Nobody ships an order that waits for the pick
    caller: Liam Adams
    as: the warehouse
    start: paid
    request: {order: the order of place_order/case.orders}
    refused by: We check · picked order
    shows: The order is not picked.
    because: the unit still stands on the shelf
    from: [Q4.26, Q7.3]
  case.unknown_order:
    title: The warehouse names an order that the shop never had
    caller: Liam Adams
    as: the warehouse
    start: an empty shop
    request: {order: "99"}
    refused by: We check · known order
    shows: No order has this id.
    because: nobody ordered anything
    from: [Q4.17]
  case.customer_refused:
    title: A customer ships nothing
    caller: Bachi Peachy
    known as: d4b81f37
    start: shipped
    request: {order: the order of place_order/case.orders}
    refused by: no grant
    shows: Not authorized.
    because: only the warehouse ships by hand
    from: [Q10.54]
```
