# CR_0 · View unit

## Non-authoritative

> Anyone who signs in sees a unit's item and barcode, and never who ordered it.

## Authoritative

### What the caller does

1. `input.start` · The shopkeeper, the warehouse or a shopper web_contacts vouches for names a unit by its id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `unit` | Unit | The id of a unit the shop holds | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is none of the shopkeeper, the warehouse and a shopper web_contacts vouches for | “Not authorized.” |
| `rule.unit_unknown` | No unit has the id | “No unit has this id.” |

### What happens after the checks pass

1. `step.show` · The shop shows the unit's item and barcode, and announces `event.unit_viewed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.viewed` | Unit viewed | Its item and its barcode | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.views` | The unit of `add_unit/case.on_shelf` | A shopper views it | `end.viewed`: its item and barcode |
| `case.unit_unknown` | An empty shop | The shopper views unit `99` | `rule.unit_unknown` |
| `case.no_name` | Unit `T-001` on the shelf | A person web_contacts does not vouch for views it | `rule.permission` |
