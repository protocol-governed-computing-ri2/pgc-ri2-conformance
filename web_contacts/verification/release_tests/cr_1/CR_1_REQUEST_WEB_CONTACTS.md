# CR_1 Problem Statement · `web_contacts`

> The conformance suite keeps this test change request beside its copy of `web_contacts`. It is no
> part of the domain's own history. This CR holds only what it changes. The tools compose it with
> `CR_0` into the full package (D57).

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_1`: the contact gains an optional phone number, so the release migrates every contact | none | The worker, as the owner's proxy | Owner |

---

## Q6 · What does the service keep, and what must stay private?

`Q6.1` A contact may hold a phone number. It is optional, and no operation sets it yet.

`Q6.2` Every contact registered before this change gains an empty phone number when the release
takes effect. Nothing else about the contact changes.

`Q6.3` The phone number is a personal detail. It never appears in an event or the activity trail.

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

## Q11 · Would you like to add any other information about this problem?

`Q11.1` Every request, status and record of `CR_0` stays as it states it. Every run case gives the
same outcome.
