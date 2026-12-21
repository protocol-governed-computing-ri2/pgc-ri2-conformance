# CR_2 Problem Statement · `web_contacts`

> The conformance suite keeps this test change request beside its copy of `web_contacts`. It is no
> part of the domain's own history. This CR holds only what it changes. The tools compose it with
> `CR_0` and `CR_1` into the full package (D57).

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_2`: the service keeps no notes, so the release retires the note record type | none | The worker, as the owner's proxy | Owner |

---

## Q6 · What does the service keep, and what must stay private?

`Q6.1` The service keeps no notes. The note, its stages, the operation that adds one, its event and
its cases leave the service. A note that remains holds the release back until someone removes it.

```yaml
RC-2:
  kind: record
  title: "A note"
  from: [Q6.1]
  feeds: [C-1]
  label: decision
  since: CR_1
  value: removed

LC-2:
  kind: lifecycle
  title: "A note's stages"
  from: [Q6.1]
  feeds: [C-1]
  label: decision
  since: CR_1
  value: removed

WF-7:
  kind: workflow
  title: "Add a note"
  from: [Q6.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value: removed

EV-7:
  kind: event
  title: "A note added"
  from: [Q6.1]
  feeds: [O-4]
  label: decision
  since: CR_1
  value: removed

TM-13:
  kind: term
  title: "Text"
  from: [Q6.1]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: removed

RN-28:
  kind: case
  title: "The administrator adds a note"
  from: [Q6.1]
  feeds: [O-5]
  label: decision
  since: CR_1
  value: removed

RN-29:
  kind: case
  title: "A person may not add a note"
  from: [Q6.1]
  feeds: [O-5]
  label: decision
  since: CR_1
  value: removed
```

## Q11 · Would you like to add any other information about this problem?

`Q11.1` Every request, status and record of `CR_0` and `CR_1` other than the note stays as it states
it.
