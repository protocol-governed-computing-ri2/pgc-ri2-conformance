# CR_0 · Add item

## Non-authoritative

> The shopkeeper lists a thing the shop sells.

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
