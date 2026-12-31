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

### Rules

```yaml
workflow: List the orders
why: The shopkeeper and the warehouse list the orders.

# The shopkeeper may list the orders for anyone.
Who may · shopkeeper:
  category: Grant
  may:
    who: the shopkeeper
    workflow: list the orders
    for: anyone
  because: the shopkeeper sees what sold
  from: [Q3.1, Q4.50]

# The warehouse may list the orders for anyone.
Who may · warehouse:
  category: Grant
  may:
    who: the warehouse
    workflow: list the orders
    for: anyone
  because: the warehouse finds what to pick
  from: [Q4.50]

They give:
  stage: {is: text, if left out: nothing, means: "the stage to list, or nothing for every order"}

# "orders listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: orders listed
  from: [Q7.1, Q8.5]

# They see the order card of each order, at "ordered", "paid", "picked" or "shipped", narrowed by the stage they give, the oldest first.
They see:
  category: Response
  sees:
    card: order card
    of each: order
    stages: [ordered, paid, picked, shipped]
    narrowed by: [stage]
    order: the oldest first
  from: [Q4.50]

# ---- Shared rules that also apply ----
# Order card: The order card shows: order id, unit, stage.
# Most orders in a list: A list must never show more than 100 orders.
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.paid_orders:
    title: The warehouse lists the paid orders
    caller: Liam Adams
    as: the warehouse
    start: paid
    request: {stage: paid}
    then: orders listed
    learns: [the order of place_order/case.orders]
    because: the customer paid, and the warehouse picks next
    from: [Q10.64]
  case.every_order:
    title: Without a stage, the list holds every live order
    caller: Isha Adams
    as: the shopkeeper
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, pay_order/case.pays]
    request: {}
    then: orders listed
    learns: [the order of place_order/case.orders]
    because: the shop has one order
    from: [Q4.50]
  case.none_at_a_stage:
    title: A stage at which no order stands gives an empty list
    caller: Liam Adams
    as: the warehouse
    start: ordered
    request: {stage: paid}
    then: orders listed
    learns: []
    because: the only order waits for its payment
    from: [Q4.50]
  case.unknown_stage:
    title: A stage that does not exist gives an empty list
    caller: Liam Adams
    as: the warehouse
    start: ordered
    request: {stage: lost}
    then: orders listed
    learns: []
    because: no order stands there
    from: [Q4.50]
  case.cancelled_left_out:
    title: No list shows a cancelled order
    caller: Isha Adams
    as: the shopkeeper
    start: cancelled
    request: {}
    then: orders listed
    learns: []
    because: it stays on record, and nobody works on it any more
    from: [Q4.50]
  case.customer_refused:
    title: A customer never lists everybody's orders
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {}
    refused by: no grant
    shows: Not authorized.
    because: a customer sees only their own
    from: [Q10.65]
```
