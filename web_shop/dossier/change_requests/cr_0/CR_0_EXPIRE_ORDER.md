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

### Rules

```yaml
workflow: Expire an order
why: An unpaid order expires, so its unit goes back to the next customer.

# The shopkeeper may expire an order for anyone, themselves included.
Who may · shopkeeper:
  category: Grant
  may:
    who: the shopkeeper
    workflow: expire an order
    for: anyone, themselves included
  because: the shopkeeper may free a unit by hand before the hour does, and it moves no money
  from: [Q3.1, Q3.8, Q4.48]

# It starts when an order has stood at "ordered" for 1 hour.
On its own · unpaid for an hour:
  category: Trigger
  starts when:
    record: order
    stage: ordered
    time: 1 hour
  because: a unit that nobody pays for goes back on the shelf for the next customer
  from: [Q2.2, Q4.32, Q7.4, Q7.11]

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

# The order must be at "ordered".
We check · unpaid order:
  category: Guard
  must be at:
    record: order
    stages: [ordered]
  otherwise: "The order is not awaiting payment."
  examples:
    an order paid in time: it never expires
  from: [Q4.22]

# The order moves to "cancelled".
# "order expired" is announced, with the order.
Then, all or nothing:
  category: Action
  moves:
    record: order
    stage: cancelled
  announced:
    event: order expired
    fields: [order]
  from: [Q4.48, Q7.9, Q8.5]

# They see "The order is expired."
They see:
  category: Response
  says:
    words: "The order is expired."
  from: [Q10.61]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.time_passes:
    title: An order left unpaid for an hour expires
    caller: time
    start: ordered
    request: {order: the order of place_order/case.orders}
    then: order expired
    keeps: {stage: cancelled}
    shows: The order is expired.
    because: nobody paid within the hour
    from: [Q7.4]
  case.by_hand:
    title: The shopkeeper expires an unpaid order
    caller: Isha Adams
    as: the shopkeeper
    start: ordered
    request: {order: the order of place_order/case.orders}
    then: order expired
    keeps: {stage: cancelled}
    shows: The order is expired.
    because: the hour is not over, and the shopkeeper needs the unit
    from: [Q10.61]
  case.own_order:
    title: The shopkeeper may expire an order of their own
    caller: Isha Adams
    as: the shopkeeper
    known as: d4b81f37
    start: ordered
    request: {order: the order of place_order/case.orders}
    then: order expired
    keeps: {stage: cancelled}
    shows: The order is expired.
    because: it moves no money
    from: [Q3.8]
  case.forgotten_customer:
    title: The unpaid order of a forgotten customer still expires
    caller: time
    start: forgotten
    request: {order: the order of place_order/case.orders}
    then: order expired
    keeps: {stage: cancelled}
    shows: The order is expired.
    because: the order stays on record, and its unit goes to the next customer
    from: [Q4.53]
  case.paid:
    title: A paid order never expires
    caller: Isha Adams
    as: the shopkeeper
    start: paid
    request: {order: the order of place_order/case.orders}
    refused by: We check · unpaid order
    shows: The order is not awaiting payment.
    because: the customer paid in time
    from: [Q7.4]
  case.unknown_order:
    title: The shopkeeper names an order that the shop never had
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {order: "99"}
    refused by: We check · known order
    shows: No order has this id.
    because: nobody ordered anything
    from: [Q4.17]
  case.customer_refused:
    title: A customer expires nothing
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {order: the order of place_order/case.orders}
    refused by: no grant
    shows: Not authorized.
    because: a customer cancels their order instead
    from: [Q10.62]
```
