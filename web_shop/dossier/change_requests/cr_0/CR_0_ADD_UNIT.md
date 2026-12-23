# CR_0 · Add unit

## Non-authoritative

> The shopkeeper puts one piece of a listed item on the shelf.

## Authoritative

### What the caller does

1. `input.start` · The shopkeeper puts one unit of a listed item on the shelf, with its barcode.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `item` | Item | The id of an item of the catalog | Yes | Refused | Refused |
| `barcode` | Barcode | Text with a character other than a space | Yes | `rule.has_barcode` | `rule.has_barcode` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopkeeper asks | “Not authorized.” |
| `rule.has_barcode` | The barcode is empty | “A unit needs a barcode.” |
| `rule.item_not_listed` | No item has the id | “No item of the catalog has this id.” |
| `rule.barcode_in_use` | A unit has the barcode, as `policy.same_record` says | “A unit already has this barcode.” |

### What happens after the checks pass

1. `step.shelve` · The shop puts the unit on the shelf with no customer, and announces `event.unit_added`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.on_shelf` | Unit added | “The unit is on the shelf.” | A new unit, on shelf |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.on_shelf` | The Teapot listed | The shopkeeper adds unit `T-001` of the Teapot | `end.on_shelf` |
| `case.item_not_listed` | An empty shop | The shopkeeper adds a unit of item `99` | `rule.item_not_listed` |
| `case.barcode_in_use` | Unit `T-001` on the shelf | The shopkeeper adds another unit `T-001` | `rule.barcode_in_use` |
| `case.needs_barcode` | The Teapot listed | The shopkeeper adds a unit with an empty barcode | `rule.has_barcode` |
| `case.shopper_may_not` | The Teapot listed | The shopper adds a unit of it | `rule.permission` |
