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

### What the caller does

1. `input.start` · The shopkeeper gives the item's title and price.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `title` | Title | Text with a character other than a space | Yes | `rule.has_title` | `rule.has_title` |
| `price` | Price | A whole number of pence, such as `2400` for £24 | Yes | `rule.price_in_pence` | `rule.price_in_pence` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopkeeper asks | “Not authorized.” |
| `rule.has_title` | The title is empty | “An item needs a title.” |
| `rule.price_in_pence` | The price is not a whole number of pence | “A price is a whole number of pence, such as 2400.” |
| `rule.title_in_use` | An item of the catalog has the title, as `policy.same_record` says | “This item is already in the catalog.” |

### What happens after the checks pass

1. `step.list` · The shop lists the item in the catalog with its title and price, and announces `event.item_added`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Item added | “The item is listed.” | A new item |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.lists` | An empty shop | The shopkeeper adds the Teapot at `2400` | `end.listed` |
| `case.needs_title` | An empty shop | The shopkeeper adds an item with an empty title | `rule.has_title` |
| `case.price_in_pence` | An empty shop | The shopkeeper adds the Teapot at `cheap` | `rule.price_in_pence` |
| `case.title_in_use` | The Teapot listed | The shopkeeper adds the Teapot again | `rule.title_in_use` |
| `case.shopper_may_not` | An empty shop | The shopper adds the Teapot | `rule.permission` |
