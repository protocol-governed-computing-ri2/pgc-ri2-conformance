# CR_0 · View unit

## Non-authoritative

> Anyone who signs in sees a unit's item and barcode, and never who ordered it.
>
> ## Problem statement · View unit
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
> `Q4.29` **View a unit.** The shopkeeper, the warehouse, or a shopper web_contacts vouches for sees
> a unit's item and barcode.
>
> | When | The person is told |
> | --- | --- |
> | `Q4.30` The unit is shown | Its item and its barcode |
>
> 1. `Q4.49` **View a unit** now shows the unit's item and barcode. A unit on its own has no order
>    stage.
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
> | `Q10.21` An empty shop | A shopper views unit `99` | Refused: "No unit has this id." |
> | `Q10.29` The unit of Q10.6 | A person nobody vouches for views it | Refused: "Not authorized." |
> | `Q10.63` The unit of Q10.6 | A shopper views it | Unit viewed |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: View unit
why: Anyone who signs in sees a unit's item and barcode, and never who ordered it.

# The shopkeeper may view a unit.
Who may · shopkeeper:
  category: Grant
  may:
    who: the shopkeeper
    workflow: view a unit
  because: the shopkeeper stocks the shelf
  from: [Q4.29]

# The warehouse may view a unit.
Who may · warehouse:
  category: Grant
  may:
    who: the warehouse
    workflow: view a unit
  because: the warehouse finds the unit to pick
  from: [Q4.29]

# A shopper may view a unit.
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: view a unit
  because: a shopper looks at a unit before they order it
  from: [Q3.2, Q4.29]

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
  from: [Q4.19, Q10.21]

# "unit viewed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: unit viewed
  from: [Q7.1, Q8.2]

# They see the unit card.
They see:
  category: Response
  sees:
    card: unit card
  from: [Q4.30, Q4.49, Q6.5]

# ---- Shared rules that also apply ----
# Unit card: The unit card shows: item, barcode.
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.shopper_views:
    title: A shopper looks at a unit
    caller: Bachi Peachy
    known as: d4b81f37
    start: one unit
    request: {unit: the unit of add_unit/case.on_shelf}
    then: unit viewed
    learns: {item: the item of add_item/case.lists, barcode: T-001}
    because: web_contacts vouches for them, and they need not join to look
    from: [Q10.63]
  case.shopkeeper_views:
    title: The shopkeeper looks at a unit
    caller: Isha Adams
    as: the shopkeeper
    start: one unit
    request: {unit: the unit of add_unit/case.on_shelf}
    then: unit viewed
    learns: {item: the item of add_item/case.lists, barcode: T-001}
    because: they put it on the shelf
    from: [Q4.29]
  case.warehouse_views:
    title: The warehouse looks at an ordered unit, and learns no customer
    caller: Liam Adams
    as: the warehouse
    start: ordered
    request: {unit: the unit of add_unit/case.on_shelf}
    then: unit viewed
    learns: {item: the item of add_item/case.lists, barcode: T-001}
    because: the view never shows who ordered it
    from: [Q4.29, Q6.5]
  case.unknown_unit:
    title: The shop holds no such unit
    caller: Bachi Peachy
    known as: d4b81f37
    start: an empty shop
    request: {unit: "99"}
    refused by: We check · known unit
    shows: No unit has this id.
    because: no unit is on the shelf
    from: [Q10.21]
  case.nobody_vouches:
    title: A person for whom nobody vouches sees nothing
    caller: nobody
    start: one unit
    request: {unit: the unit of add_unit/case.on_shelf}
    refused by: no grant
    shows: Not authorized.
    because: a person with no wallet has no name here
    from: [Q10.29]
```
