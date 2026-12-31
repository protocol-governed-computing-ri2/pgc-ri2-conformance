# CR_0 · Add item

## Non-authoritative

> The shopkeeper lists a thing the shop sells.
>
> ## Problem statement · Add item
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
> `Q4.2` **Add an item.** The shopkeeper gives the item's title and price.
>
> | Field | Required? | When left out | Valid when |
> | --- | --- | --- | --- |
> | `Q4.3` Title | Yes | Refused | It holds a character other than a space, and no item of the catalog has it |
> | `Q4.4` Price | Yes | Refused | A whole number of pence, such as `2400` for £24 |
>
> | When | The person is told |
> | --- | --- |
> | `Q4.6` The title is empty | "An item needs a title." |
> | `Q4.7` The price is not a whole number of pence | "A price is a whole number of pence, such as 2400." |
> | `Q4.8` An item of the catalog has the title | "This item is already in the catalog." |
> | `Q4.9` The item is listed | "The item is listed." |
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
> | `Q10.2` An empty shop | The shopkeeper adds the Teapot at `2400` | The item is listed |
> | `Q10.3` An empty shop | The shopkeeper adds an item with an empty title | Refused: "An item needs a title." |
> | `Q10.4` An empty shop | The shopkeeper adds the Teapot at `cheap` | Refused: "A price is a whole number of pence, such as 2400." |
> | `Q10.5` The Teapot of Q10.2 | The shopkeeper adds the Teapot again | Refused: "This item is already in the catalog." |
> | `Q10.22` An empty shop | The shopper adds the Teapot | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Add item
why: The shopkeeper lists a thing the shop sells.

# The shopkeeper may add an item.
Who may · shopkeeper:
  category: Grant
  may:
    who: the shopkeeper
    workflow: add an item
  because: only the shopkeeper changes the catalog
  from: [Q3.1, Q4.2]

They give:
  title: {is: text, if left out: we refuse, means: "the item's title, as the catalog shows it"}
  price: {is: a price, if left out: we refuse, means: "the item's price, in pence, such as 2400 for £24"}

# The title must be given.
We check · title:
  category: Guard
  must be:
    entry: title
    value: given
  otherwise: "An item needs a title."
  from: [Q4.3, Q4.6]

# A new item is saved, at "listed", with the title and the price.
# "item added" is announced, with the item.
Then, all or nothing:
  category: Action
  saved:
    record: item
    stage: listed
    fields: [title, price]
  announced:
    event: item added
    fields: [item]
  from: [Q4.2, Q7.1, Q8.2]

# They see "The item is listed."
They see:
  category: Response
  says:
    words: "The item is listed."
  from: [Q4.9]

# ---- Shared rules that also apply ----
# Price: A price has only digits and no 0 at the start.
# Same title: A title is the same as another when only letter case or the spaces at either end differ, and we keep each as given.
# One title for each item: Two items must never hold the same title.
# Nobody is both shopkeeper and warehouse: Nobody may hold the roles shopkeeper and warehouse together.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.lists:
    title: The shopkeeper lists an item
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {title: Teapot, price: "2400"}
    then: item added
    keeps: {title: Teapot, price: "2400", stage: listed}
    shows: The item is listed.
    because: no item of the catalog has this title
    from: [Q10.2]
  case.no_title:
    title: An item needs a title
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {title: "", price: "2400"}
    refused by: We check · title
    shows: An item needs a title.
    because: nobody could find an item without one
    from: [Q10.3]
  case.price_in_words:
    title: A price is a number
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {title: Teapot, price: cheap}
    refused by: Price
    shows: "A price is a whole number of pence, such as 2400."
    because: cheap is no number of pence
    from: [Q10.4]
  case.no_price:
    title: An item needs a price
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {title: Teapot, price: ""}
    refused by: Price
    shows: "A price is a whole number of pence, such as 2400."
    because: the shop gives nothing away
    from: [Q4.4]
  case.listed_before:
    title: No two items share a title
    caller: Isha Adams
    as: the shopkeeper
    start: one item
    request: {title: Teapot, price: "3000"}
    refused by: One title for each item
    shows: This item is already in the catalog.
    because: another price makes no other item
    from: [Q10.5]
  case.same_title:
    title: Letter case and outer spaces make no other title
    caller: Isha Adams
    as: the shopkeeper
    start: one item
    request: {title: " teapot ", price: "2400"}
    refused by: One title for each item
    shows: This item is already in the catalog.
    because: the shop compares titles without them
    from: [Q5.1]
  case.shopper_refused:
    title: A shopper changes no catalog
    caller: Bachi Peachy
    known as: d4b81f37
    start: an empty shop
    request: {title: Teapot, price: "2400"}
    refused by: no grant
    shows: Not authorized.
    because: only the shopkeeper does
    from: [Q10.22]
```
