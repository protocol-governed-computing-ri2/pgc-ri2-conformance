# CR_4 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0` to `CR_3` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_4`: the contacts administrator may reject KYC, and web_contacts gives web_wallet its reference for a signed-in person, so the person sees their own wallets | `DBWF_REJECT_KYC`, `DBWF_GIVE_PSEUDONYM` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_wallet ask web_contacts for its
reference for a signed-in person. This amends `CR_3`'s Q2.1.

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
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice and web_wallet for each enrollment, lets web_mail_client ask for the address at send time, and lets web_wallet ask for a signed-in person's reference."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Which members may ask web_contacts, under which federation? | Q2.1 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_wallet, the wallet service | Asks web_contacts for its reference for a person who signed in | Learn the person's name, email address, contact id or KYC grounds |

`Q3.2` web_wallet reaches web_contacts through an interactive request, which the platform relays and
names by its sender. The platform asks it on web_wallet's behalf when a signed-in person opens
web_wallet's pages.

```yaml
AC-5:
  kind: actor
  title: "web_wallet, the wallet service"
  from: [Q3.1, Q3.2, Q8.7]
  feeds: [B-4]
  label: decision
  since: CR_4
  value:
    actor: web_wallet
    sample_name: web_wallet
    identified_by: >-
      the name web_wallet, which the platform gives a request it relays from that member. The
      service reads that name and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who asks for a person's reference, and what must they never learn? | Q3.1, Q3.2 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Reject KYC.** The contacts administrator reviews a registered person who wants a wallet,
   outside the service. When the review fails, the administrator rejects KYC for the contact and
   records the KYC grounds. The contact moves to KYC rejected, and web_wallet hears nothing.
2. `Q4.2` KYC rejected counts as registered for other members, which verify the person, and for
   forget. The list shows the stage. This amends `CR_3`'s Q4.5.
3. `Q4.3` **Give a pseudonym.** A person signs in once, by name. When they open web_wallet's pages,
   the platform asks web_contacts, on web_wallet's behalf, for its reference for the person. The
   request holds the sign-in name.
4. `Q4.4` web_contacts finds the contact at KYC accepted whose current email matches the name,
   ignoring case and repeated spaces. Its reply gives web_wallet's own reference for that contact,
   and nothing else. When no such contact exists, the reply gives nothing, and web_wallet sees the
   person under no name.
5. `Q4.5` Only the contacts administrator rejects KYC, and only web_wallet asks for a pseudonym.
   web_contacts refuses anyone else with "Not authorized."

```yaml
WF-14:
  kind: workflow
  title: "Reject KYC"
  from: [Q4.1, Q4.5, Q8.1, Q8.3, Q8.5]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_4
  value:
    operation: reject KYC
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
        means: a short note of what the KYC review found
    outcomes: [KYC rejected, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: KYC rejected, from: registered, to: KYC rejected}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the administrator runs KYC (Q4.5)
    public:
      public_name: contacts.reject_kyc
      result_classes:
        KYC rejected: accepted
        refused: refused
      says:
        KYC rejected: KYC is rejected. The person gets no wallet.
    interface:
      through: a web page
      enters:
        contact: the contact id and the KYC grounds
      sees: one status
      updates: moves the contact to KYC rejected
    type: simple
    trigger: {intent: reject KYC}
    announces: [EV-14]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-15:
  kind: workflow
  title: "Give web_wallet its reference for a signed-in person"
  from: [Q4.3, Q4.4, Q4.5, Q8.2, Q8.4, Q8.6]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_4
  value:
    operation: give pseudonym
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      current email:
        type: text
        required: true
        means: the name the person signed in with
    outcomes: [pseudonym given, refused]
    filters:
      match: {current email: current email}
      same_when: ignoring case and repeated spaces
      states: [KYC accepted]
      when_none_given: lists nothing
    visible: []
    at_most: 1
    authorization:
      actors: [web_wallet]
      when: "actor.name == 'web_wallet'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: web_wallet serves a person only under its own reference for them (Q4.4)
    public:
      public_name: contacts.give_pseudonym
      result_classes:
        pseudonym given: accepted
        refused: refused
    interface:
      through: an interactive request from web_wallet
      enters:
        current email: the name the person signed in with
      sees: web_wallet's reference for the person, or nothing
      updates: nothing
    type: simple
    trigger: {intent: give pseudonym}
    announces: [EV-15]
    saved_together: [the activity trail entry]
    sisters: []

SV-2:
  kind: service
  title: "web_wallet asks web_contacts for its reference for a signed-in person"
  from: [Q4.3, Q4.4, Q8.8]
  feeds: [C-7]
  label: decision
  since: CR_4
  value:
    service: pseudonym
    takes:
      name: {type: text}
    replies:
      pseudonym given: {gives: {reference: {type: text}}}
      refused: {gives: {}}
    delivery: interactive
    reply_within: 30
    rule: web_contacts gives web_wallet only web_wallet's own reference for a person at KYC accepted, and nothing else
    reason: web_wallet serves a signed-in person only under its own reference for them

LS-7:
  kind: listener
  title: "web_wallet asks for a signed-in person's reference"
  from: [Q4.3]
  feeds: [O-6]
  label: decision
  since: CR_4
  value:
    operation: give pseudonym
    request: pseudonym
    from: web_wallet
    inputs:
      - {input: current email, field: name}
    reason: a person signs in once, and web_wallet sees them only under its own reference

WF-3:
  kind: workflow
  title: "List the contacts"
  from: [Q4.2]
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
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected]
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
  from: [Q4.2]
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
        from: [registered, awaiting notice, notice failed, notice uncertain, KYC accepted, KYC rejected]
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
  from: [Q4.2]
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
      states: [registered, KYC accepted, KYC rejected]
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
| C4.1 | What happens when KYC fails, and what does it change elsewhere? | Q4.1, Q4.2 |
| C4.2 | How does web_wallet learn who a signed-in person is, and what does it learn? | Q4.3 to Q4.5 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` The contact's stage gains one value, KYC rejected. Reject KYC writes the KYC grounds, and
   forget still erases them.
2. `Q6.2` A pseudonym reply holds only web_wallet's own reference for the person, which differs from
   every other member's. It never holds the contact id, a name or an address, and web_contacts keeps
   no copy beyond its trail entry, which holds no reference.

```yaml
LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.1, Q4.1, Q4.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, deleted]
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
        - {from: registered, to: KYC rejected, by: reject KYC}
        - {from: registered, to: deleted, by: forget contact}
        - {from: awaiting notice, to: deleted, by: forget contact}
        - {from: notice failed, to: deleted, by: forget contact}
        - {from: notice uncertain, to: deleted, by: forget contact}
        - {from: KYC accepted, to: deleted, by: forget contact}
        - {from: KYC rejected, to: deleted, by: forget contact}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.2]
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
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person, complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address, accept KYC, reject KYC, give pseudonym]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.3` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected or deleted | A wallet's kind |
| `Q6.4` Pseudonym | The reference web_contacts gives one member for a signed-in person, so that member serves the person without learning who they are | A sign-in name |

```yaml
TM-8:
  kind: term
  title: "Stage"
  from: [Q6.3]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected or deleted"}

TM-16:
  kind: term
  title: "Pseudonym"
  from: [Q6.4]
  feeds: [T-1]
  label: decision
  since: CR_4
  value: {term: pseudonym, means: "The reference web_contacts gives one member for a signed-in person. Not a sign-in name"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | What does the contact keep from a rejection, and what does a pseudonym reveal? | Q6.1 to Q6.4 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Reject KYC announces `DBEV_KYC_REJECTED`, which carries the contact. Give pseudonym announces
`DBEV_PSEUDONYM_GIVEN`, which carries nothing. Nobody hears either yet.

```yaml
EV-14:
  kind: event
  title: "KYC is rejected"
  from: [Q7.1, Q8.3]
  feeds: [O-4]
  label: decision
  since: CR_4
  value:
    operation: reject KYC
    event: KYC rejected
    meaning: "The administrator rejected a person's KYC, and the person gets no wallet."
    carries: [contact]
    heard_by: []

EV-15:
  kind: event
  title: "A pseudonym was given"
  from: [Q7.1, Q8.4]
  feeds: [O-4]
  label: decision
  since: CR_4
  value:
    operation: give pseudonym
    event: pseudonym given
    meaning: "web_contacts gave web_wallet its reference for a signed-in person, or nothing."
    carries: []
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
    - change: CR_4
      workflow: [reject KYC, give pseudonym]
      plan: KYC's other decision, and a person's own wallets
    - change: later
      workflow: [log in, show my contact, the wallet notice]
      plan: login, a person's own view, and the email after the wallets open
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the change announce, and who hears them? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_REJECT_KYC` |
| `Q8.2` Workflow | `DBWF_GIVE_PSEUDONYM` |
| `Q8.3` Event | `DBEV_KYC_REJECTED` |
| `Q8.4` Event | `DBEV_PSEUDONYM_GIVEN` |
| `Q8.5` Public name | `contacts.reject_kyc` |
| `Q8.6` Public name | `contacts.give_pseudonym` |
| `Q8.7` Actor | `DBAC_WEB_WALLET` |
| `Q8.8` Service | `pseudonym`, which web_contacts serves |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, public names, actor and service? | Q8.1 to Q8.8 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_4`:**

- `Q9.2` The wallet notice, the email after the wallets open: a later change, once web_wallet tells
  web_contacts that they opened.
- `Q9.3` A check that the person chose a wallet before KYC: a later change, once a guard compares a
  field with a fixed value.
- `Q9.4` Changing the current email at KYC accepted or KYC rejected: a later change, once one change
  may keep each stage it leaves.
- `Q9.5` Login with a link, which proves the person owns the address they sign in with: a later
  slice. Until then the platform takes the sign-in name on trust, and a pseudonym is only as sure
  as that name.

`Q9.6` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q4.1, Q4.3]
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
      may be forgotten at every stage. The contacts administrator accepts or rejects KYC for a
      registered person who wants a wallet. On acceptance web_contacts asks web_wallet to enroll
      them, and when they sign in, web_contacts gives web_wallet its own reference for them, so
      web_wallet shows them their own wallets. The service keeps every contact in one database that
      people can read, keyed by the registration email. No other web_* domain serves a person who is
      not registered.
    leaves_out:
      - The wallet notice, which a later change adds.
      - A check that the person chose a wallet before KYC (Q9.3).
      - Changing the current email after a KYC decision (Q9.4).
      - Login with a link, which a later slice adds (Q9.5).
      - The other members' check of each caller, which each member adds.
      - A person's view of their own contact, which comes with login.
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_4 leave out, and what did the owner decide? | Q9.1 to Q9.6 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy registered | The administrator rejects KYC, with the grounds "document expired" | KYC rejected | This change |
| `Q10.3` Bachi Peachy registered | Bachi Peachy rejects her own KYC | Refused: "Not authorized." | This change |
| `Q10.4` Bachi Peachy at KYC rejected | A member verifies `fakepeachy@gmail.com` | Registered | This change |
| `Q10.5` Bachi Peachy at KYC rejected | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
| `Q10.6` Bachi Peachy at KYC accepted | web_wallet asks for its reference for `fakepeachy@gmail.com` | Pseudonym given | This change |
| `Q10.7` Bachi Peachy at KYC accepted | Bachi Peachy asks for a pseudonym herself | Refused: "Not authorized." | This change |

```yaml
RN-55:
  kind: case
  title: "The administrator rejects KYC"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: reject KYC
    caller: contacts administrator
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", KYC grounds: document expired}
    then: KYC rejected
    shows: {message: KYC is rejected. The person gets no wallet.}
    keeps: the contact at KYC rejected with its KYC grounds, and a trail entry
    because: the person is registered, and the administrator runs KYC

RN-56:
  kind: case
  title: "Only the administrator rejects KYC"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: reject KYC
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", KYC grounds: document expired}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator runs KYC

RN-57:
  kind: case
  title: "A member verifies a person at KYC rejected"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: verify person
    caller: member domain
    after: [RN-1, RN-28, RN-55]
    given: the contact of RN-1, at KYC rejected as in RN-55
    request: {current email: fakepeachy@gmail.com}
    then: person verified
    keeps: a trail entry
    because: KYC rejected counts as registered

RN-58:
  kind: case
  title: "A person at KYC rejected is forgotten"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: forget contact
    caller: person
    after: [RN-1, RN-28, RN-55]
    given: the contact of RN-1, at KYC rejected as in RN-55
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a person may be forgotten at every stage

RN-59:
  kind: case
  title: "web_wallet gets its reference for a person at KYC accepted"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: give pseudonym
    caller: web_wallet
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {current email: fakepeachy@gmail.com}
    then: pseudonym given
    keeps: a trail entry
    because: a contact at KYC accepted has the address

RN-60:
  kind: case
  title: "Only web_wallet asks for a pseudonym"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_4
  value:
    when: give pseudonym
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {current email: fakepeachy@gmail.com}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_wallet asks for a pseudonym
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the rejection and the pseudonym, with real values? | Q10.1 to Q10.7 |
