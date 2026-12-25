# CR_1 Contract · web_contacts

## Non-authoritative

> The conformance suite keeps this test change request beside its copy of web_contacts. It is no
> part of the domain's own history. It proves that a release migrates every record when a record
> type changes, adds a new record type, and listens to another member's event. This change holds only what it changes: the tools
> compose it with CR_0 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_1 gives the contact an optional phone number, so the release migrates every contact. The contacts administrator may keep notes, a new record type.
2. `purpose.same_as_before` · Every request, status and record of CR_0 stays as it states it. Every run case gives the same outcome.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.text` | The words a note holds | A message |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.add_note` | `contacts.add_note` | `actor.contacts_administrator` | Keeps a line of text, which belongs to no contact |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.note_added` | `workflow.add_note` | Once per successful run | The note | Nobody |

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.contact` | `phone` | The contact's phone number, optional | Text, exactly as given | No operation sets it yet |
| `record.note` | `text` | The note's text | Text, exactly as given | Nobody |
| `record.note` | `stage` | Kept | One of the stages | Nobody |

1. `policy.migration` · Every contact registered before this change gains an empty phone number when the release takes effect. Nothing else about the contact changes.
2. `policy.wallet_note` · When web_wallet announces that a wallet opened, the service adds a note that says “A wallet opened.”

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.add_note` | `record.note` | Nothing | `workflow.add_note` | kept |

1. `privacy.phone` · The phone number is a personal detail. It never appears in an event or the activity trail.

### Rules for every workflow

1. `testing.empty` · The cases start with no contacts.
