# CR_1 Problem Statement · `web_contacts`

> The conformance suite keeps this test change request beside its copy of `web_contacts`. It is no
> part of the domain's own history. This CR holds only what it changes. The tools compose it with
> `CR_0` into the full package (D57).

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_1`: the contact gains an optional phone number, so the release migrates every contact. The administrator may keep notes, a new record type | add note | The worker, as the owner's proxy | Owner |

---

## Q4 · What does each operation do?

`Q4.1` The contacts administrator may add a note: a line of text the service keeps. Nobody else may
add one. A note belongs to no contact.

## Q6 · What does the service keep, and what must stay private?

`Q6.1` A contact may hold a phone number. It is optional, and no operation sets it yet.

`Q6.2` Every contact registered before this change gains an empty phone number when the release
takes effect. Nothing else about the contact changes.

`Q6.3` The phone number is a personal detail. It never appears in an event or the activity trail.

`Q6.4` A note holds its text, and stays kept. The service gives each note an identifier.

```yaml
RC-1:
  kind: record
  title: "The contact"
  from: [Q6.1, Q6.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    subdomain: contacts
    identity: an identifier the service assigns at registration; it never changes
    key: registration email
    fields:
      first name: {type: text, role: attribute, required: true}
      middle name: {type: text, role: attribute, required: false}
      last name: {type: text, role: attribute, required: false}
      current email: {type: text, role: attribute, required: false, unique_within: the service, refuses_with: This email address is already registered.}
      registration email: {type: text, role: attribute, required: false, unique_within: the service, refuses_with: This email address is already registered.}
      web wallet: {type: yes_no, role: attribute, required: true}
      KYC grounds: {type: text, role: attribute, required: false}
      wallet address: {type: text, role: attribute, required: false}
      phone: {type: text, role: attribute, required: false}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [register contact, change contact email, forget contact]

DN-8:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q6.3]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: [first name, middle name, last name, current email, registration email, phone]
    never_in: [the contact id, the wallet address, an announcement, the activity trail, a log]
    other_people_see: none of them
    other_members_see: whether a caller is registered, and nothing else
    staff_see: the contacts administrator sees every contact
    wallet_address: only web_contacts links a contact to its wallet address; web_wallet never reads web_contacts
    forgetting_a_person: deletes the contact; its addresses are free again, and its contact id is never given again
```

```yaml
RC-2:
  kind: record
  title: "A note"
  from: [Q6.4]
  feeds: [C-1]
  label: decision
  since: CR_1
  value:
    state: note
    subdomain: contacts
    identity: an identifier the service assigns when the note is added; it never changes
    fields:
      text: {type: text, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [add note]

LC-2:
  kind: lifecycle
  title: "A note's stages"
  from: [Q6.4]
  feeds: [C-1]
  label: decision
  since: CR_1
  value:
    state: note
    lifecycle:
      states: [kept]
      initial: [kept]
      final: [kept]
      transitions:
        - {to: kept, by: add note}

TM-13:
  kind: term
  title: "Text"
  from: [Q6.4]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: {term: text, means: "The words a note holds"}

WF-7:
  kind: workflow
  title: "Add a note"
  from: [Q4.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: add note
    subdomain: contacts
    does: create
    thing: note
    creates: a note at kept, with the identifier the platform assigns
    inputs:
      text:
        type: text
        required: true
        means: the note's text
    outcomes: [note added, refused]
    affects:
      note: {change: created, to: kept}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the administrator keeps notes
    public:
      public_name: contacts.add_note
      result_classes:
        note added: accepted
        refused: refused
      says:
        note added: The note is kept.
    interface:
      through: a web page
      enters:
        text: the note's text
      sees: one status
      updates: adds a note
    type: simple
    trigger: {intent: add note}
    announces: [EV-7]
    statuses:
      S0: the authorization
      S1: note added
    saved_together: [note, the activity trail entry]
    sisters: []

EV-7:
  kind: event
  title: "A note added"
  from: [Q4.1]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: add note
    event: note added
    carries: [note]
    fields: {note: []}
    heard_by: []

RN-28:
  kind: case
  title: "The administrator adds a note"
  from: [Q4.1]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: add note
    caller: contacts administrator
    given: no contacts
    request: {text: Call back on Monday.}
    then: note added
    shows: {message: The note is kept.}
    keeps: a note at kept, and a trail entry
    because: the administrator may keep notes

RN-29:
  kind: case
  title: "A person may not add a note"
  from: [Q4.1]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: add note
    caller: person
    given: no contacts
    request: {text: Hello.}
    then: refused
    shows: {message: Not authorized.}
    keeps: no note, and a trail entry
    because: only the administrator may add a note
```

## Q11 · Would you like to add any other information about this problem?

`Q11.1` Every request, status and record of `CR_0` stays as it states it. Every run case gives the
same outcome.
