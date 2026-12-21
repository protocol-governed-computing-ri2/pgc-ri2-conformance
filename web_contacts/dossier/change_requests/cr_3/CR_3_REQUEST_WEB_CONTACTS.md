# CR_3 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0`, `CR_1` and `CR_2` into the
> full package (D57). Each `Clarify` table names a question the worker asked about the lines above
> it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_3`: the contacts administrator accepts KYC for a registered person who wants a wallet, and web_contacts asks web_wallet to enroll them under its own reference for the person | `DBWF_ACCEPT_KYC` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_contacts ask web_wallet to enroll a
person. This amends `CR_1`'s Q2.2.

```yaml
DN-6:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.1]
  feeds: [B-8]
  label: decision
  since: CR_0
  value:
    - federation: conformance
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice and web_wallet for each enrollment, and lets web_mail_client ask for the address at send time."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Which members may web_contacts ask, under which federation? | Q2.1 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Accept KYC.** The contacts administrator reviews a registered person who wants a
   wallet, outside the service. When the review passes, the administrator accepts KYC for the
   contact and records the KYC grounds: a short note of what the review checked. The contact moves
   to KYC accepted.
2. `Q4.2` In the same commit, web_contacts asks web_wallet to enroll the person. The request holds
   web_contacts' own reference for the person, and nothing else. web_wallet gives the person a
   User_ID and opens their three wallets. web_contacts never learns the User_ID.
3. `Q4.3` web_contacts keeps web_wallet's reply in its trail. Nothing else waits for it.
4. `Q4.4` KYC accepted counts as registered for other members, which verify the person, and for
   forget. The list shows the stage. Changing the current email still starts from registered.
5. `Q4.5` A rejected applicant is simply never accepted. The contact stays registered.
6. `Q4.6` Only the contacts administrator accepts KYC. web_contacts refuses anyone else with "Not
   authorized."

```yaml
WF-13:
  kind: workflow
  title: "Accept KYC"
  from: [Q4.1, Q4.2, Q4.3, Q4.6, Q8.1, Q8.2, Q8.3]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_3
  value:
    operation: accept KYC
    subdomain: contacts
    does: change
    thing: contact
    may_change: the stage and the KYC grounds
    keeps: every other field
    inputs:
      contact:
        type: text
        required: true
        means: the contact id
      KYC grounds:
        type: text
        required: true
        means: a short note of what the KYC review checked
    outcomes: [KYC accepted, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: KYC accepted, from: registered, to: KYC accepted}
    requests:
      - from: web_wallet
        service: enroll
        on: KYC accepted
        about: contact
        takes: {reference: reference}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the administrator runs KYC (Q4.6)
    public:
      public_name: contacts.accept_kyc
      result_classes:
        KYC accepted: accepted
        refused: refused
      says:
        KYC accepted: KYC is accepted. web_wallet opens the person's wallets.
    interface:
      through: a web page
      enters:
        contact: the contact id and the KYC grounds
      sees: one status
      updates: moves the contact to KYC accepted, and asks web_wallet to enroll the person
    type: simple
    trigger: {intent: accept KYC}
    announces: [EV-13]
    saved_together: [contact, the enrollment request, the activity trail entry]
    sisters: []

WF-3:
  kind: workflow
  title: "List the contacts"
  from: [Q4.4]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: list contacts
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      stage:
        type: text
        required: false
        when_empty: ""
        means: the stage to list, or nothing for every contact
    outcomes: [contacts listed, refused]
    filters:
      match: {stage: stage}
      same_when: exactly
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted]
      when_none_given: lists every record
    visible: [first name, middle name, last name, current email, registration email, web wallet, stage]
    at_most: 100
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: only the administrator sees every contact
    public:
      public_name: contacts.list
      result_classes:
        contacts listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        stage: a stage, or nothing for every contact
      sees: the contacts, each with its id, names, email addresses, web wallet choice and stage
      updates: nothing
    type: simple
    trigger: {intent: list contacts}
    announces: [EV-3]
    saved_together: [the activity trail entry]
    sisters: []

WF-5:
  kind: workflow
  title: "Forget a contact"
  from: [Q4.4]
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
        from: [registered, awaiting notice, notice failed, notice uncertain, KYC accepted]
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

WF-6:
  kind: workflow
  title: "Verify a person for another member"
  from: [Q4.4]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: verify person
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      current email:
        type: text
        required: true
        means: the caller's email address, as the other member's platform names it
    outcomes: [person verified, refused]
    filters:
      match: {current email: current email}
      same_when: ignoring case and repeated spaces
      states: [registered, KYC accepted]
      when_none_given: lists nothing
    returns: whether a registered contact has this current email, and nothing else
    visible: []
    at_most: 1
    answers: registered
    authorization:
      actors: [member domain]
      when: "actor.name == 'member domain'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: web_contacts is the single source of people. Every other member serves only a registered person
    public:
      public_name: contacts.verify
      result_classes:
        person verified: accepted
        refused: refused
    interface:
      through: a call from another member domain
      enters:
        current email: the caller's email address
      sees: registered, or not registered
      updates: nothing
    type: simple
    trigger: {intent: verify person}
    announces: [EV-6]
    saved_together: [the activity trail entry]
    sisters: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | Who accepts KYC, and what does web_wallet hear? | Q4.1 to Q4.3, Q4.6 |
| C4.2 | What does KYC accepted change for the other operations, and what of a rejected applicant? | Q4.4, Q4.5 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` The contact's stage gains one value, KYC accepted. Accept KYC writes the KYC grounds,
   which `CR_0` declared and nothing wrote until now. Forget still erases them.
2. `Q6.2` web_wallet knows the person only by web_contacts' reference for it, which differs from
   web_mail_client's. Only web_contacts can tell which contact a reference names. Once web_contacts
   forgets the contact, nobody can work out the reference again, so web_wallet's user is tied to
   nobody. Forgetting therefore asks no other member to forget.

```yaml
LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.1, Q4.1, Q4.4]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, deleted]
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
        - {from: registered, to: KYC accepted, by: accept KYC}
        - {from: registered, to: deleted, by: forget contact}
        - {from: awaiting notice, to: deleted, by: forget contact}
        - {from: notice failed, to: deleted, by: forget contact}
        - {from: notice uncertain, to: deleted, by: forget contact}
        - {from: KYC accepted, to: deleted, by: forget contact}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q4.3]
  feeds: [C-5]
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: >-
        every request, admitted or refused. Each entry holds who asked, the operation, its position
        and time, the request identity, the contact id when there is one, and the outcome.
      leaves_out: every personal detail of DN-8. A person appears only by their contact id.
      reviewed_by: the contacts administrator
      removed_by: nobody; the trail keeps every entry
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person, complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address, accept KYC]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.3` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted or deleted | A wallet's kind |
| `Q6.4` KYC grounds | A short note of what the KYC review checked. The evidence itself stays outside the service | The KYC evidence |

```yaml
TM-8:
  kind: term
  title: "Stage"
  from: [Q6.3]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted or deleted"}

TM-15:
  kind: term
  title: "KYC grounds"
  from: [Q6.4]
  feeds: [T-1]
  label: decision
  since: CR_3
  value: {term: KYC grounds, means: "A short note of what the KYC review checked. Not the KYC evidence, which stays outside the service"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | What does the contact keep from KYC, and does forget reach web_wallet? | Q6.1 to Q6.4 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Accept KYC announces `DBEV_KYC_ACCEPTED`, which carries the contact. Nobody hears it yet.

```yaml
EV-13:
  kind: event
  title: "KYC is accepted"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_3
  value:
    operation: accept KYC
    event: KYC accepted
    meaning: "The administrator accepted a person's KYC, and web_wallet is asked to enroll them."
    carries: [contact]
    heard_by: []

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.1]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [register contact, view contact, list contacts, change contact email, forget contact, verify person]
      plan: the contacts database
    - change: CR_1
      workflow: [complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address]
      plan: registration waits for its notice
    - change: CR_2
      workflow: [forget contact]
      plan: forget at every stage
    - change: CR_3
      workflow: [accept KYC]
      plan: KYC, and the wallet enrollment
    - change: later
      workflow: [log in, show my contact, the wallet notice]
      plan: login, a person's own view, and the email after the wallets open
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which event does the change announce, and who hears it? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_ACCEPT_KYC` |
| `Q8.2` Event | `DBEV_KYC_ACCEPTED` |
| `Q8.3` Public name | `contacts.accept_kyc` |
| `Q8.4` Service | `enroll`, which web_wallet serves |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflow, event, public name and service? | Q8.1 to Q8.4 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_3`:**

- `Q9.2` The wallet notice, the email after the wallets open: a later change, once web_wallet tells
  web_contacts that they opened.
- `Q9.3` A check that the person chose a wallet before KYC: a later change, once a guard compares a
  field with a fixed value. Until then the administrator accepts KYC only for a person whose web
  wallet choice is Yes, as the list shows.
- `Q9.4` A forget request to web_wallet. Q6.2 shows that forgetting the contact unties web_wallet's
  user. This amends `CR_2`'s Q9.4.
- `Q9.5` Login and its link, and "my contact": a later slice.
- `Q9.7` Changing the current email at KYC accepted: a later change, once one change may keep each
  stage it leaves.

`Q9.6` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q9.7, Q4.1, Q4.2]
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
      may be forgotten at every stage. The contacts administrator accepts KYC for a registered
      person who wants a wallet, and web_contacts then asks web_wallet to enroll them, under
      web_contacts' own reference for the person. The service keeps every contact in one database
      that people can read, keyed by the registration email. No other web_* domain serves a person
      who is not registered.
    leaves_out:
      - The wallet notice, which a later change adds.
      - A check that the person chose a wallet before KYC (Q9.3).
      - A forget request to web_wallet, which forgetting the contact makes needless (Q6.2).
      - Changing the current email at KYC accepted (Q9.7).
      - Login and its link, which a later slice adds.
      - The other members' check of each caller, which each member adds.
      - A person's view of their own contact, which comes with login.
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_3 leave out, and what did the owner decide? | Q9.1 to Q9.7 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy registered | The administrator accepts KYC, with the grounds "passport checked" | KYC accepted; an enrollment request to web_wallet | This change |
| `Q10.3` Bachi Peachy registered | Bachi Peachy accepts her own KYC | Refused: "Not authorized." | This change |
| `Q10.4` Bachi Peachy at KYC accepted | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
| `Q10.5` Bachi Peachy at KYC accepted | A member verifies `fakepeachy@gmail.com` | Registered | This change |

```yaml
RN-50:
  kind: case
  title: "The administrator accepts KYC"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: accept KYC
    caller: contacts administrator
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", KYC grounds: passport checked}
    then: KYC accepted
    shows: {message: KYC is accepted. web_wallet opens the person's wallets.}
    keeps: the contact at KYC accepted with its KYC grounds, an enrollment request to web_wallet, and a trail entry
    because: the person is registered, and the administrator runs KYC

RN-51:
  kind: case
  title: "Only the administrator accepts KYC"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: accept KYC
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", KYC grounds: passport checked}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator runs KYC

RN-52:
  kind: case
  title: "A person at KYC accepted is forgotten"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: forget contact
    caller: person
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a person may be forgotten at every stage

RN-53:
  kind: case
  title: "A member verifies a person at KYC accepted"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: verify person
    caller: member domain
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {current email: fakepeachy@gmail.com}
    then: person verified
    keeps: a trail entry
    because: KYC accepted counts as registered

```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show KYC acceptance, with real values? | Q10.1 to Q10.5 |
