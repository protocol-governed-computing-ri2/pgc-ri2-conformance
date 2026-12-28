# CR_0 · List contacts

## Non-authoritative

> The administrator sees who is registered, and finds the contact to view or forget.

## Authoritative

### What the caller does

1. `input.start` · The administrator may give a stage to list. Without one, the list holds every contact.
2. `step.every_stage` · List shows contacts at every stage but deleted.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `stage` | Stage | Text | No | List every contact | List every contact |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator asks | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows the contacts at the stage given, or every contact when none is given: at most 100, in the order they registered, each with the fields a view shows. It announces `event.contacts_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Contacts listed | The contacts, each with the fields a view shows | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently from the contacts its setup registers.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_lists` | Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | `end.listed`, with both contacts |
| `case.person_may_not_list` | Bachi Peachy registered | Bachi Peachy lists contacts | `rule.permission` |
