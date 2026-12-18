# CR_0 Problem Statement · `web_wallet`

> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_wallet` | `CR_0`: the domain, its identity and wallet subdomains, enrollment, forget, and the wallets a user holds | `DBWF_ENROLL_USER`, `DBWF_FORGET_USER`, `DBWF_OPEN_WALLET`, `DBWF_LIST_WALLETS` | The worker, as the owner's proxy | Owner |

---

## Q1 · What is the domain name?

`Q1.1` `web_wallet`

```yaml
DN-1:
  kind: domain
  title: "What is the domain, and is it new?"
  from: [Q1.1]
  feeds: [P-1]
  label: decision
  since: CR_0
  value:
    change: new
    name: web_wallet

DN-3:
  kind: owner
  title: "Who decides this domain?"
  from: [header]
  feeds: [B-1]
  label: decision
  since: CR_0
  value:
    owner: the web_wallet domain owner
```

## Q2 · What is the domain for?

`Q2.1` The requirements, in summary.

1. `Q2.2` web_wallet opens and keeps wallets for people that web_contacts has registered and KYC
   has accepted.
2. `Q2.3` web_wallet knows each person by a financial identity, the User_ID, and never by who they
   are. web_contacts knows who they are, and never which wallet they hold.
3. `Q2.4` web_contacts alone keeps personal profiles and KYC evidence. web_wallet keeps no name, no
   email address and no KYC evidence.
4. `Q2.5` The identity subdomain gives each wallet user one User_ID. The User_ID is opaque and
   never changes, and the service works it out from no personal detail.
5. `Q2.6` The identity subdomain alone keeps the link between a User_ID and web_contacts' reference
   for the person. web_contacts and the wallet subdomain never copy it.
6. `Q2.7` One User_ID may hold several wallets, each with its own wallet address.
7. `Q2.8` An identifier grants no authority. Each call still needs its own authorization.
8. `Q2.9` web_wallet pseudonymizes a wallet user, and the link keeps them identifiable. A User_ID is
   therefore personal data, and forget applies to it.

`Q2.10` **In short.** When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet
to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the
person a User_ID, and the wallet subdomain opens their first wallet under it. When the person is
forgotten, web_contacts asks web_wallet to forget them, and the identity subdomain deletes the
link. The wallet stays, pointing to nobody.

`Q2.11` In CR_0 the platform's domain authority governs web_wallet, as it governs web_contacts.
web_wallet reads no other domain, and no federation includes it yet.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q9.1, Q11.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has
      accepted. It knows each person by a User_ID, and never by who they are. When KYC accepts a
      person who asked for a wallet, web_contacts asks web_wallet to enroll them, under
      web_contacts' own reference for the person. The identity subdomain gives the person a
      User_ID, opaque and never changing, and alone keeps the link between the User_ID and that
      reference. The wallet subdomain opens the person's first wallet under the User_ID, and may
      open more. When the person is forgotten, the identity subdomain deletes the link, and the
      wallet points to nobody.
    leaves_out:
      - Personal profiles, KYC and its evidence, which web_contacts keeps.
      - A person's own view of their wallets, which waits for login.
      - Telling web_contacts that a wallet opened, which waits on the platform (Q9.9).
      - A wallet address worked out from a key, balances and transactions.
    clarified:
      - {asked: "May the worker add a one-paragraph summary of the requirements?", answered_in: [Q2.10]}
      - {asked: "Who calls web_wallet, and who must never reach the link?", answered_in: [Q3.1, Q3.2, Q3.3, Q3.4]}
      - {asked: "How does enrollment start and end, and what does web_contacts hear back?", answered_in: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6]}
      - {asked: "When are two enrollments the same, and what of the same request twice?", answered_in: [Q5.1, Q5.2, Q5.3]}
      - {asked: "Which subdomain keeps which record, and what stays private?", answered_in: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8]}
      - {asked: "Which choices wait on the owner or the platform?", answered_in: [Q9.8, Q9.9, Q9.10, Q9.11, Q9.12]}

DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.11]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    concern:
      of: platform::PPAU_DOMAINS

DN-5:
  kind: depends_on
  title: "Which other domains does it read?"
  from: [Q2.11]
  feeds: [B-3]
  label: decision
  since: CR_0
  value: []

DN-6:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.11]
  feeds: [B-8]
  label: decision
  since: CR_0
  value: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.10 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_contacts, the contacts service | Asks web_wallet to enroll a person KYC accepted, and to forget a person | Learn a User_ID or a wallet address |
| `Q3.2` The wallet operator, one of the support staff | Lists the wallets; opens another wallet for a User_ID | See the link between a User_ID and a person; enroll or forget anyone |
| `Q3.3` A person | Nothing in CR_0. A person sees their own wallets once login arrives (Q9.11) | Reach another person's wallet |

`Q3.4` web_contacts reaches web_wallet through a service request, which the platform relays and
names by its sender. The wallet operator signs in by name, which the service takes on trust until
login arrives.

```yaml
AC-1:
  kind: actor
  title: "The contacts service"
  from: [Q3.1, Q3.4, Q8.9]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: contacts service
    sample_name: web_contacts
    identified_by: >-
      the name web_contacts, which the platform gives a request it relays from that member. The
      service reads that name and never grants it.

AC-2:
  kind: actor
  title: "The wallet operator"
  from: [Q3.2, Q3.4, Q8.10]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: wallet operator
    sample_name: wallet operator
    identified_by: >-
      the name wallet operator, which the service takes on trust until login arrives. The service
      reads that authorization and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who calls web_wallet, and who must never reach the link? | Q3.1 to Q3.4 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Enroll.** KYC accepts a person who asked for a wallet. web_contacts then asks web_wallet
   to enroll them. The request holds one field, the reference: web_contacts' own reference for the
   person, which no other member shares.
2. `Q4.2` The identity subdomain checks that no enrollment holds the reference (Q5.1). If one
   does, it refuses with "This person is already enrolled.", and announces nothing.
3. `Q4.3` Otherwise it creates, in one commit, the enrollment for the reference, a user with a new
   User_ID, and the link between them. It announces `DBEV_USER_ENROLLED` with the User_ID alone.
   Its reply to web_contacts gives the outcome and nothing else.
4. `Q4.4` **Open the first wallet.** The wallet subdomain hears `DBEV_USER_ENROLLED`, and opens a
   wallet under the User_ID, with a new wallet address. It announces `DBEV_WALLET_OPENED`.
5. `Q4.5` **Forget.** web_contacts forgets a person, and asks web_wallet to forget them under the
   same reference. The identity subdomain deletes the enrollment, and its link to the user ends
   with it. It announces `DBEV_USER_FORGOTTEN`, which carries nothing. The user and its wallets
   stay, and nothing links them to a person any longer.
6. `Q4.6` A forget for a reference that no enrollment holds is refused with "No wallet user has
   this reference."
7. `Q4.7` **Staff upkeep.**

   | Operation | Who | What happens | Refused when, and what the caller is told |
   | --- | --- | --- | --- |
   | `Q4.8` Open wallet | The wallet operator, for a User_ID | The wallet subdomain opens another wallet under the User_ID, with a new wallet address. It announces `DBEV_WALLET_OPENED` | No user has the User_ID: "No user has this User_ID." See also Q4.10 |
   | `Q4.9` List wallets | The wallet operator | The service shows the wallets of the User_ID the operator gives, or every wallet when they give none: at most 100, in the order they opened, each with its wallet address and User_ID. It announces `DBEV_WALLETS_LISTED` | See Q4.10 |

8. `Q4.10` The service refuses a caller who may not perform the operation with "Not authorized."
9. `Q4.11` The service keeps each reference and User_ID exactly as given, and compares them exactly.

`Q4.12` **Values.** The business may change this value without changing the rules above.

| Value | Current setting |
| --- | --- |
| `Q4.13` Most wallets a list shows | 100 |

```yaml
WF-1:
  kind: workflow
  title: "Enroll a user"
  from: [Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: enroll user
    subdomain: identity
    does: create
    thing: user
    creates: >-
      a user at active, with the User_ID the service assigns; the enrollment for the contact
      reference; and the link between them
    inputs:
      contact reference:
        type: text
        required: true
        means: web_contacts' own reference for the person
    outcomes: [user enrolled, "refused, already enrolled", refused]
    refuses:
      refused, already enrolled: enrollment
    affects:
      user: {change: created, to: active}
      enrollment: {change: created, to: enrolled}
      enrolled as: {change: adds the user to its enrollment, link: adds}
    authorization:
      actors: [contacts service]
      when: "actor.name == 'web_contacts'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: only web_contacts enrolls a person, once KYC accepts them (Q3.1)
    public:
      public_name: wallet.enroll
      result_classes:
        user enrolled: accepted
        refused, already enrolled: refused
        refused: refused
      says:
        refused, already enrolled: This person is already enrolled.
    interface:
      through: a request from web_contacts
      enters:
        contact reference: web_contacts' own reference for the person
      sees: the outcome, and nothing else
      updates: enrolls the person under a new User_ID
    type: simple
    trigger: {intent: enroll user}
    announces: [EV-1]
    saved_together: [user, enrollment, enrolled as, the activity trail entry]
    sisters: []

WF-2:
  kind: workflow
  title: "Forget a user"
  from: [Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: forget user
    subdomain: identity
    does: change
    thing: enrollment
    may_change: everything in the enrollment; forget deletes it, and its link to the user ends with it
    keeps: the user, its User_ID and its wallets
    inputs:
      enrollment:
        type: text
        required: true
        means: the enrollment's contact reference, web_contacts' own reference for the person
    outcomes: [user forgotten, "refused, not enrolled", refused]
    finds:
      enrollment: {missing: "refused, not enrolled", out_of_state: "refused, not enrolled"}
    affects:
      enrollment: {change: deleted, from: enrolled, to: forgotten}
    authorization:
      actors: [contacts service]
      when: "actor.name == 'web_contacts'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: web_contacts forgets a person, and its forget reaches every member that holds them (Q3.1)
    public:
      public_name: wallet.forget
      result_classes:
        user forgotten: accepted
        refused, not enrolled: refused
        refused: refused
      says:
        refused, not enrolled: No wallet user has this reference.
    interface:
      through: a request from web_contacts
      enters:
        enrollment: web_contacts' own reference for the person
      sees: the outcome, and nothing else
      updates: deletes the enrollment, which ends the link between the person and their User_ID
    type: simple
    trigger: {intent: forget user}
    announces: [EV-2]
    saved_together: [enrollment, the activity trail entry]
    sisters: []

WF-3:
  kind: workflow
  title: "Open a wallet"
  from: [Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: open wallet
    subdomain: wallet
    does: create
    thing: wallet
    creates: a wallet at open, with the wallet address the service assigns, under the User_ID
    reads: [user]
    inputs:
      user:
        type: text
        required: true
        means: the User_ID the wallet opens under
    outcomes: [wallet opened, "refused, no such user", refused]
    finds:
      user: {missing: "refused, no such user", out_of_state: "refused, no such user", in: [active]}
    affects:
      wallet: {change: created, to: open}
    authorization:
      actors: [wallet operator]
      when: "actor.name == 'wallet operator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: the wallet operator opens another wallet for a user; the first wallet opens when the user is enrolled (Q4.4)
    public:
      public_name: wallet.open
      result_classes:
        wallet opened: accepted
        refused, no such user: refused
        refused: refused
      says:
        wallet opened: The wallet is open.
        refused, no such user: No user has this User_ID.
    interface:
      through: a web page
      enters:
        user: the User_ID
      sees: one status
      updates: opens a wallet
    type: simple
    trigger: {intent: open wallet}
    announces: [EV-3]
    saved_together: [wallet, the activity trail entry]
    sisters: []

WF-4:
  kind: workflow
  title: "List the wallets"
  from: [Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: list wallets
    subdomain: wallet
    does: query
    thing: wallet
    inputs:
      user:
        type: text
        required: false
        when_empty: ""
        means: the User_ID whose wallets to list, or nothing for every wallet
    outcomes: [wallets listed, refused]
    filters:
      match: {user: user}
      same_when: exactly
      states: [open]
      when_none_given: lists every record
    visible: [user, stage]
    at_most: 100
    authorization:
      actors: [wallet operator]
      when: "actor.name == 'wallet operator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet reads any wallet
      reason: only the wallet operator sees the wallets
    public:
      public_name: wallet.list
      result_classes:
        wallets listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        user: a User_ID, or nothing for every wallet
      sees: the wallets, each with its wallet address and User_ID
      updates: nothing
    type: simple
    trigger: {intent: list wallets}
    announces: [EV-4]
    saved_together: [the activity trail entry]
    sisters: []

VL-1:
  kind: values
  title: "Settings"
  from: [Q4.12, Q4.13]
  feeds: []
  label: decision
  since: CR_0
  value:
    most wallets a list shows: 100

SV-1:
  kind: service
  title: "web_contacts asks web_wallet to enroll a person"
  from: [Q4.1, Q4.3, Q3.4]
  feeds: [C-7]
  label: decision
  since: CR_0
  value:
    service: enroll
    takes:
      reference: {type: text}
    replies:
      user enrolled: {gives: {}}
      refused, already enrolled: {gives: {}}
      refused: {gives: {}}
    delivery: queued
    reply_within: 3600
    rule: web_wallet acts once on each enrollment request, and its reply gives only the outcome
    reason: web_contacts runs KYC, and web_wallet enrolls only a person KYC accepted

SV-2:
  kind: service
  title: "web_contacts asks web_wallet to forget a person"
  from: [Q4.5, Q4.6, Q3.4]
  feeds: [C-7]
  label: decision
  since: CR_0
  value:
    service: forget
    takes:
      reference: {type: text}
    replies:
      user forgotten: {gives: {}}
      refused, not enrolled: {gives: {}}
      refused: {gives: {}}
    delivery: queued
    reply_within: 3600
    rule: web_wallet acts once on each forget request, and its reply gives only the outcome
    reason: a forget at web_contacts reaches every member that holds the person

LS-1:
  kind: listener
  title: "web_contacts' enrollment request enrolls the person"
  from: [Q4.1, Q4.3]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: enroll user
    request: enroll
    from: web_contacts
    inputs:
      - {input: contact reference, field: reference}
    reason: KYC accepted the person at web_contacts, and web_wallet trusts that decision

LS-2:
  kind: listener
  title: "web_contacts' forget request forgets the person"
  from: [Q4.5]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: forget user
    request: forget
    from: web_contacts
    inputs:
      - {input: enrollment, field: reference}
    reason: a forgotten person leaves no link behind in web_wallet

LS-3:
  kind: listener
  title: "An enrolled user gets their first wallet"
  from: [Q4.4]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: open wallet
    event: user enrolled
    inputs:
      - {input: user, carried: user}
    reason: every enrolled user needs a wallet, and nobody has to ask for the first one
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does enrollment start and end, and what does web_contacts hear back? | Q4.1 to Q4.6 |
| C4.2 | What may the wallet operator do? | Q4.7 to Q4.10 |
| C4.3 | Which settings may the business change? | Q4.12, Q4.13 |

## Q5 · When are two the same?

`Q5.1` Two enrollments are the same person when their references match exactly. The service
refuses a second enrollment for a reference, so each person holds one User_ID.

`Q5.2` A request may carry a request identity. When a request arrives again under the same identity,
the platform repeats the first outcome, and changes nothing. A repeated enrollment therefore keeps
one User_ID and opens one wallet. The platform refuses the same identity with other input.

`Q5.3` web_contacts never reuses a contact id, so a person who returns after forget gets a new
reference, a new enrollment and a new User_ID.

```yaml
RU-1:
  kind: rule
  title: "One enrollment for each reference"
  from: [Q5.1, Q5.2, Q5.3]
  feeds: []
  label: platform constraint
  since: CR_0
  value:
    kind: record
    holds: a new enrollment's reference matches no enrollment's reference, exactly
    at: enrollment
    enforced_by: the enrollment's identity is its contact reference (RC-2); the record state workflows refuse a second enrollment with it
    refuses_with: This person is already enrolled.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | When are two enrollments the same, and what of the same request twice? | Q5.1 to Q5.3 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **Two subdomains.** The identity subdomain keeps who is enrolled and their User_ID. The
wallet subdomain keeps the wallets. Each runs its own workflows, and changes only its own records.

| Item | Subdomain | Changes? |
| --- | --- | --- |
| `Q6.2` Enrollment: web_contacts' reference for the person, and its stage, enrolled | identity | Forget deletes it |
| `Q6.3` User: the User_ID, which the service assigns, and its stage, active | identity | Never |
| `Q6.4` Enrolled as: the link from an enrollment to its user, one to one | identity | It ends when forget deletes the enrollment |
| `Q6.5` Wallet: the wallet address, which the service assigns; the User_ID it opened under; and its stage, open | wallet | Never in CR_0 |

`Q6.6` The wallet subdomain reads a user only to check that the User_ID exists. No wallet workflow
reads an enrollment or the enrolled-as link.

`Q6.7` **What stays private.** web_wallet keeps no name, email address or KYC evidence. No event
carries a reference. `DBEV_USER_ENROLLED` carries the User_ID alone, and stays inside web_wallet.
No reply gives a User_ID or a wallet address. No workflow shows the link to anyone.

`Q6.8` **How a record ends.** Forget deletes the enrollment, and the link ends with it. web_wallet
then holds no trace of the reference. The user and its wallets stay, and nothing links them to a
person.

`Q6.9` **Activity trail.** Each request, answered or refused, adds one entry: who asked, the
operation, the time, the request identity, the record's identity when there is one, and the outcome.

`Q6.10` **What the platform still shares.** The identity and wallet subdomains share one store, and
the platform's evidence keeps each request's plain values. The platform ledger closes these gaps
for every domain alike (Q9.12).

```yaml
SD-1:
  kind: subdomain
  title: "Identity"
  from: [Q6.1]
  feeds: [B-7]
  label: decision
  since: CR_0
  value:
    subdomain: identity
    purpose: who is enrolled, and the User_ID each enrolled person holds

SD-2:
  kind: subdomain
  title: "Wallet"
  from: [Q6.1]
  feeds: [B-7]
  label: decision
  since: CR_0
  value:
    subdomain: wallet
    purpose: the wallets each User_ID holds

RC-1:
  kind: record
  title: "The user"
  from: [Q6.3, Q2.5]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: user
    subdomain: identity
    identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes
    fields:
      stage: {type: text, role: lifecycle, required: true}
    written_by: [enroll user]

LC-1:
  kind: lifecycle
  title: "The user's stages"
  from: [Q6.3]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: user
    lifecycle:
      states: [active]
      initial: [active]
      final: [active]
      transitions:
        - {to: active, by: enroll user}

RC-2:
  kind: record
  title: "The enrollment"
  from: [Q6.2, Q2.6, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: enrollment
    subdomain: identity
    identity: [contact reference]
    same_when: exactly
    fields:
      contact reference: {type: text, role: identity, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [enroll user, forget user]

LC-2:
  kind: lifecycle
  title: "The enrollment's stages"
  from: [Q6.2, Q4.5]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: enrollment
    lifecycle:
      states: [enrolled, forgotten]
      initial: [enrolled]
      final: [forgotten]
      transitions:
        - {to: enrolled, by: enroll user}
        - {from: enrolled, to: forgotten, by: forget user}

LK-1:
  kind: link
  title: "An enrollment's user"
  from: [Q6.4, Q2.6]
  feeds: [C-4]
  label: decision
  since: CR_0
  value:
    link: enrolled as
    from: enrollment
    to: user
    cardinality: one to one
    when_from_goes: ends the link
    when_to_goes: refuses
    subdomain: identity

RC-3:
  kind: record
  title: "The wallet"
  from: [Q6.5, Q2.7]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: wallet
    subdomain: wallet
    identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes
    fields:
      user: {type: reference, of: user, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [open wallet]

LC-3:
  kind: lifecycle
  title: "The wallet's stages"
  from: [Q6.5]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: wallet
    lifecycle:
      states: [open]
      initial: [open]
      final: [open]
      transitions:
        - {to: open, by: open wallet}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.9]
  feeds: [C-5]
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: >-
        every request, admitted or refused. Each entry holds who asked, the operation, its position
        and time, the request identity, the record's identity when there is one, and the outcome.
      leaves_out: every personal detail, which web_wallet never holds
      reviewed_by: the wallet operator
      removed_by: nobody; the trail keeps every entry
      atomic_with: [enroll user, forget user, open wallet, list wallets]
      platform_records: >-
        the requests that the platform refuses before web_wallet runs. The platform keeps them
        under its own evidence rules.

DN-8:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q2.4, Q2.9, Q6.6, Q6.7, Q6.8, Q6.10]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: none; web_wallet keeps no name, email address or KYC evidence
    pseudonymous: [contact reference, User_ID, wallet address]
    never_in: [an announcement of a reference, a reply, the wallet subdomain's workflows]
    other_members_see: web_contacts sees each request's outcome, and never a User_ID or a wallet address
    staff_see: the wallet operator sees each wallet's address and User_ID, and never the link
    the_link: only the identity subdomain's workflows read the enrollment and the enrolled-as link
    forgetting_a_person: deletes the enrollment, so the link ends; the user and its wallets stay, pointing to nobody
    platform_gaps: one store for both subdomains, and plain request values in the evidence (Q9.12)

DN-9:
  kind: platform_support
  title: "What do support staff need from the platform?"
  from: [Q6.9]
  feeds: [P-4]
  label: accepted default
  since: CR_0
  value:
    - need: >-
        the platform's debug log: a line with a timestamp when each run starts, naming the public
        operation, and one when it ends, with its outcome and result class. The log holds no inputs,
        results or references, and web_wallet writes nothing of its own to it
      for: troubleshooting
      kept: as long as the platform's debug log keeps it

DN-10:
  kind: application_support
  title: "What does the domain keep for support staff?"
  from: [Q6.9]
  feeds: [P-5]
  label: decision
  since: CR_0
  value:
    - need: the activity trail
      keeps: every request, answered or refused, with no personal details
      reviewed_by: the wallet operator
      removed_by: nobody; the trail keeps every entry
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.11` Contact reference | web_contacts' own reference for a person, which it gives web_wallet alone. Only web_contacts can tell which contact it names | The contact id |
| `Q6.12` User | One enrolled person, as web_wallet knows them. As an input, its User_ID | A contact |
| `Q6.13` User_ID | The opaque identifier the service assigns a user at enrollment. It never changes | The wallet address |
| `Q6.14` Enrollment | The record that a reference is enrolled. Forget deletes it. As an input, its contact reference | The user |
| `Q6.15` Wallet | One account a user holds. As an input, its wallet address | The user |
| `Q6.16` Wallet address | The identifier the service assigns a wallet when it opens | The User_ID |
| `Q6.17` Forget | Delete a person's enrollment, which ends the link to their User_ID | Delete a wallet |

```yaml
TM-1:
  kind: term
  title: "Contact reference"
  from: [Q6.11]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: contact reference, means: "web_contacts' own reference for a person, which it gives web_wallet alone. Not the contact id"}

TM-2:
  kind: term
  title: "User"
  from: [Q6.12]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: user, means: "One enrolled person, as web_wallet knows them. As an input, its User_ID"}

TM-3:
  kind: term
  title: "User_ID"
  from: [Q6.13]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: User_ID, means: "The opaque identifier the service assigns a user at enrollment. It never changes"}

TM-4:
  kind: term
  title: "Enrollment"
  from: [Q6.14]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: enrollment, means: "The record that a reference is enrolled. Forget deletes it. As an input, its contact reference"}

TM-5:
  kind: term
  title: "Wallet"
  from: [Q6.15]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: wallet, means: "One account a user holds. As an input, its wallet address"}

TM-6:
  kind: term
  title: "Wallet address"
  from: [Q6.16]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: wallet address, means: "The identifier the service assigns a wallet when it opens. Not the User_ID"}

TM-7:
  kind: term
  title: "Forget"
  from: [Q6.17]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: forget, means: "Delete a person's enrollment, which ends the link to their User_ID. The wallets stay"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which subdomain keeps which record, and what stays private? | Q6.1 to Q6.10 |
| C6.2 | Which words could a reader take two ways? | Q6.11 to Q6.17 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each successful run announces one event (Q8.5 to Q8.8). Only web_wallet hears them in CR_0.

| Change | Workflow | Plan |
| --- | --- | --- |
| `Q7.2` `CR_0` | The four workflows of Q8.1 to Q8.4 | This change |
| `Q7.3` web_contacts `CR_2` | KYC accepts a person who asked for a wallet, and web_contacts requests an enrollment | web_contacts hears the reply, and asks web_mail_client to send the wallet notice |
| `Q7.4` web_contacts `CR_2` | web_contacts forgets a person who holds a wallet, and requests a forget | web_contacts hears the reply, and records that web_wallet forgot the person |
| `Q7.5` Later | A person signs in, and sees and opens their own wallets | Waits for login (Q9.11) |

```yaml
EV-1:
  kind: event
  title: "A user is enrolled"
  from: [Q7.1, Q4.3, Q8.5]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: enroll user
    event: user enrolled
    meaning: "A person KYC accepted holds a new User_ID."
    carries: [user]
    heard_by: [WF-3]

EV-2:
  kind: event
  title: "A user is forgotten"
  from: [Q7.1, Q4.5, Q8.6]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: forget user
    event: user forgotten
    meaning: "web_wallet no longer links a person to a User_ID."
    carries: []
    heard_by: []

EV-3:
  kind: event
  title: "A wallet opened"
  from: [Q7.1, Q4.4, Q4.8, Q8.7]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: open wallet
    event: wallet opened
    meaning: "A user holds a new wallet."
    carries: [wallet]
    heard_by: []

EV-4:
  kind: event
  title: "The wallets are listed"
  from: [Q7.1, Q8.8]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: list wallets
    event: wallets listed
    meaning: "The wallet operator looked at the wallets, and nothing changed."
    carries: []
    heard_by: []

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.2, Q7.3, Q7.4, Q7.5]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [enroll user, forget user, open wallet, list wallets]
      plan: this change
    - change: web_contacts CR_2
      workflow: [request an enrollment, request a forget]
      plan: KYC and forget at web_contacts
    - change: later
      workflow: [sign in, see my wallets, open my own wallet]
      plan: waits for login
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the domain announce, and who picks them up? | Q7.1 to Q7.5 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_ENROLL_USER` |
| `Q8.2` Workflow | `DBWF_FORGET_USER` |
| `Q8.3` Workflow | `DBWF_OPEN_WALLET` |
| `Q8.4` Workflow | `DBWF_LIST_WALLETS` |
| `Q8.5` Event | `DBEV_USER_ENROLLED` |
| `Q8.6` Event | `DBEV_USER_FORGOTTEN` |
| `Q8.7` Event | `DBEV_WALLET_OPENED` |
| `Q8.8` Event | `DBEV_WALLETS_LISTED` |
| `Q8.9` Actor | `DBAC_CONTACTS_SERVICE` |
| `Q8.10` Actor | `DBAC_WALLET_OPERATOR` |
| `Q8.11` Public name | `wallet.enroll` |
| `Q8.12` Public name | `wallet.forget` |
| `Q8.13` Public name | `wallet.open` |
| `Q8.14` Public name | `wallet.list` |
| `Q8.15` Service | `enroll` |
| `Q8.16` Service | `forget` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, actors, public names and services? | Q8.1 to Q8.16 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_0`:**

- `Q9.2` Personal profiles, KYC and its evidence: web_contacts keeps them, and its `CR_2` brings KYC.
- `Q9.3` A person's own view of their wallets, and opening one themselves: a later change, after login.
- `Q9.4` A wallet address worked out from a key, holding keys, balances and transactions: a later
  change. It takes over `crypto_wallet`'s signature and release checks, so `crypto_wallet` can retire.
- `Q9.5` Closing a wallet: a later change.
- `Q9.6` A pseudonymous identity for any domain but web_wallet. When a second domain needs one, the
  identity subdomain becomes a domain of its own, and gives each domain it serves its own User_ID.

`Q9.7` **Not decided yet:**

| Question | Current answer, to confirm | Who decides | By when |
| --- | --- | --- | --- |
| `Q9.8` How does the service make a User_ID? | The platform offers a counter or a keyed address. CR_0 uses a keyed address: the store's counter hashed with web_wallet's secret. It is opaque, and comes from no personal detail. It is not drawn at random, so whoever holds the secret can list every User_ID in order | The web_wallet owner, with the platform architect | Before web_wallet's release 0 seals |
| `Q9.9` How does web_contacts learn that the wallet opened? | web_contacts sends the wallet notice when it hears the enrollment reply. The wallet opens moments later inside web_wallet. A later change tells web_contacts after the opening, once a request may take a field of the record it is about | The web_wallet and web_contacts owners | With web_contacts' `CR_2` |
| `Q9.10` Who governs web_wallet? | The platform's domain authority, as for web_contacts and web_mail_client, until the pair declares its own authorities (slice 2 decision 8). The conformance federation then names web_wallet in B-8 | The web_wallet owner | When the federation forms |
| `Q9.11` How does a signed-in person reach their own User_ID? | web_contacts authenticates the person, and the identity subdomain resolves web_contacts' reference to the User_ID through an authorized workflow. Wallet workflows then act on the User_ID alone | The web_wallet and web_contacts owners | When login arrives |
| `Q9.12` How does the platform keep the subdomains apart in storage, inspection and traces? | Today the two subdomains share one store, reader standing covers the whole platform, and the evidence keeps each request's plain values. The platform ledger adds a store kept apart by record type, standing per record type, and traces that keep an identifier's keyed digest | The platform architect | Before a regulator relies on the separation |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | Which choices wait on the owner or the platform? | Q9.7 to Q9.12 |

## Q10 · Can you give examples?

`Q10.1` A reference is an opaque value web_contacts gives. The examples use `a1f4e09c` for Bachi
Peachy and `5c7d2e81` for Bachi, both from the cast in `pgc-ri2-conformance/cast/CAST.json`. No
example names a person to web_wallet.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` No enrollments | web_contacts enrolls `a1f4e09c` | Enrolled under a new User_ID; the first wallet opens under it | This change |
| `Q10.3` `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | Refused: "This person is already enrolled." No second wallet | This change |
| `Q10.4` No enrollments | The wallet operator enrolls `a1f4e09c` | Refused: "Not authorized." | This change |
| `Q10.5` `a1f4e09c` enrolled | web_contacts forgets `a1f4e09c` | Forgotten; the enrollment and its link are deleted, and the wallet stays | This change |
| `Q10.6` No enrollments | web_contacts forgets `5c7d2e81` | Refused: "No wallet user has this reference." | This change |
| `Q10.7` `a1f4e09c` enrolled | The wallet operator forgets `a1f4e09c` | Refused: "Not authorized." | This change |
| `Q10.8` `a1f4e09c` enrolled | The wallet operator opens another wallet for its User_ID | Opened; the User_ID holds two wallets | This change |
| `Q10.9` No enrollments | The wallet operator opens a wallet for the User_ID `0000` | Refused: "No user has this User_ID." | This change |
| `Q10.10` `a1f4e09c` enrolled | web_contacts opens a wallet for its User_ID | Refused: "Not authorized." | This change |
| `Q10.11` `a1f4e09c` enrolled | The wallet operator lists the wallets | One wallet, with its User_ID | This change |
| `Q10.12` `a1f4e09c` enrolled | web_contacts lists the wallets | Refused: "Not authorized." | This change |

```yaml
RN-1:
  kind: case
  title: "web_contacts enrolls a person"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: enroll user
    caller: contacts service
    given: no enrollments
    request: {contact reference: a1f4e09c}
    then: user enrolled
    keeps: an enrollment at enrolled, a user at active with a new User_ID, the link between them, and a trail entry
    delivers: [wallet opened]
    because: no enrollment holds the reference; the event opens the first wallet

RN-2:
  kind: case
  title: "A person is enrolled once"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: enroll user
    caller: contacts service
    after: [RN-1]
    given: the enrollment of RN-1
    request: {contact reference: a1f4e09c}
    then: refused, already enrolled
    shows: {message: This person is already enrolled.}
    keeps: only a trail entry
    because: an enrollment already holds the reference, so no second User_ID and no second wallet

RN-3:
  kind: case
  title: "Only web_contacts enrolls"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: enroll user
    caller: wallet operator
    given: no enrollments
    request: {contact reference: a1f4e09c}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_contacts enrolls a person

RN-4:
  kind: case
  title: "web_contacts forgets a person"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget user
    caller: contacts service
    after: [RN-1]
    given: the enrollment of RN-1
    request: {enrollment: a1f4e09c}
    then: user forgotten
    keeps: no enrollment and no link; the user and its wallet stay; and a trail entry
    because: the enrollment holds the reference and stands at enrolled

RN-5:
  kind: case
  title: "A forget names a reference nobody holds"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget user
    caller: contacts service
    given: no enrollments
    request: {enrollment: 5c7d2e81}
    then: refused, not enrolled
    shows: {message: No wallet user has this reference.}
    keeps: only a trail entry
    because: no enrollment holds the reference

RN-6:
  kind: case
  title: "Only web_contacts forgets"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget user
    caller: wallet operator
    after: [RN-1]
    given: the enrollment of RN-1
    request: {enrollment: a1f4e09c}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_contacts forgets a person

RN-7:
  kind: case
  title: "The wallet operator opens another wallet"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its first wallet
    request: {user: "@RN-1"}
    then: wallet opened
    shows: {message: The wallet is open.}
    keeps: a second wallet at open under the User_ID, and a trail entry
    because: one User_ID may hold several wallets

RN-8:
  kind: case
  title: "A wallet opens only under a User_ID that exists"
  from: [Q10.9]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open wallet
    caller: wallet operator
    given: no enrollments
    request: {user: "0000"}
    then: refused, no such user
    shows: {message: No user has this User_ID.}
    keeps: only a trail entry
    because: no user has the User_ID

RN-9:
  kind: case
  title: "Only the wallet operator opens a wallet"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open wallet
    caller: contacts service
    after: [RN-1]
    given: the user of RN-1
    request: {user: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts never learns or uses a User_ID

RN-10:
  kind: case
  title: "The wallet operator lists the wallets"
  from: [Q10.11]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list wallets
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its first wallet
    request: {}
    then: wallets listed
    keeps: a trail entry
    because: the operator sees each wallet's address and User_ID, and never the link

RN-11:
  kind: case
  title: "Only the wallet operator lists the wallets"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list wallets
    caller: contacts service
    after: [RN-1]
    given: the user of RN-1, with its first wallet
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts never sees a wallet
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the rules, with real values? | Q10.1 to Q10.12 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` None.
