# CR_0 · List my orders

## Non-authoritative

> A customer lists their own orders.
>
> ## Problem statement · List my orders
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
> 1. `Q4.51` **List my orders.** A customer lists their own orders in the same way.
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
> | `Q10.66` The order of Q10.41 | The customer lists their orders | My orders listed |
> | `Q10.67` The order of Q10.41 | A wallet holder who never joined lists their orders | Refused: "Only a customer may do this. Join the shop first." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List my orders
why: A customer lists their own orders.

# A shopper may list their own orders only as a customer at "joined".
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: list their own orders
    as: customer
    at: joined
  otherwise: "Only a customer may do this. Join the shop first."
  because: a customer sees only their own orders
  from: [Q3.2, Q4.43, Q4.51]

They give:
  stage: {is: text, if left out: nothing, means: "the stage to list, or nothing for every order"}

# "my orders listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: my orders listed
  from: [Q7.1, Q8.5]

# They see the order card of each order that belongs to them, at "ordered", "paid", "picked" or "shipped", narrowed by the stage they give, the oldest first.
They see:
  category: Response
  sees:
    card: order card
    of each: order
    belonging to: them
    stages: [ordered, paid, picked, shipped]
    narrowed by: [stage]
    order: the oldest first
  from: [Q4.51]

# ---- Shared rules that also apply ----
# Order card: The order card shows: order id, unit, stage.
# Most orders in a list: A list must never show more than 100 orders.
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.own_orders:
    title: A customer lists their orders
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {}
    then: my orders listed
    learns: [the order of place_order/case.orders]
    because: they placed it
    from: [Q10.66]
  case.somebody_else:
    title: Another customer's order stays out of the list
    caller: Bachi
    known as: 7a90c2ee
    start: two customers
    request: {}
    then: my orders listed
    learns: []
    because: only the first customer ordered
    from: [Q4.43]
  case.by_stage:
    title: A customer asks for one stage
    caller: Bachi Peachy
    known as: d4b81f37
    start: ordered
    request: {stage: paid}
    then: my orders listed
    learns: []
    because: their only order is not paid
    from: [Q4.51]
  case.cancelled_left_out:
    title: A cancelled order leaves the list
    caller: Bachi Peachy
    known as: d4b81f37
    start: cancelled
    request: {}
    then: my orders listed
    learns: []
    because: the list shows only live orders
    from: [Q4.51]
  case.not_joined:
    title: Somebody who never joined lists nothing
    caller: Bachi
    known as: 7a90c2ee
    start: ordered
    request: {}
    refused by: Who may · shopper
    shows: "Only a customer may do this. Join the shop first."
    because: the shop has no customer with their reference
    from: [Q10.67]
```
