# CR_2 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0` and `CR_1` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_2`: a person may be forgotten at every stage, also while the notice waits, after it fails and while it is uncertain. This settles `CR_1`'s Q9.5 | `DBWF_FORGET_CONTACT` | The worker, as the owner's proxy | Owner |

---

## Q4 · How does the interaction start and end?

1. `Q4.1` **Forget.** A person, or the contacts administrator, forgets a contact at every stage but
   deleted: registered, awaiting notice, notice failed or notice uncertain. The contact is deleted,
   and its names and addresses are erased. This amends `CR_1`'s Q4.11.
2. `Q4.2` A notice that waits for a forgotten contact finds no contact. web_contacts gives no address
   for it, and a late reply about it changes nothing. The federation's case SF-17 shows the late reply.

```yaml
WF-5:
  kind: workflow
  title: "Forget a contact"
  from: [Q4.1, Q4.2]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: forget contact
    subdomain: contacts
    does: change
    thing: contact
    may_change: everything; forget deletes the contact
    keeps: nothing; the contact id is never given again
    inputs:
      contact:
        type: text
        required: true
        means: the contact id
    outcomes: [contact forgotten, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact:
        change: deleted
        from: [registered, awaiting notice, notice failed, notice uncertain]
        to: deleted
        erases: [middle name, last name, current email, registration email, KYC grounds, wallet address]
    authorization:
      actors: [person, contacts administrator]
      when: "actor.name != ''"
      guard: "actor.name == 'contacts administrator' || contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: a person asks to be forgotten; the administrator may forget any contact
    public:
      public_name: contacts.forget
      result_classes:
        contact forgotten: accepted
        refused: refused
      says:
        contact forgotten: The contact is deleted.
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: deletes the contact
    type: simple
    trigger: {intent: forget contact}
    announces: [EV-5]
    saved_together: [contact, the activity trail entry]
    sisters: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | At which stages may a person be forgotten, and what happens to a notice that waits for them? | Q4.1, Q4.2 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` The contact's stages stay as `CR_1` set them. Forget now leaves each of them for deleted.
2. `Q6.2` web_mail_client keeps nothing about a person (its `CR_1` Q6.1 to Q6.3), and its trail holds only
   web_contacts' reference, which no one can resolve once the contact is deleted. So forgetting asks
   no other member to forget. The first member that keeps something about a person, web_wallet's
   identity, adds that request.

```yaml
LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.1, Q4.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [awaiting notice, registered, notice failed, notice uncertain, deleted]
      initial: [awaiting notice]
      final: [deleted]
      transitions:
        - {to: awaiting notice, by: register contact}
        - {from: awaiting notice, to: registered, by: complete registration}
        - {from: awaiting notice, to: notice failed, by: fail notice}
        - {from: awaiting notice, to: notice uncertain, by: mark notice uncertain}
        - {from: notice failed, to: awaiting notice, by: retry notice}
        - {from: notice uncertain, to: notice failed, by: confirm non-delivery}
        - {from: registered, to: registered, by: change contact email}
        - {from: registered, to: deleted, by: forget contact}
        - {from: awaiting notice, to: deleted, by: forget contact}
        - {from: notice failed, to: deleted, by: forget contact}
        - {from: notice uncertain, to: deleted, by: forget contact}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which stages does forget leave, and does another member keep anything to forget? | Q6.1, Q6.2 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_2`:**

- `Q9.2` KYC, its stages and the wallet enrollment: `CR_3`. This amends `CR_1`'s Q9.2.
- `Q9.3` Login and its link: a later slice.
- `Q9.4` A forget request to another member, which `CR_3` adds with web_wallet's enrollment.
- `Q9.5` "My contact", a person's view of their own contact. It comes with login.

`Q9.6` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q4.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      A new person registers with a required first name, an optional middle and last name, a
      required current email, and a web wallet choice: Yes or No, No when left out. The service
      adds the registration email: a copy of the current email that never changes. The service
      refuses a person already in the contacts database. A new person waits for their notice:
      web_contacts asks web_mail_client to send it, under web_contacts' own reference for the
      person, and gives web_mail_client the address only while it sends. The notice's reply
      completes the registration, or leaves it failed or uncertain for the administrator. A person
      may be forgotten at every stage. A new person who wants a wallet must pass KYC before the
      wallet opens. The service keeps every contact in one database that people can read, keyed by
      the registration email. No other web_* domain serves a person who is not registered.
    leaves_out:
      - KYC review, which CR_3 adds.
      - Login and its link, which a later slice adds.
      - Opening a wallet, which web_wallet does after KYC.
      - The other members' check of each caller, which each member adds.
      - A forget request to another member, which CR_3 adds with web_wallet's enrollment.
      - A person's view of their own contact, which comes with login.
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_2 leave out, and what did the owner decide? | Q9.1 to Q9.6 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
| `Q10.3` Bachi Peachy's notice failed | The administrator forgets her | Contact forgotten | This change |
| `Q10.4` Bachi Peachy's notice uncertain | The administrator forgets her | Contact forgotten | This change |
| `Q10.5` Bachi Peachy forgotten while her notice waits | web_mail_client asks for her address | Refused, notice not pending | This change |
| `Q10.6` Bachi Peachy registered, then changed her email to `fakepeachy+new@gmail.com` | The administrator forgets her | Contact forgotten | This change |
| `Q10.7` Bachi Peachy changed her email and was forgotten | A new person registers with `fakepeachy@gmail.com` | Contact registered, with a new contact id | This change |

```yaml
RN-44:
  kind: case
  title: "A person is forgotten while the notice waits"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget contact
    caller: person
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a person may be forgotten at every stage

RN-45:
  kind: case
  title: "The administrator forgets a contact whose notice failed"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget contact
    caller: contacts administrator
    after: [RN-1, RN-31]
    given: the contact of RN-1, at notice failed as in RN-31
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a failed notice holds no person back from being forgotten

RN-46:
  kind: case
  title: "The administrator forgets a contact whose notice is uncertain"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget contact
    caller: contacts administrator
    after: [RN-1, RN-33]
    given: the contact of RN-1, at notice uncertain as in RN-33
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: an uncertain notice holds no person back from being forgotten

RN-47:
  kind: case
  title: "No address for a forgotten person"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: give address
    caller: web_mail_client
    after: [RN-1, RN-44]
    given: the contact of RN-1, forgotten as in RN-44 while the notice waited
    request: {contact: "@RN-1"}
    then: refused, notice not pending
    keeps: only a trail entry
    because: the contact is deleted, so no notice is pending for it

RN-48:
  kind: case
  title: "The administrator forgets a person who changed their email"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget contact
    caller: contacts administrator
    after: [RN-1, RN-28, RN-15]
    given: the contact of RN-1, registered as in RN-28, with current email fakepeachy+new@gmail.com as in RN-15
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: the administrator may forget any contact

RN-49:
  kind: case
  title: "A new person inherits nothing from a forgotten one"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-28, RN-15, RN-48]
    given: the contact of RN-1, which changed its email as in RN-15 and was forgotten as in RN-48
    request: {first name: Liam, current email: fakepeachy@gmail.com}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a new contact at awaiting notice, with a new contact id and registration email fakepeachy@gmail.com
    because: forgetting erased the old contact's registration email, so the address is free and the new contact starts empty
```
