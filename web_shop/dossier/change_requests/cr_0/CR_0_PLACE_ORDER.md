# CR_0 · Place an order

## Non-authoritative

> A customer orders a unit nobody has ordered.
>
> ## Problem statement · Place an order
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
> | Field | Required? | When left out | Valid when |
> | --- | --- | --- | --- |
> | `Q4.18` Unit, for an order | Yes | Refused | The id of a unit the shop holds |
>
> | When | The person is told |
> | --- | --- |
> | `Q4.21` The unit is ordered | "The unit is ordered for you." |
>
> 1. `Q4.44` **Place an order.** A customer orders a unit nobody has ordered. For any other unit
>    they hear "This unit is already ordered."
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
> | `Q10.41` The unit of Q10.6, and the customer of Q10.37 | The customer orders the unit | The unit is ordered for you. |
> | `Q10.42` The order of Q10.41, and a second customer | The second customer orders the same unit | Refused: "This unit is already ordered." |
> | `Q10.43` The customer of Q10.37, and no units | The customer orders unit `99` | Refused: "No unit has this id." |
> | `Q10.44` The unit of Q10.6, and no customers | A wallet holder orders before joining | Refused: "Only a customer may do this. Join the shop first." |
> | `Q10.45` The unit of Q10.6 | The warehouse orders the unit | Refused: "Only a customer may do this. Join the shop first." |
> | `Q10.60` The unit of Q10.55, whose order was cancelled | The customer orders the unit again | The unit is ordered for you. |
> | `Q10.71` A unit on the shelf, and the customer of Q10.37, forgotten | The person orders the unit | Refused: "Only a customer may do this. Join the shop first." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Place an order
why: A customer orders a unit nobody has ordered.

# A shopper may place an order only as a customer at "joined".
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: place an order
    as: customer
    at: joined
  otherwise: "Only a customer may do this. Join the shop first."
  because: only a customer orders, and the order is theirs alone
  from: [Q2.5, Q3.2, Q4.43]

They give:
  unit: {is: a unit, if left out: we refuse, means: the unit's id}

# There must be such a unit.
We check · known unit:
  category: Guard
  must exist:
    record: unit
  otherwise: "No unit has this id."
  examples:
    the id "99", which the shop never gave: refused
  from: [Q4.18, Q4.19]

# A new order is saved, at "ordered", with the unit and the customer.
# "order placed" is announced, with the order.
Then, all or nothing:
  category: Action
  saved:
    record: order
    stage: ordered
    fields: [unit, customer]
  announced:
    event: order placed
    fields: [order]
  from: [Q4.40, Q4.43, Q4.44, Q7.9, Q8.2]

# They see "The unit is ordered for you."
They see:
  category: Response
  says:
    words: "The unit is ordered for you."
  from: [Q4.21]

# ---- Shared rules that also apply ----
# One live order for each unit: Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.orders:
    title: A customer orders a unit
    caller: Bachi Peachy
    known as: d4b81f37
    start: a customer and a unit
    request: {unit: the unit of add_unit/case.on_shelf}
    then: order placed
    keeps: {unit: the unit of add_unit/case.on_shelf, customer: the customer of join_shop/case.joins, stage: ordered}
    shows: The unit is ordered for you.
    because: nobody has ordered the unit
    from: [Q10.41]
  case.taken:
    title: Nobody orders a unit that somebody ordered
    caller: Bachi
    known as: 7a90c2ee
    start: two customers
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: One live order for each unit
    shows: This unit is already ordered.
    because: the first customer's order holds it
    from: [Q10.42]
  case.sold:
    title: A shipped unit never sells again
    caller: Bachi Peachy
    known as: d4b81f37
    start: shipped
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: One live order for each unit
    shows: This unit is already ordered.
    because: a shipped order stays on record and holds its unit
    from: [Q4.46]
  case.unknown_unit:
    title: The shop holds no such unit
    caller: Bachi Peachy
    known as: d4b81f37
    start: one customer
    request: {unit: "99"}
    refused by: We check · known unit
    shows: No unit has this id.
    because: no unit is on the shelf
    from: [Q10.43]
  case.not_joined:
    title: A wallet holder joins before they order
    caller: Bachi Peachy
    known as: d4b81f37
    start: one unit
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: Who may · shopper
    shows: "Only a customer may do this. Join the shop first."
    because: the shop has no customer with their reference
    from: [Q10.44]
  case.warehouse_refused:
    title: The warehouse orders nothing
    caller: Liam Adams
    as: the warehouse
    start: one unit
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: no grant
    shows: "Only a customer may do this. Join the shop first."
    because: nobody orders in a role
    from: [Q10.45]
  case.again:
    title: A cancelled order frees its unit
    caller: Bachi Peachy
    known as: d4b81f37
    start: cancelled
    request: {unit: the unit of add_unit/case.on_shelf}
    then: order placed
    keeps: {unit: the unit of add_unit/case.on_shelf, customer: the customer of join_shop/case.joins, stage: ordered}
    shows: The unit is ordered for you.
    because: no live order holds the unit
    from: [Q10.60]
  case.after_expiry:
    title: An expired order frees its unit for the next customer
    caller: Bachi
    known as: 7a90c2ee
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, join_shop/case.second_person, expire_order/case.time_passes]
    request: {unit: the unit of add_unit/case.on_shelf}
    then: order placed
    keeps: {unit: the unit of add_unit/case.on_shelf, customer: the customer of join_shop/case.second_person, stage: ordered}
    shows: The unit is ordered for you.
    because: nobody paid within the hour
    from: [Q2.2, Q7.4]
  case.forgotten:
    title: A forgotten person orders nothing
    caller: Bachi Peachy
    known as: d4b81f37
    start: forgotten
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: Who may · shopper
    shows: "Only a customer may do this. Join the shop first."
    because: the shop erased their reference
    from: [Q10.71]
```
