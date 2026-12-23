# CR_0 · View unit

## Non-authoritative

> Anyone who signs in sees where a unit stands, and never who ordered it.

## Authoritative

### What the caller does

1. `input.start` · Anyone who gives a name the shop knows names a unit by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller gives no name the shop knows | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |

### What happens after the checks pass

1. `step.show` · The shop shows the unit's barcode and its stage, and announces `event.unit_viewed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.viewed` | Unit viewed | Its barcode and its stage | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.views` | Unit `T-001` on the shelf | The shopper views it | `end.viewed`: its barcode and stage |
| `case.unit_unknown` | An empty shop | The shopper views unit `99` | `rule.unit_unknown` |
| `case.no_name` | Unit `T-001` on the shelf | A person who gives no name views it | `rule.permission` |
