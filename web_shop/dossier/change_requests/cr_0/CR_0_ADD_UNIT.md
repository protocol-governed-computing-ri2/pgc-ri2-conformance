# CR_0 · Add unit

## Non-authoritative

> The shopkeeper puts one piece of a listed item on the shelf.
>
> ## Problem statement · Add unit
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
> `Q4.10` **Add a unit.** The shopkeeper puts one unit of a listed item on the shelf, with its barcode.
>
> | Field | Required? | When left out | Valid when |
> | --- | --- | --- | --- |
> | `Q4.11` Item | Yes | Refused | The id of an item of the catalog |
> | `Q4.12` Barcode | Yes | Refused | It holds a character other than a space, and no unit has it |
>
> | When | The person is told |
> | --- | --- |
> | `Q4.13` The barcode is empty | "A unit needs a barcode." |
> | `Q4.14` No item has the id | "No item of the catalog has this id." |
> | `Q4.15` A unit has the barcode | "A unit already has this barcode." |
> | `Q4.16` The unit is on the shelf | "The unit is on the shelf." |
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
> | `Q10.6` The Teapot of Q10.2 | The shopkeeper adds unit `T-001` of the Teapot | The unit is on the shelf |
> | `Q10.7` An empty shop | The shopkeeper adds a unit of item `99` | Refused: "No item of the catalog has this id." |
> | `Q10.8` The unit of Q10.6 | The shopkeeper adds another unit `T-001` | Refused: "A unit already has this barcode." |
> | `Q10.9` The Teapot of Q10.2 | The shopkeeper adds a unit with an empty barcode | Refused: "A unit needs a barcode." |
> | `Q10.24` The Teapot of Q10.2 | The shopper adds a unit of it | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Add unit
why: The shopkeeper puts one piece of a listed item on the shelf.

# The shopkeeper may add a unit.
Who may · shopkeeper:
  category: Grant
  may:
    who: the shopkeeper
    workflow: add a unit
  because: only the shopkeeper stocks the shelf
  from: [Q3.1, Q4.10]

They give:
  item: {is: an item, if left out: we refuse, means: the item's id}
  barcode: {is: text, if left out: we refuse, means: the unit's barcode}

# The barcode must be given.
We check · barcode:
  category: Guard
  must be:
    entry: barcode
    value: given
  otherwise: "A unit needs a barcode."
  from: [Q4.12, Q4.13]

# There must be such an item.
We check · known item:
  category: Guard
  must exist:
    record: item
  otherwise: "No item of the catalog has this id."
  examples:
    the id "99", which the shop never gave: refused
  from: [Q4.11, Q4.14]

# A new unit is saved, at "on shelf", with the item and the barcode.
# "unit added" is announced, with the unit.
Then, all or nothing:
  category: Action
  saved:
    record: unit
    stage: on shelf
    fields: [item, barcode]
  announced:
    event: unit added
    fields: [unit]
  from: [Q4.10, Q7.1, Q8.2]

# They see "The unit is on the shelf."
They see:
  category: Response
  says:
    words: "The unit is on the shelf."
  from: [Q4.16]

# ---- Shared rules that also apply ----
# Same barcode: A barcode is the same as another when only letter case or the spaces at either end differ, and we keep each as given.
# One barcode for each unit: Two units must never hold the same barcode.
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.on_shelf:
    title: The shopkeeper puts a unit on the shelf
    caller: Isha Adams
    as: the shopkeeper
    start: one item
    request: {item: the item of add_item/case.lists, barcode: T-001}
    then: unit added
    keeps: {item: the item of add_item/case.lists, barcode: T-001, stage: on shelf}
    shows: The unit is on the shelf.
    because: the item is in the catalog, and no unit has the barcode
    from: [Q10.6]
  case.unknown_item:
    title: A unit belongs to a listed item
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {item: "99", barcode: T-001}
    refused by: We check · known item
    shows: No item of the catalog has this id.
    because: the catalog is empty
    from: [Q10.7]
  case.barcode_taken:
    title: No two units share a barcode
    caller: Isha Adams
    as: the shopkeeper
    start: one unit
    request: {item: the item of add_item/case.lists, barcode: T-001}
    refused by: One barcode for each unit
    shows: A unit already has this barcode.
    because: the barcode names one unit
    from: [Q10.8]
  case.same_barcode:
    title: Letter case and outer spaces make no other barcode
    caller: Isha Adams
    as: the shopkeeper
    start: one unit
    request: {item: the item of add_item/case.lists, barcode: " t-001 "}
    refused by: One barcode for each unit
    shows: A unit already has this barcode.
    because: the shop compares barcodes without them
    from: [Q5.1]
  case.no_barcode:
    title: A unit needs a barcode
    caller: Isha Adams
    as: the shopkeeper
    start: one item
    request: {item: the item of add_item/case.lists, barcode: ""}
    refused by: We check · barcode
    shows: A unit needs a barcode.
    because: the barcode is empty
    from: [Q10.9]
  case.shopper_refused:
    title: A shopper stocks no shelf
    caller: Bachi Peachy
    known as: d4b81f37
    start: one item
    request: {item: the item of add_item/case.lists, barcode: T-001}
    refused by: no grant
    shows: Not authorized.
    because: only the shopkeeper does
    from: [Q10.24]
```
