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
