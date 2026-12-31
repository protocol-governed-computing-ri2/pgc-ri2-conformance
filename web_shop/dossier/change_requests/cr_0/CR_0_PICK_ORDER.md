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

### Rules

```yaml
workflow: Pick an order
why: The warehouse picks a paid order.

# The warehouse may pick an order for anyone, themselves included.
Who may · warehouse:
  category: Grant
  may:
    who: the warehouse
    workflow: pick an order
    for: anyone, themselves included
  because: the warehouse holds the units, and each step follows what the customer already did
  from: [Q3.3, Q3.8, Q4.46]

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

# The order must be at "paid".
We check · paid order:
  category: Guard
  must be at:
    record: order
    stages: [paid]
  otherwise: "The order is not paid."
  examples:
    an order that waits for its payment: refused
  from: [Q4.24]

# The order moves to "picked".
# "order picked" is announced, with the order.
Then, all or nothing:
  category: Action
  moves:
    record: order
    stage: picked
  announced:
    event: order picked
    fields: [order]
  from: [Q4.17, Q4.46, Q7.9, Q8.2]

# They see "The order is picked."
They see:
  category: Response
  says:
    words: "The order is picked."
  from: [Q4.25]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.picks:
    title: The warehouse picks a paid order, and the shop ships it
    caller: Liam Adams
    as: the warehouse
    start: paid
    request: {order: the order of place_order/case.orders}
    then: order picked
    keeps: {stage: picked}
    shows: The order is picked.
    follows: [order shipped]
    because: shipping waited for the pick
    from: [Q10.50, Q7.3]
  case.own_order:
    title: The warehouse may pick an order of their own
    caller: Liam Adams
    as: the warehouse
    known as: d4b81f37
    start: paid
    request: {order: the order of place_order/case.orders}
    then: order picked
    keeps: {stage: picked}
    shows: The order is picked.
    follows: [order shipped]
    because: they paid like everybody else, and picking moves no money
    from: [Q3.8]
  case.unpaid:
    title: Nobody picks an unpaid order
    caller: Liam Adams
    as: the warehouse
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: We check · paid order
    shows: The order is not paid.
    because: the order waits for its payment
    from: [Q10.51]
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
    title: A customer picks nothing
    caller: Bachi Peachy
    known as: d4b81f37
    start: paid
    request: {order: the order of place_order/case.orders}
    refused by: no grant
    shows: Not authorized.
    because: only the warehouse picks
    from: [Q10.52]
```
