# CR_6 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0` to `CR_5` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_6`: web_contacts vouches to web_shop for a signed-in person who holds a wallet, and gives web_shop its own reference for them | `DBWF_VOUCH_FOR_SHOPPER` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_shop ask web_contacts to vouch for a
signed-in person. This amends `CR_5`'s Q2.1.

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
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice and each wallet notice, and web_wallet for each enrollment and each forget. It lets web_mail_client ask for the address at send time, web_wallet ask for a signed-in person's reference, and web_shop ask whether a signed-in person holds a wallet."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Which member may now ask web_contacts, and for what? | Q2.1 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_shop, the shop | Asks web_contacts to vouch for a person who signed in | Learn the person's name, email address, contact id, wallet address or KYC grounds |

`Q3.2` web_shop reaches web_contacts through an interactive request, which the platform relays and
names by its sender. The platform asks it on web_shop's behalf when a signed-in person opens
web_shop's pages.

```yaml
AC-6:
  kind: actor
  title: "web_shop, the shop"
  from: [Q3.1, Q3.2, Q8.3]
  feeds: [B-4]
  label: decision
  since: CR_6
  value:
    actor: web_shop
    sample_name: web_shop
    identified_by: >-
      the name web_shop, which the platform gives a request it relays from that member. The
      service reads that name and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who asks, and what must they never learn? | Q3.1, Q3.2 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Vouch for a shopper.** A person signs in once, by name. When they open web_shop's pages,
   the platform asks web_contacts, on web_shop's behalf, to vouch for them. The request holds the
   sign-in name.
2. `Q4.2` web_contacts finds the wallet holder whose current email matches the name, ignoring case and
   repeated spaces. Its reply gives web_shop's own reference for that person, and nothing else.
3. `Q4.3` For anyone else the reply gives nothing, and web_shop sees the person under no name. That
   includes a person at wallet notice pending, until the wallet notice reaches them.
4. `Q4.4` web_shop's reference differs from web_wallet's reference for the same person, so the two
   members cannot match them.
5. `Q4.5` Only web_shop asks. web_contacts refuses anyone else with "Not authorized."

```yaml
WF-18:
  kind: workflow
  title: "Vouch to web_shop for a wallet holder"
  from: [Q4.1, Q4.2, Q4.3, Q4.5, Q8.1, Q8.2, Q8.4]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_6
  value:
    operation: vouch for shopper
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      current email:
        type: text
        required: true
        means: the name the person signed in with
    outcomes: [shopper vouched for, refused]
    filters:
      match: {current email: current email}
      same_when: ignoring case and repeated spaces
      states: [wallet holder]
      when_none_given: lists nothing
    visible: []
    at_most: 1
    authorization:
      actors: [web_shop]
      when: "actor.name == 'web_shop'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: web_shop serves only a person who holds a wallet, under its own reference for them
    public:
      public_name: contacts.vouch_for_shopper
      result_classes:
        shopper vouched for: accepted
        refused: refused
    interface:
      through: an interactive request from web_shop
      enters:
        current email: the name the person signed in with
      sees: web_shop's reference for the person, or nothing
      updates: nothing
    type: simple
    trigger: {intent: vouch for shopper}
    announces: [EV-18]
    saved_together: [the activity trail entry]
    sisters: []

SV-3:
  kind: service
  title: "web_shop asks web_contacts to vouch for a signed-in person"
  from: [Q4.1, Q4.2, Q4.4, Q8.5]
  feeds: [C-7]
  label: decision
  since: CR_6
  value:
    service: shopper
    takes:
      name: {type: text}
    replies:
      shopper vouched for: {gives: {reference: {type: text}}}
      refused: {gives: {}}
    delivery: interactive
    reply_within: 30
    rule: web_contacts gives web_shop only web_shop's own reference for a wallet holder, and nothing else
    reason: a person needs a wallet to shop, and web_shop never learns who they are

LS-10:
  kind: listener
  title: "web_shop asks about a signed-in person"
  from: [Q4.1]
  feeds: [O-6]
  label: decision
  since: CR_6
  value:
    operation: vouch for shopper
    request: shopper
    from: web_shop
    inputs:
      - {input: current email, field: name}
    reason: a person signs in once, and web_shop sees them only under its own reference
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | For whom does web_contacts vouch, and what does web_shop learn? | Q4.1 to Q4.5 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` The activity trail keeps each request to vouch, and never the reference it gave.

```yaml
RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.1]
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
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person, complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address, accept KYC, reject KYC, give pseudonym, request wallet notice, complete wallet notice, vouch for shopper]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | What does web_contacts keep about a request to vouch? | Q6.1 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Vouch for shopper announces `DBEV_SHOPPER_VOUCHED_FOR`, which carries nothing. Nobody hears it.

```yaml
EV-18:
  kind: event
  title: "web_contacts answered web_shop about a person"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_6
  value:
    operation: vouch for shopper
    event: shopper vouched for
    meaning: "web_contacts gave web_shop its reference for a wallet holder, or nothing."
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
    - change: CR_5
      workflow: [request wallet notice, complete wallet notice, forget contact]
      plan: the wallet notice, and a forget that reaches web_wallet
    - change: CR_6
      workflow: [vouch for shopper]
      plan: web_shop serves only a wallet holder
    - change: later
      workflow: [log in, show my contact, retry wallet notice]
      plan: login, a person's own view, and a wallet notice sent again
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which event does the change announce, and who hears it? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_VOUCH_FOR_SHOPPER` |
| `Q8.2` Event | `DBEV_SHOPPER_VOUCHED_FOR` |
| `Q8.3` Actor | `DBAC_WEB_SHOP` |
| `Q8.4` Public name | `contacts.vouch_for_shopper` |
| `Q8.5` Service | `shopper`, which web_contacts serves |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflow, event, actor, public name and service? | Q8.1 to Q8.5 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_6`:**

- `Q9.2` Telling web_shop that a person is forgotten: a later change. Once web_contacts deletes the
  contact, nobody can work out web_shop's reference again, so the customer it names is tied to nobody.

`Q9.3` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q4.1, Q9.1, Q9.2, Q9.3]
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
      shows them their own wallets. For web_shop it does the same for a wallet holder alone, so only a
      person with a wallet shops. A person may be forgotten at every stage, and the forget
      reaches web_wallet. The service keeps every contact in one database that people can read,
      keyed by the registration email. No other web_* domain serves a person who is not registered.
    leaves_out:
      - Telling web_shop that a person is forgotten.
      - Sending the wallet notice again.
      - A check that the person chose a wallet before KYC.
      - Changing the current email after a KYC decision.
      - Login with a link, which a later slice adds.
      - The other members' check of each caller, which each member adds.
      - A person's view of their own contact, which comes with login.
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_6 leave out? | Q9.1 to Q9.3 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy a wallet holder | web_shop asks about `fakepeachy@gmail.com` | Shopper vouched for | This change |
| `Q10.3` Bachi Peachy a wallet holder | web_wallet asks the same | Refused: "Not authorized." | This change |

```yaml
RN-68:
  kind: case
  title: "web_contacts vouches for a wallet holder"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_6
  value:
    when: vouch for shopper
    caller: web_shop
    after: [RN-1, RN-28, RN-50, RN-61, RN-63]
    given: the contact of RN-1, a wallet holder as in RN-63
    request: {current email: fakepeachy@gmail.com}
    then: shopper vouched for
    keeps: a trail entry
    because: a wallet holder has the address

RN-69:
  kind: case
  title: "Only web_shop asks web_contacts to vouch for a shopper"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_6
  value:
    when: vouch for shopper
    caller: web_wallet
    after: [RN-1, RN-28, RN-50, RN-61, RN-63]
    given: the contact of RN-1, a wallet holder as in RN-63
    request: {current email: fakepeachy@gmail.com}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: each member asks only for its own reference
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which success and refusal show it, with real values? | Q10.1 to Q10.3 |
