# CR_0 Problem Statement · `web_wallet`

> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_wallet` | `CR_0`: the domain, its identity and wallet subdomains, enrollment, and the three wallets a user holds: ETH, BTC and USD | `DBWF_ENROLL_USER`, `DBWF_OPEN_WALLET`, `DBWF_OPEN_ETH_WALLET`, `DBWF_OPEN_BTC_WALLET`, `DBWF_OPEN_USD_WALLET`, `DBWF_LIST_WALLETS` | The worker, as the owner's proxy | Owner |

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
5. `Q2.6` The identity subdomain alone keeps web_contacts' reference for the person, on the user.
   The wallet subdomain never reads it, and web_contacts never learns the User_ID.
6. `Q2.7` One User_ID holds several wallets, each with its own wallet address and kind: ETH for
   ether, BTC for bitcoin, or USD for US dollars. Enrollment opens one of each kind.
7. `Q2.8` An identifier grants no authority. Each call still needs its own authorization.
8. `Q2.9` web_wallet pseudonymizes a wallet user. web_contacts can tell which contact a reference
   names until it forgets the contact, so a User_ID is personal data until then.

`Q2.10` **In short.** When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet
to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the
person a User_ID, and the wallet subdomain opens their three wallets under it. When web_contacts
forgets the person, it deletes the contact, and nobody can work out the reference again. The user
and its wallets stay, tied to nobody.

`Q2.11` web_wallet claims authority of its own. It keeps people's financial identities, so its
owner, not the platform's domains authority, decides every change to its rules. web_wallet reads no
other domain.

`Q2.12` The conformance federation may compose web_wallet. Its manifest lets web_contacts ask web_wallet to
enroll a person. No other federation may compose web_wallet.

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
      User_ID, opaque and never changing, and alone keeps that reference on the user. The wallet
      subdomain opens three wallets under the User_ID, one each for ETH, BTC and USD, and the
      wallet operator may open more. When web_contacts forgets the person, it deletes the contact,
      and nobody can work out the reference again.
    leaves_out:
      - Personal profiles, KYC and its evidence, which web_contacts keeps.
      - A person's own view of their wallets, which waits for login.
      - Telling web_contacts that the wallets opened, and the wallet notice, which a later change adds.
      - A wallet address worked out from a key, balances and transactions.
      - Paying web_shop from a wallet.
      - A forget inside web_wallet, which waits for a state step that finds a record by a unique field.
    clarified:
      - {asked: "May the worker add a one-paragraph summary of the requirements?", answered_in: [Q2.10]}
      - {asked: "Who calls web_wallet, and who must never reach a reference?", answered_in: [Q3.1, Q3.2, Q3.3, Q3.4]}
      - {asked: "How does enrollment start, what does forget leave, and what does web_contacts hear back?", answered_in: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6]}
      - {asked: "When are two users the same, and what of the same request twice?", answered_in: [Q5.1, Q5.2, Q5.3]}
      - {asked: "Which subdomain keeps which record, and what stays private?", answered_in: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8]}
      - {asked: "Which choices did this change settle, and which wait?", answered_in: [Q9.7, Q9.8, Q9.9, Q9.10, Q9.11, Q9.12]}

DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.11]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    authority:
      basis: "web_wallet keeps people's financial identities, so its owner decides every change to its rules."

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
  value:
    - federation: conformance
      reason: "The conformance federation lets web_contacts ask web_wallet to enroll a person."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.10 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_contacts, the contacts service | Asks web_wallet to enroll a person KYC accepted | Learn a User_ID or a wallet address |
| `Q3.2` The wallet operator, one of the support staff | Lists the wallets; opens another wallet for a User_ID | See a user's contact reference; enroll anyone |
| `Q3.3` A person | Nothing in CR_0. A person sees their own wallets once login arrives (Q9.11) | Reach another person's wallet |

`Q3.4` web_contacts reaches web_wallet through a service request, which the platform relays and
names by its sender. The wallet operator signs in by name, which the service takes on trust until
login arrives.

```yaml
AC-1:
  kind: actor
  title: "web_contacts, the contacts service"
  from: [Q3.1, Q3.4, Q8.9]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: web_contacts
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
| C3.1 | Who calls web_wallet, and who must never reach a reference? | Q3.1 to Q3.4 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Enroll.** KYC accepts a person who asked for a wallet. web_contacts then asks web_wallet
   to enroll them. The request holds one field, the reference: web_contacts' own reference for the
   person, which no other member shares.
2. `Q4.2` The identity subdomain checks that no user holds the reference (Q5.1). If one
   does, it refuses with "This person is already enrolled.", and announces nothing.
3. `Q4.3` Otherwise it creates a user with a new User_ID, and the user keeps the reference. It announces `DBEV_USER_ENROLLED` with the User_ID alone.
   Its reply to web_contacts gives the outcome and nothing else.
4. `Q4.4` **Open the three wallets.** The wallet subdomain hears `DBEV_USER_ENROLLED`, and opens
   three wallets under the User_ID, each with a new wallet address: one of kind ETH, one BTC and one
   USD. Each opens in a run of its own, by an operation of its own: open ETH wallet, open BTC
   wallet and open USD wallet. Each takes the kind as an optional entry that defaults to its own
   kind. Each refuses any other kind, for instance with "This operation opens only ETH wallets."
5. `Q4.5` **Forget.** web_contacts forgets a person by deleting the contact. Nobody can then work
   out the reference, so nobody can tie the user to a person. web_wallet runs nothing, and the
   user and its wallets stay.
6. `Q4.6` A forget inside web_wallet, which would also erase the reference, waits for a later
   change (Q9.16).
7. `Q4.7` **Staff upkeep.**

   | Operation | Who | What happens | Refused when, and what the caller is told |
   | --- | --- | --- | --- |
   | `Q4.8` Open wallet | The wallet operator, for a User_ID and a kind | The wallet subdomain opens another wallet of that kind under the User_ID, with a new wallet address. It announces `DBEV_WALLET_OPENED` | The kind is none of ETH, BTC and USD: "The kind is ETH, BTC or USD." See also Q4.10 |
   | `Q4.9` List wallets | The wallet operator | The service shows the wallets of the User_ID the operator gives, or every wallet when they give none: at most 100, in the order they opened, each with its wallet address, kind and User_ID. It announces `DBEV_WALLETS_LISTED` | See Q4.10 |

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
    creates: a user at active, with the User_ID the service assigns, keeping the contact reference
    inputs:
      contact reference:
        type: text
        required: true
        means: web_contacts' own reference for the person
    outcomes: [user enrolled, "refused, already enrolled", refused]
    refuses:
      refused, already enrolled: contact reference
    affects:
      user: {change: created, to: active}
    authorization:
      actors: [web_contacts]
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
    saved_together: [user, the activity trail entry]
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
      kind:
        type: text
        required: true
        means: the wallet's kind, ETH, BTC or USD
    outcomes: [wallet opened, refused]
    affects:
      wallet: {change: created, to: open, copies: {kind: kind}}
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
        refused: refused
      says:
        wallet opened: The wallet is open.
    interface:
      through: a web page
      enters:
        user: the User_ID and the wallet's kind
      sees: one status
      updates: opens a wallet
    type: simple
    trigger: {intent: open wallet}
    announces: [EV-3]
    saved_together: [wallet, the activity trail entry]
    sisters: []

WF-5:
  kind: workflow
  title: "Open the ETH wallet"
  from: [Q4.4, Q6.5, Q8.17, Q8.23]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: open eth wallet
    subdomain: wallet
    does: create
    thing: wallet
    creates: a wallet of kind ETH at open, with the wallet address the service assigns, under the User_ID
    reads: [user]
    inputs:
      user:
        type: text
        required: true
        means: the User_ID the wallet opens under
      kind:
        type: text
        required: false
        when_empty: ETH
        means: the wallet's kind, ETH when the entry is empty
    outcomes: [eth wallet opened, refused]
    affects:
      wallet: {change: created, to: open, copies: {kind: kind}}
    authorization:
      actors: [wallet operator]
      when: "actor.name == 'wallet operator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: enrollment opens a user's ether wallet (Q4.4); the wallet operator may open one again
    public:
      public_name: wallet.open_eth
      result_classes:
        eth wallet opened: accepted
        refused: refused
      says:
        eth wallet opened: The ETH wallet is open.
    interface:
      through: a web page
      enters:
        user: the User_ID
      sees: one status
      updates: opens an ETH wallet
    type: simple
    trigger: {intent: open eth wallet}
    announces: [EV-5]
    saved_together: [wallet, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Open the BTC wallet"
  from: [Q4.4, Q6.5, Q8.18, Q8.24]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: open btc wallet
    subdomain: wallet
    does: create
    thing: wallet
    creates: a wallet of kind BTC at open, with the wallet address the service assigns, under the User_ID
    reads: [user]
    inputs:
      user:
        type: text
        required: true
        means: the User_ID the wallet opens under
      kind:
        type: text
        required: false
        when_empty: BTC
        means: the wallet's kind, BTC when the entry is empty
    outcomes: [btc wallet opened, refused]
    affects:
      wallet: {change: created, to: open, copies: {kind: kind}}
    authorization:
      actors: [wallet operator]
      when: "actor.name == 'wallet operator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: enrollment opens a user's bitcoin wallet (Q4.4); the wallet operator may open one again
    public:
      public_name: wallet.open_btc
      result_classes:
        btc wallet opened: accepted
        refused: refused
      says:
        btc wallet opened: The BTC wallet is open.
    interface:
      through: a web page
      enters:
        user: the User_ID
      sees: one status
      updates: opens a BTC wallet
    type: simple
    trigger: {intent: open btc wallet}
    announces: [EV-6]
    saved_together: [wallet, the activity trail entry]
    sisters: []

WF-7:
  kind: workflow
  title: "Open the USD wallet"
  from: [Q4.4, Q6.5, Q8.19, Q8.25]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: open usd wallet
    subdomain: wallet
    does: create
    thing: wallet
    creates: a wallet of kind USD at open, with the wallet address the service assigns, under the User_ID
    reads: [user]
    inputs:
      user:
        type: text
        required: true
        means: the User_ID the wallet opens under
      kind:
        type: text
        required: false
        when_empty: USD
        means: the wallet's kind, USD when the entry is empty
    outcomes: [usd wallet opened, refused]
    affects:
      wallet: {change: created, to: open, copies: {kind: kind}}
    authorization:
      actors: [wallet operator]
      when: "actor.name == 'wallet operator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: enrollment opens a user's US dollar wallet (Q4.4); the wallet operator may open one again
    public:
      public_name: wallet.open_usd
      result_classes:
        usd wallet opened: accepted
        refused: refused
      says:
        usd wallet opened: The USD wallet is open.
    interface:
      through: a web page
      enters:
        user: the User_ID
      sees: one status
      updates: opens a USD wallet
    type: simple
    trigger: {intent: open usd wallet}
    announces: [EV-7]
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
    visible: [user, kind, stage]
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
      sees: the wallets, each with its wallet address, kind and User_ID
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

LS-3:
  kind: listener
  title: "An enrolled user gets their ETH wallet"
  from: [Q4.4]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: open eth wallet
    event: user enrolled
    inputs:
      - {input: user, carried: user}
    reason: every enrolled user needs a ether wallet, and nobody has to ask for it

LS-4:
  kind: listener
  title: "An enrolled user gets their BTC wallet"
  from: [Q4.4]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: open btc wallet
    event: user enrolled
    inputs:
      - {input: user, carried: user}
    reason: every enrolled user needs a bitcoin wallet, and nobody has to ask for it

LS-5:
  kind: listener
  title: "An enrolled user gets their USD wallet"
  from: [Q4.4]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: open usd wallet
    event: user enrolled
    inputs:
      - {input: user, carried: user}
    reason: every enrolled user needs a US dollar wallet, and nobody has to ask for it
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does enrollment start, what does forget leave, and what does web_contacts hear back? | Q4.1 to Q4.6 |
| C4.2 | What may the wallet operator do? | Q4.7 to Q4.10 |
| C4.3 | Which settings may the business change? | Q4.12, Q4.13 |

## Q5 · When are two the same?

`Q5.1` Two users are the same person when their contact references match exactly. The service
refuses a second user for a reference, so each person holds one User_ID.

`Q5.2` A request may carry a request identity. When a request arrives again under the same identity,
the platform repeats the first outcome, and changes nothing. A repeated enrollment therefore keeps
one User_ID and opens one wallet. The platform refuses the same identity with other input.

`Q5.3` web_contacts never reuses a contact id, so a person who returns after forget gets a new
reference and a new User_ID.

```yaml
RU-1:
  kind: rule
  title: "One user for each reference"
  from: [Q5.1, Q5.2, Q5.3]
  feeds: []
  label: platform constraint
  since: CR_0
  value:
    kind: record
    holds: a new user's contact reference matches no user's contact reference, exactly
    at: user
    enforced_by: the user's contact reference is unique within the service (RC-1); the create step refuses a second user with it
    refuses_with: This person is already enrolled.
RU-2:
  kind: rule
  title: "A wallet's kind is ETH, BTC or USD"
  from: [Q4.8]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: open wallet
    holds: "kind == 'ETH' || kind == 'BTC' || kind == 'USD'"
    refuses_with: The kind is ETH, BTC or USD.
    reason: web_wallet keeps ether, bitcoin and US dollar wallets

RU-3:
  kind: rule
  title: "Open ETH wallet opens only ETH wallets"
  from: [Q4.4]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: open eth wallet
    holds: "kind == 'ETH'"
    refuses_with: This operation opens only ETH wallets.
    reason: each open operation opens wallets of its own kind

RU-4:
  kind: rule
  title: "Open BTC wallet opens only BTC wallets"
  from: [Q4.4]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: open btc wallet
    holds: "kind == 'BTC'"
    refuses_with: This operation opens only BTC wallets.
    reason: each open operation opens wallets of its own kind

RU-5:
  kind: rule
  title: "Open USD wallet opens only USD wallets"
  from: [Q4.4]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: open usd wallet
    holds: "kind == 'USD'"
    refuses_with: This operation opens only USD wallets.
    reason: each open operation opens wallets of its own kind
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | When are two users the same, and what of the same request twice? | Q5.1 to Q5.3 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **Two subdomains.** The identity subdomain keeps the users: each User_ID and its contact reference. The
wallet subdomain keeps the wallets. Each runs its own workflows, and changes only its own records.

| Item | Subdomain | Changes? |
| --- | --- | --- |
| `Q6.2` User: the User_ID, which the service assigns, and its stage, active | identity | Never |
| `Q6.3` The user's contact reference: web_contacts' reference for the person, unique within the service | identity | Never in CR_0 |
| `Q6.4` No other record ties a User_ID to a person. Only web_contacts can tell which contact a reference names | identity | Never |
| `Q6.5` Wallet: the wallet address, which the service assigns; the User_ID it opened under; its kind, ETH, BTC or USD; and its stage, open | wallet | Never in CR_0 |

`Q6.6` The wallet subdomain reads a user only to check that the User_ID exists. No wallet workflow
reads a contact reference.

`Q6.7` **What stays private.** web_wallet keeps no name, email address or KYC evidence. No event
carries a reference. `DBEV_USER_ENROLLED` carries the User_ID alone, and stays inside web_wallet.
No reply gives a User_ID or a wallet address. No workflow shows a contact reference to anyone.

`Q6.8` **How a record ends.** No record ends in CR_0. When web_contacts forgets a person, it deletes
the contact, and nobody can work out the reference again. The user and its wallets stay, tied to
nobody anyone can name.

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
    purpose: the users, each with its User_ID and web_contacts' reference for the person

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
  from: [Q6.2, Q6.3, Q6.4, Q2.5, Q2.6, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: user
    subdomain: identity
    identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes
    fields:
      contact reference: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: This person is already enrolled.}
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
      kind: {type: text, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [open wallet, open eth wallet, open btc wallet, open usd wallet]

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
        - {to: open, by: open eth wallet}
        - {to: open, by: open btc wallet}
        - {to: open, by: open usd wallet}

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
      atomic_with: [enroll user, open wallet, open eth wallet, open btc wallet, open usd wallet, list wallets]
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
    staff_see: the wallet operator sees each wallet's address and User_ID, and never a contact reference
    the_link: only enroll user writes a user's contact reference, and no workflow reads it
    forgetting_a_person: web_contacts deletes the contact, so nobody can work out the reference; the user and its wallets stay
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
| `Q6.14` Enroll | Create a user, with a new User_ID, for web_contacts' reference | Open a wallet |
| `Q6.15` Wallet | One account a user holds. As an input, its wallet address | The user |
| `Q6.16` Wallet address | The identifier the service assigns a wallet when it opens | The User_ID |
| `Q6.17` Forget | web_contacts deletes a contact, so nobody can work out its reference again. web_wallet runs nothing in CR_0 | Delete a wallet |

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
  title: "Enroll"
  from: [Q6.14]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: enroll, means: "Create a user, with a new User_ID, for web_contacts' reference. Not opening a wallet"}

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
  value: {term: forget, means: "web_contacts deletes a contact, so nobody can work out its reference again. web_wallet runs nothing in CR_0"}

TM-8:
  kind: term
  title: "Kind"
  from: [Q6.5, Q2.7]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: kind, means: "What a wallet holds: ETH for ether, BTC for bitcoin, or USD for US dollars"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which subdomain keeps which record, and what stays private? | Q6.1 to Q6.10 |
| C6.2 | Which words could a reader take two ways? | Q6.11 to Q6.17 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each successful run announces one event (Q8.5, Q8.7, Q8.8 and Q8.20 to Q8.22). Only web_wallet hears them in CR_0.

| Change | Workflow | Plan |
| --- | --- | --- |
| `Q7.2` `CR_0` | The six workflows of Q8.1, Q8.3, Q8.4 and Q8.17 to Q8.19 | This change |
| `Q7.3` web_contacts `CR_3` | KYC accepts a person who asked for a wallet, and web_contacts requests an enrollment | web_contacts hears the reply, and keeps it in its trail |
| `Q7.4` Later | web_wallet erases a user's reference when web_contacts forgets the person | Waits for a state step that finds a record by a unique field (Q9.16) |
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
    heard_by: [WF-5, WF-6, WF-7]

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
      workflow: [enroll user, open wallet, list wallets, open eth wallet, open btc wallet, open usd wallet]
      plan: this change
    - change: web_contacts CR_3
      workflow: [accept KYC]
      plan: KYC at web_contacts requests an enrollment
    - change: later
      workflow: [sign in, see my wallets, open my own wallet, forget a user]
      plan: waits for login

EV-5:
  kind: event
  title: "An ETH wallet opened"
  from: [Q7.1, Q4.4, Q8.20]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: open eth wallet
    event: eth wallet opened
    meaning: "A user holds an ether wallet."
    carries: [wallet]
    heard_by: []

EV-6:
  kind: event
  title: "A BTC wallet opened"
  from: [Q7.1, Q4.4, Q8.21]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: open btc wallet
    event: btc wallet opened
    meaning: "A user holds a bitcoin wallet."
    carries: [wallet]
    heard_by: []

EV-7:
  kind: event
  title: "A USD wallet opened"
  from: [Q7.1, Q4.4, Q8.22]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: open usd wallet
    event: usd wallet opened
    meaning: "A user holds a US dollar wallet."
    carries: [wallet]
    heard_by: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the domain announce, and who picks them up? | Q7.1 to Q7.5 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_ENROLL_USER` |
| `Q8.3` Workflow | `DBWF_OPEN_WALLET` |
| `Q8.4` Workflow | `DBWF_LIST_WALLETS` |
| `Q8.5` Event | `DBEV_USER_ENROLLED` |
| `Q8.7` Event | `DBEV_WALLET_OPENED` |
| `Q8.8` Event | `DBEV_WALLETS_LISTED` |
| `Q8.9` Actor | `DBAC_WEB_CONTACTS` |
| `Q8.10` Actor | `DBAC_WALLET_OPERATOR` |
| `Q8.11` Public name | `wallet.enroll` |
| `Q8.13` Public name | `wallet.open` |
| `Q8.14` Public name | `wallet.list` |
| `Q8.15` Service | `enroll` |
| `Q8.17` Workflow | `DBWF_OPEN_ETH_WALLET` |
| `Q8.18` Workflow | `DBWF_OPEN_BTC_WALLET` |
| `Q8.19` Workflow | `DBWF_OPEN_USD_WALLET` |
| `Q8.20` Event | `DBEV_ETH_WALLET_OPENED` |
| `Q8.21` Event | `DBEV_BTC_WALLET_OPENED` |
| `Q8.22` Event | `DBEV_USD_WALLET_OPENED` |
| `Q8.23` Public name | `wallet.open_eth` |
| `Q8.24` Public name | `wallet.open_btc` |
| `Q8.25` Public name | `wallet.open_usd` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, actors, public names and services? | Q8.1 to Q8.25 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_0`:**

- `Q9.2` Personal profiles, KYC and its evidence: web_contacts keeps them, and its `CR_3` brings KYC.
- `Q9.3` A person's own view of their wallets, and opening one themselves: a later change, after login.
- `Q9.4` A wallet address worked out from a key, holding keys, balances and transactions: a later
  change. Until then each wallet's address is an opaque account number that the service assigns,
  and no ether, bitcoin or dollar can reach it. A real ETH or BTC address comes from a key, and the
  wallet keeps its kind when that change arrives.
- `Q9.5` Closing a wallet: a later change.
- `Q9.6` A pseudonymous identity for any domain but web_wallet. When a second domain needs one, the
  identity subdomain becomes a domain of its own, and gives each domain it serves its own User_ID.
- `Q9.13` Paying web_shop from a wallet: a later change, once web_shop needs it.
- `Q9.14` Telling web_contacts that the wallets opened, and the wallet notice: a later change, once a request
  may take a field of the record it is about.
- `Q9.16` A forget inside web_wallet, which erases a user's reference: a later change, once a state step
  finds a record by a unique field. Until then web_contacts' forget leaves the user tied to nobody.
- `Q9.17` A check that the User_ID the wallet operator gives belongs to a user: a later change, once a
  create step checks the record a reference names. Until then the operator types the User_ID with
  care, and enrollment always opens its wallets under a user that exists.

`Q9.7` **Decided in this change:**

- `Q9.8` The service makes each User_ID and each wallet address as a keyed address: the store's
  counter hashed with web_wallet's secret. It is opaque, and comes from no personal detail. Whoever
  holds the secret can list them in order, and the platform alone holds it.
- `Q9.9` web_contacts hears the enrollment's reply, and nothing tells it when the wallets open.
- `Q9.10` web_wallet claims authority of its own, and the conformance federation may compose it (Q2.11).
- `Q9.11` A signed-in person reaches their own User_ID when login arrives: web_contacts authenticates
  them, and an authorized identity workflow resolves web_contacts' reference to the User_ID.
- `Q9.12` Today the two subdomains share one store, reader standing covers the whole platform, and
  the evidence keeps each request's plain values. The platform ledger closes these three gaps for
  every domain alike, and web_wallet proceeds meanwhile.

`Q9.15` **Not decided yet:** nothing.

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | Which choices did this change settle, and which wait? | Q9.7 to Q9.12 |

## Q10 · Can you give examples?

`Q10.1` A reference is an opaque value web_contacts gives. The examples use `a1f4e09c` for Bachi
Peachy and `5c7d2e81` for Bachi, both from the cast in `pgc-ri2-conformance/cast/CAST.json`. No
example names a person to web_wallet.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` No users | web_contacts enrolls `a1f4e09c` | Enrolled under a new User_ID; three wallets open under it, ETH, BTC and USD | This change |
| `Q10.3` `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | Refused: "This person is already enrolled." No second wallet | This change |
| `Q10.4` No users | The wallet operator enrolls `a1f4e09c` | Refused: "Not authorized." | This change |
| `Q10.8` `a1f4e09c` enrolled | The wallet operator opens another ETH wallet for its User_ID | Opened; the User_ID holds four wallets | This change |
| `Q10.10` `a1f4e09c` enrolled | web_contacts opens a wallet for its User_ID | Refused: "Not authorized." | This change |
| `Q10.11` `a1f4e09c` enrolled | The wallet operator lists the wallets | Three wallets, each with its kind and User_ID | This change |
| `Q10.12` `a1f4e09c` enrolled | web_contacts lists the wallets | Refused: "Not authorized." | This change |
| `Q10.13` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind EUR for its User_ID | Refused: "The kind is ETH, BTC or USD." | This change |
| `Q10.14` `a1f4e09c` enrolled | The wallet operator opens an ETH wallet through `wallet.open_eth` | Opened; the User_ID holds four wallets | This change |
| `Q10.15` `a1f4e09c` enrolled | The wallet operator opens a BTC wallet through `wallet.open_btc` | Opened; the User_ID holds four wallets | This change |
| `Q10.16` `a1f4e09c` enrolled | The wallet operator opens a USD wallet through `wallet.open_usd` | Opened; the User_ID holds four wallets | This change |
| `Q10.17` `a1f4e09c` enrolled | web_contacts opens an ETH wallet through `wallet.open_eth` | Refused: "Not authorized." | This change |
| `Q10.18` `a1f4e09c` enrolled | web_contacts opens a BTC wallet through `wallet.open_btc` | Refused: "Not authorized." | This change |
| `Q10.19` `a1f4e09c` enrolled | web_contacts opens a USD wallet through `wallet.open_usd` | Refused: "Not authorized." | This change |
| `Q10.20` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_eth` | Refused: "This operation opens only ETH wallets." | This change |
| `Q10.21` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind USD through `wallet.open_btc` | Refused: "This operation opens only BTC wallets." | This change |
| `Q10.22` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_usd` | Refused: "This operation opens only USD wallets." | This change |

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
    caller: web_contacts
    given: no users
    request: {contact reference: a1f4e09c}
    then: user enrolled
    keeps: a user at active with a new User_ID and the contact reference, and a trail entry
    delivers: [btc wallet opened, eth wallet opened, usd wallet opened]
    because: no user holds the reference; the event opens the three wallets

RN-2:
  kind: case
  title: "A person is enrolled once"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: enroll user
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1
    request: {contact reference: a1f4e09c}
    then: refused, already enrolled
    shows: {message: This person is already enrolled.}
    keeps: only a trail entry
    because: a user already holds the reference, so no second User_ID and no second wallet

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
    given: no users
    request: {contact reference: a1f4e09c}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_contacts enrolls a person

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
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1", kind: ETH}
    then: wallet opened
    shows: {message: The wallet is open.}
    keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
    because: one User_ID may hold several wallets

RN-9:
  kind: case
  title: "Only the wallet operator opens a wallet"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open wallet
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1
    request: {user: "@RN-1", kind: ETH}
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
    given: the user of RN-1, with its three wallets
    request: {}
    then: wallets listed
    keeps: a trail entry
    because: the operator sees each wallet's address and User_ID, and never a contact reference

RN-11:
  kind: case
  title: "Only the wallet operator lists the wallets"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list wallets
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts never sees a wallet
RN-12:
  kind: case
  title: "A wallet's kind is ETH, BTC or USD"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1", kind: EUR}
    then: refused
    shows: {message: "The kind is ETH, BTC or USD."}
    keeps: only a trail entry
    because: web_wallet keeps ether, bitcoin and US dollar wallets

RN-13:
  kind: case
  title: "The wallet operator opens an ETH wallet"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open eth wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: eth wallet opened
    shows: {message: The ETH wallet is open.}
    keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
    because: one User_ID may hold several wallets of a kind

RN-14:
  kind: case
  title: "The wallet operator opens a BTC wallet"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open btc wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: btc wallet opened
    shows: {message: The BTC wallet is open.}
    keeps: a fourth wallet, of kind BTC, at open under the User_ID, and a trail entry
    because: one User_ID may hold several wallets of a kind

RN-15:
  kind: case
  title: "The wallet operator opens a USD wallet"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open usd wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: usd wallet opened
    shows: {message: The USD wallet is open.}
    keeps: a fourth wallet, of kind USD, at open under the User_ID, and a trail entry
    because: one User_ID may hold several wallets of a kind

RN-16:
  kind: case
  title: "web_contacts may not open an ETH wallet"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open eth wallet
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts only enrolls, and only the wallet operator opens wallets

RN-17:
  kind: case
  title: "web_contacts may not open a BTC wallet"
  from: [Q10.18]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open btc wallet
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts only enrolls, and only the wallet operator opens wallets

RN-18:
  kind: case
  title: "web_contacts may not open a USD wallet"
  from: [Q10.19]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open usd wallet
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: web_contacts only enrolls, and only the wallet operator opens wallets

RN-19:
  kind: case
  title: "Open ETH wallet opens only ETH wallets"
  from: [Q10.20]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open eth wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1", kind: BTC}
    then: refused
    shows: {message: "This operation opens only ETH wallets."}
    keeps: only a trail entry
    because: each open operation opens wallets of its own kind

RN-20:
  kind: case
  title: "Open BTC wallet opens only BTC wallets"
  from: [Q10.21]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open btc wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1", kind: USD}
    then: refused
    shows: {message: "This operation opens only BTC wallets."}
    keeps: only a trail entry
    because: each open operation opens wallets of its own kind

RN-21:
  kind: case
  title: "Open USD wallet opens only USD wallets"
  from: [Q10.22]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: open usd wallet
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: "@RN-1", kind: BTC}
    then: refused
    shows: {message: "This operation opens only USD wallets."}
    keeps: only a trail entry
    because: each open operation opens wallets of its own kind
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the rules, with real values? | Q10.1 to Q10.22 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` None.
