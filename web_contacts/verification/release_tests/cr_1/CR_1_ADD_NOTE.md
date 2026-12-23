# CR_1 · Add a note

## Non-authoritative

> The administrator keeps a line of text.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator gives the note's text.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `text` | Text | Text | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator asks | “Not authorized.” |

### What happens after the checks pass

1. `step.keep` · The service keeps a new note at kept, with the identifier the platform assigns, and announces `event.note_added`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.added` | Note added | “The note is kept.” | A new note at kept |

### Test cases

1. `testing.defaults` · Each case starts with no contacts.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_adds` | – | The administrator adds `Call back on Monday.` | `end.added` |
| `case.person_may_not` | – | A person adds `Hello.` | `rule.permission` |
