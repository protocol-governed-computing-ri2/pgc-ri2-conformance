# CR_1 · View a unit

## Non-authoritative

> A unit on its own has no order stage.

## Authoritative

### What the caller does

1. `step.show` · This amends CR_0's view: it shows the unit's item and barcode.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.views` | The unit of `add_unit/case.on_shelf` | A shopper views it | Unit viewed |
