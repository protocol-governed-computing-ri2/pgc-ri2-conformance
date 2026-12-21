# CR_5 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0` to `CR_4` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_5`: once web_wallet enrolls a person, web_contacts asks web_mail_client to tell them their wallets are open, and the sent notice makes them a wallet holder. A forget now reaches web_wallet too | `DBWF_REQUEST_WALLET_NOTICE`, `DBWF_COMPLETE_WALLET_NOTICE` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_contacts ask web_mail_client for a
wallet notice, and ask web_wallet to forget a person. This amends `CR_4`'s Q2.1.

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
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice and each wallet notice, and web_wallet for each enrollment and each forget. It lets web_mail_client ask for the address at send time, and web_wallet ask for a signed-in person's reference."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | What may web_contacts now ask of the other members? | Q2.1 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Request the wallet notice.** web_wallet replies "user enrolled" once it opens a person's
   wallets. That reply moves the contact from KYC accepted to wallet notice pending.
2. `Q4.2` In the same commit, web_contacts asks web_mail_client to send the wallet notice. The
   request holds web_contacts' own reference for the person, and nothing else. web_mail_client
   chooses the words.
3. `Q4.3` web_mail_client asks web_contacts for the address at send time, as it does for the
   registration notice. web_contacts gives it for a contact at awaiting notice or wallet notice
   pending. This amends `CR_1`'s Q4.2.
4. `Q4.4` **Complete the wallet notice.** web_mail_client's reply "notice sent" moves the contact
   from wallet notice pending to wallet holder. Every other reply leaves the contact at wallet
   notice pending, and the administrator sees that stage in the list.
5. `Q4.5` Only web_wallet's reply requests the wallet notice, and only web_mail_client's reply
   completes it. web_contacts refuses anyone else with "Not authorized."
6. `Q4.6` A person at wallet notice pending or wallet holder still counts as registered for other
   members, for forget and for the pseudonym web_wallet asks for. The list shows the stage.
7. `Q4.7` **Forget reaches web_wallet.** When web_contacts forgets a contact, it asks web_wallet to
   forget the person, under web_contacts' own reference for them, in the same commit. web_wallet
   refuses a reference that names no user, so a person who never held a wallet changes nothing
   there. web_contacts keeps the reply in its trail.

```yaml
WF-16:
  kind: workflow
  title: "Request the wallet notice"
  from: [Q4.1, Q4.2, Q4.5, Q8.1, Q8.3, Q8.5]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_5
  value:
    operation: request wallet notice
    subdomain: contacts
    does: change
    thing: contact
    may_change: the stage
    keeps: every other field
    inputs:
      contact:
        type: text
        required: true
        means: the contact web_wallet enrolled
    outcomes: [wallet notice requested, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: wallet notice pending, from: KYC accepted, to: wallet notice pending}
    requests:
      - from: web_mail_client
        service: wallet notice
        on: wallet notice requested
        about: contact
        takes: {reference: reference}
    authorization:
      actors: [web_wallet]
      when: "actor.name == 'web_wallet'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only web_wallet's enrollment reply starts the wallet notice (Q4.5)
    public:
      public_name: contacts.request_wallet_notice
      result_classes:
        wallet notice requested: accepted
        refused: refused
    interface:
      through: a reply from web_wallet
      enters:
        contact: the contact the enrollment request was about
      sees: the outcome
      updates: moves the contact to wallet notice pending, and asks web_mail_client for the wallet notice
    type: simple
    trigger: {intent: request wallet notice}
    announces: [EV-16]
    saved_together: [contact, the wallet notice request, the activity trail entry]
    sisters: []

WF-17:
  kind: workflow
  title: "Complete the wallet notice"
  from: [Q4.4, Q4.5, Q8.2, Q8.4, Q8.6]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_5
  value:
    operation: complete wallet notice
    subdomain: contacts
    does: change
    thing: contact
    may_change: the stage
    keeps: every other field
    inputs:
      contact:
        type: text
        required: true
        means: the contact id
    outcomes: [wallet notice sent, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: wallet holder, from: wallet notice pending, to: wallet holder}
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the wallet notice's reply completes it (Q4.5)
    public:
      public_name: contacts.complete_wallet_notice
      result_classes:
        wallet notice sent: accepted
        refused: refused
    interface:
      through: a reply from web_mail_client
      enters:
        contact: the contact the wallet notice request was about
      sees: the outcome
      updates: moves the contact to wallet holder
    type: simple
    trigger: {intent: complete wallet notice}
    announces: [EV-17]
    saved_together: [contact, the activity trail entry]
    sisters: []

LS-8:
  kind: listener
  title: "web_wallet's enrollment starts the wallet notice"
  from: [Q4.1]
  feeds: [O-6]
  label: decision
  since: CR_5
  value:
    operation: request wallet notice
    reply: enroll
    from: web_wallet
    outcome: user enrolled
    inputs:
      - {input: contact, about: true}
    when: {in: [KYC accepted]}
    reason: the person's wallets are open, so web_contacts tells them

LS-9:
  kind: listener
  title: "A sent wallet notice makes a wallet holder"
  from: [Q4.4]
  feeds: [O-6]
  label: decision
  since: CR_5
  value:
    operation: complete wallet notice
    reply: wallet notice
    from: web_mail_client
    outcome: notice sent
    inputs:
      - {input: contact, about: true}
    when: {in: [wallet notice pending]}
    reason: the person knows their wallets are open once the notice reaches them

WF-12:
  kind: workflow
  title: "Give the address for a pending notice"
  from: [Q4.3]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: give address
    subdomain: contacts
    does: read
    thing: contact
    inputs:
      contact:
        type: text
        required: true
        means: the contact web_mail_client names by web_contacts' reference
    outcomes: [address given, "refused, notice not pending", refused]
    finds:
      contact: {missing: "refused, notice not pending", out_of_state: "refused, notice not pending", in: [awaiting notice, wallet notice pending]}
    visible: [current email]
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads the contact
      reason: web_mail_client needs the address only to send a pending notice (Q4.3)
    public:
      public_name: contacts.give_address
      result_classes:
        address given: accepted
        refused, notice not pending: refused
        refused: refused
    interface:
      through: an interactive request from web_mail_client
      enters:
        contact: web_contacts' reference for the person
      sees: the current email, which it keeps nowhere
      updates: nothing
    type: simple
    trigger: {intent: give address}
    announces: [EV-12]
    saved_together: [the activity trail entry]
    sisters: []

WF-15:
  kind: workflow
  title: "Give web_wallet its reference for a signed-in person"
  from: [Q4.6]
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
      states: [KYC accepted, wallet notice pending, wallet holder]
      when_none_given: lists nothing
    visible: []
    at_most: 1
    authorization:
      actors: [web_wallet]
      when: "actor.name == 'web_wallet'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: web_wallet serves a person only under its own reference for them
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

WF-3:
  kind: workflow
  title: "List the contacts"
  from: [Q4.6]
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
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder]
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
  from: [Q4.6, Q4.7]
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
        from: [registered, awaiting notice, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder]
        to: deleted
        erases: [middle name, last name, current email, registration email, KYC grounds, wallet address]
    requests:
      - from: web_wallet
        service: forget
        on: contact forgotten
        about: contact
        takes: {reference: reference}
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
      updates: deletes the contact, and asks web_wallet to forget the person
    type: simple
    trigger: {intent: forget contact}
    announces: [EV-5]
    saved_together: [contact, the forget request, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Verify a person for another member"
  from: [Q4.6]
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
      states: [registered, KYC accepted, KYC rejected, wallet notice pending, wallet holder]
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
| C4.1 | What happens after web_wallet opens a person's wallets? | Q4.1 to Q4.4 |
| C4.2 | Who starts and completes the wallet notice? | Q4.5 |
| C4.3 | What do the new stages change elsewhere, and what does forget now ask? | Q4.6, Q4.7 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` The contact's stage gains two values, wallet notice pending and wallet holder. A wallet
   notice request holds only web_contacts' reference for the person.
2. `Q6.2` A forget request holds only web_wallet's own reference for the person.

```yaml
LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.1, Q4.1, Q4.4, Q4.6]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder, deleted]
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
        - {from: KYC accepted, to: wallet notice pending, by: request wallet notice}
        - {from: wallet notice pending, to: wallet holder, by: complete wallet notice}
        - {from: registered, to: deleted, by: forget contact}
        - {from: awaiting notice, to: deleted, by: forget contact}
        - {from: notice failed, to: deleted, by: forget contact}
        - {from: notice uncertain, to: deleted, by: forget contact}
        - {from: KYC accepted, to: deleted, by: forget contact}
        - {from: KYC rejected, to: deleted, by: forget contact}
        - {from: wallet notice pending, to: deleted, by: forget contact}
        - {from: wallet holder, to: deleted, by: forget contact}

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
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person, complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address, accept KYC, reject KYC, give pseudonym, request wallet notice, complete wallet notice]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.3` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or deleted | A wallet's kind |
| `Q6.4` Wallet holder | A contact whose wallets web_wallet opened, and whom the wallet notice reached | A User_ID |

```yaml
TM-8:
  kind: term
  title: "Stage"
  from: [Q6.3]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or deleted"}

TM-17:
  kind: term
  title: "Wallet holder"
  from: [Q6.4]
  feeds: [T-1]
  label: decision
  since: CR_5
  value: {term: wallet holder, means: "A contact whose wallets web_wallet opened, and whom the wallet notice reached. Not a User_ID"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which stages are new, and what do the new requests hold? | Q6.1 to Q6.4 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Request wallet notice announces `DBEV_WALLET_NOTICE_REQUESTED`, and complete wallet notice
announces `DBEV_WALLET_NOTICE_SENT`. Each carries the contact. Nobody hears either yet.

```yaml
EV-16:
  kind: event
  title: "A wallet notice is requested"
  from: [Q7.1, Q8.3]
  feeds: [O-4]
  label: decision
  since: CR_5
  value:
    operation: request wallet notice
    event: wallet notice requested
    meaning: "web_wallet opened a person's wallets, and web_mail_client is asked to tell them."
    carries: [contact]
    heard_by: []

EV-17:
  kind: event
  title: "A wallet notice reached the person"
  from: [Q7.1, Q8.4]
  feeds: [O-4]
  label: decision
  since: CR_5
  value:
    operation: complete wallet notice
    event: wallet notice sent
    meaning: "The wallet notice reached the person, and they hold wallets."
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
    - change: CR_4
      workflow: [reject KYC, give pseudonym]
      plan: KYC's other decision, and a person's own wallets
    - change: CR_5
      workflow: [request wallet notice, complete wallet notice, forget contact]
      plan: the wallet notice, and a forget that reaches web_wallet
    - change: later
      workflow: [log in, show my contact, retry wallet notice]
      plan: login, a person's own view, and a wallet notice sent again
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the change announce, and who hears them? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_REQUEST_WALLET_NOTICE` |
| `Q8.2` Workflow | `DBWF_COMPLETE_WALLET_NOTICE` |
| `Q8.3` Event | `DBEV_WALLET_NOTICE_REQUESTED` |
| `Q8.4` Event | `DBEV_WALLET_NOTICE_SENT` |
| `Q8.5` Public name | `contacts.request_wallet_notice` |
| `Q8.6` Public name | `contacts.complete_wallet_notice` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events and public names? | Q8.1 to Q8.6 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_5`:**

- `Q9.2` Sending the wallet notice again after a reply other than "notice sent": a later change. Until
  then the contact stays at wallet notice pending, and the administrator sees it in the list.
- `Q9.3` A check that the person chose a wallet before KYC: a later change, once a guard compares a
  field with a fixed value.
- `Q9.4` Changing the current email after a KYC decision: a later change, once one change may keep
  each stage it leaves.
- `Q9.5` Login with a link, which proves the person owns the address they sign in with: a later
  slice. Until then the platform takes the sign-in name on trust, and a pseudonym is only as sure
  as that name.

`Q9.6` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q4.1, Q4.7]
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
      completes the registration, or leaves it failed or uncertain for the administrator. The
      contacts administrator accepts or rejects KYC for a registered person who wants a wallet. On
      acceptance web_contacts asks web_wallet to enroll them. Once web_wallet opens their wallets,
      web_contacts asks web_mail_client to tell them, and the sent notice makes them a wallet holder.
      When they sign in, web_contacts gives web_wallet its own reference for them, so web_wallet
      shows them their own wallets. A person may be forgotten at every stage, and the forget
      reaches web_wallet. The service keeps every contact in one database that people can read,
      keyed by the registration email. No other web_* domain serves a person who is not registered.
    leaves_out:
      - Sending the wallet notice again (Q9.2).
      - A check that the person chose a wallet before KYC (Q9.3).
      - Changing the current email after a KYC decision (Q9.4).
      - Login with a link, which a later slice adds (Q9.5).
      - The other members' check of each caller, which each member adds.
      - A person's view of their own contact, which comes with login.
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_5 leave out, and what did the owner decide? | Q9.1 to Q9.6 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy at KYC accepted | web_wallet replies that it enrolled her | Wallet notice pending; a wallet notice request to web_mail_client | This change |
| `Q10.3` Bachi Peachy at KYC accepted | Bachi Peachy requests her own wallet notice | Refused: "Not authorized." | This change |
| `Q10.4` Bachi Peachy at wallet notice pending | web_mail_client replies that the notice was sent | Wallet holder | This change |
| `Q10.5` Bachi Peachy at wallet notice pending | Bachi Peachy completes her own wallet notice | Refused: "Not authorized." | This change |
| `Q10.6` Bachi Peachy at wallet notice pending | web_mail_client asks for her address | Address given | This change |
| `Q10.7` Bachi Peachy a wallet holder | web_wallet asks for its reference for `fakepeachy@gmail.com` | Pseudonym given | This change |
| `Q10.8` Bachi Peachy a wallet holder | Bachi Peachy asks to be forgotten | Contact forgotten; a forget request to web_wallet | This change |

```yaml
RN-61:
  kind: case
  title: "web_wallet's enrollment requests the wallet notice"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: request wallet notice
    caller: web_wallet
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {contact: "@RN-1"}
    then: wallet notice requested
    keeps: the contact at wallet notice pending, a wallet notice request to web_mail_client, and a trail entry
    because: web_wallet opened the person's wallets

RN-62:
  kind: case
  title: "Only web_wallet requests the wallet notice"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: request wallet notice
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28, RN-50]
    given: the contact of RN-1, at KYC accepted as in RN-50
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_wallet's reply starts the wallet notice

RN-63:
  kind: case
  title: "A sent wallet notice makes a wallet holder"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: complete wallet notice
    caller: web_mail_client
    after: [RN-1, RN-28, RN-50, RN-61]
    given: the contact of RN-1, at wallet notice pending as in RN-61
    request: {contact: "@RN-1"}
    then: wallet notice sent
    keeps: the contact at wallet holder, and a trail entry
    because: the wallet notice reached the person

RN-64:
  kind: case
  title: "Only web_mail_client completes the wallet notice"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: complete wallet notice
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28, RN-50, RN-61]
    given: the contact of RN-1, at wallet notice pending as in RN-61
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the wallet notice's reply completes it

RN-65:
  kind: case
  title: "web_mail_client gets the address for a wallet notice"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: give address
    caller: web_mail_client
    after: [RN-1, RN-28, RN-50, RN-61]
    given: the contact of RN-1, at wallet notice pending as in RN-61
    request: {contact: "@RN-1"}
    then: address given
    keeps: a trail entry that holds no address
    because: the contact's wallet notice is pending

RN-66:
  kind: case
  title: "web_wallet gets its reference for a wallet holder"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: give pseudonym
    caller: web_wallet
    after: [RN-1, RN-28, RN-50, RN-61, RN-63]
    given: the contact of RN-1, a wallet holder as in RN-63
    request: {current email: fakepeachy@gmail.com}
    then: pseudonym given
    keeps: a trail entry
    because: a wallet holder has the address

RN-67:
  kind: case
  title: "A wallet holder is forgotten, and web_wallet is asked to forget them"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_5
  value:
    when: forget contact
    caller: person
    after: [RN-1, RN-28, RN-50, RN-61, RN-63]
    given: the contact of RN-1, a wallet holder as in RN-63
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, a forget request to web_wallet, and a trail entry
    because: a person may be forgotten at every stage
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the wallet notice and the forget, with real values? | Q10.1 to Q10.8 |
