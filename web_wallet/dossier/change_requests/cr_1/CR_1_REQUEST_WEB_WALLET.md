# CR_1 Problem Statement · `web_wallet`

> This CR holds only what it changes. The tools compose it with `CR_0` into the full package (D57).
> Each `Clarify` table names a question the worker asked about the lines above it, and the lines
> that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_wallet` | `CR_1`: a person who signed in sees their own wallets, under web_contacts' reference for them, and never another person's | `DBWF_LIST_MY_WALLETS` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_wallet ask web_contacts for its
reference for a signed-in person. This amends `CR_0`'s Q2.12.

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
      reason: "The conformance federation lets web_contacts ask web_wallet to enroll a person, and lets web_wallet ask web_contacts for its reference for a signed-in person."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | What may web_wallet ask of another member? | Q2.1 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` A person who holds wallets | Lists their own wallets | See another person's wallets, or learn which contact a reference names |

`Q3.2` A person signs in once, by name. When they open web_wallet's pages, the platform asks
web_contacts for web_wallet's reference for them, and web_wallet sees them only under that
reference. web_wallet never learns their name or email address. This amends `CR_0`'s Q3.3.

```yaml
AC-3:
  kind: actor
  title: "A person who holds wallets"
  from: [Q3.1, Q3.2, Q8.3]
  feeds: [B-4]
  label: decision
  since: CR_1
  value:
    actor: person
    sample_name: a1f4e09c
    signs_in_through: {from: web_contacts, service: pseudonym}
    identified_by: >-
      web_contacts' reference for them, which the platform gives in place of their sign-in name. The
      service reads that reference and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who sees their own wallets, and how does web_wallet know them? | Q3.1, Q3.2 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **List my wallets.** A person who signed in lists their wallets. The platform finds the
   person's user by the reference web_wallet sees, and the list shows only the wallets that user
   holds: at most 100, in the order they opened, each with its wallet address, kind and stage.
2. `Q4.2` A person whose reference names no user is refused with "Not authorized." So is anyone else
   who is not a person: the wallet operator and web_contacts.
3. `Q4.3` The wallet subdomain reads only wallets. The platform resolves the person to their user
   through the identity subdomain's record before the operation runs, so no wallet workflow reads a
   reference.

```yaml
WF-8:
  kind: workflow
  title: "List my wallets"
  from: [Q4.1, Q4.2, Q4.3, Q8.1, Q8.2, Q8.4]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: list my wallets
    subdomain: wallet
    does: query
    thing: wallet
    inputs:
      kind:
        type: text
        required: false
        when_empty: ""
        means: the kind to list, or nothing for every kind
    outcomes: [my wallets listed, refused]
    filters:
      match: {kind: kind}
      same_when: exactly
      states: [open]
      when_none_given: lists every record
    visible: [kind, stage]
    at_most: 100
    authorization:
      actors: [person]
      account: true
      when: "actor.name != '' && actor.name != 'wallet operator' && actor.name != 'web_contacts'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet reads any wallet
      reason: a person sees only the wallets their own user holds (Q4.1)
    public:
      public_name: wallet.my_wallets
      result_classes:
        my wallets listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        kind: a kind, or nothing for every wallet
      sees: their own wallets, each with its wallet address, kind and stage
      updates: nothing
    type: simple
    trigger: {intent: list my wallets}
    announces: [EV-8]
    saved_together: [the activity trail entry]
    sisters: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | What does a person see, and who is refused? | Q4.1 to Q4.3 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` Each wallet now belongs to its user: the user is the account that owns it. A list under a
   person's account shows only the wallets that account owns. The wallet operator's list still shows
   every wallet.
2. `Q6.2` A run an event starts opens each wallet under the user the event carries. A person who
   lists their wallets never names a user; the platform finds it.

```yaml
RC-3:
  kind: record
  title: "The wallet"
  from: [Q6.1, Q6.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: wallet
    subdomain: wallet
    identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes
    object_owner: user
    fields:
      user: {type: reference, of: user, role: attribute, required: true}
      kind: {type: text, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [open wallet, open eth wallet, open btc wallet, open usd wallet]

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
        and time, the request identity, the record's identity when there is one, and the outcome.
      leaves_out: every personal detail, which web_wallet never holds
      reviewed_by: the wallet operator
      removed_by: nobody; the trail keeps every entry
      atomic_with: [enroll user, open wallet, open eth wallet, open btc wallet, open usd wallet, list wallets, list my wallets]
      platform_records: >-
        the requests that the platform refuses before web_wallet runs. The platform keeps them
        under its own evidence rules.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Who owns a wallet, and how does a person reach only their own? | Q6.1, Q6.2 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` List my wallets announces `DBEV_MY_WALLETS_LISTED`, which carries nothing. Nobody hears it.

```yaml
EV-8:
  kind: event
  title: "A person listed their wallets"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: list my wallets
    event: my wallets listed
    meaning: "A person looked at their own wallets, and nothing changed."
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
      workflow: [enroll user, open wallet, list wallets, open eth wallet, open btc wallet, open usd wallet]
      plan: enrollment and the three wallets
    - change: CR_1
      workflow: [list my wallets]
      plan: a person sees their own wallets
    - change: later
      workflow: [open my own wallet, forget a user, the wallet notice]
      plan: a person's own upkeep, forget inside web_wallet, and the email after the wallets open
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which event does the change announce, and who hears it? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_LIST_MY_WALLETS` |
| `Q8.2` Event | `DBEV_MY_WALLETS_LISTED` |
| `Q8.3` Actor | `DBAC_PERSON` |
| `Q8.4` Public name | `wallet.my_wallets` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflow, event, actor and public name? | Q8.1 to Q8.4 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_1`:**

- `Q9.2` A person opening another wallet themselves: a later change.
- `Q9.3` Login with a link: a later slice. Until then the platform takes the sign-in name on trust,
  and web_contacts' reference for a person is only as sure as that name.

`Q9.4` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q4.1]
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
      wallet operator may open more. A person who signs in sees their own wallets: web_contacts
      gives web_wallet its reference for them, and the platform finds their user by it. When
      web_contacts forgets the person, it deletes the contact, and nobody can work out the
      reference again.
    leaves_out:
      - Personal profiles, KYC and its evidence, which web_contacts keeps.
      - A person opening a wallet themselves, which a later change adds.
      - Telling web_contacts that the wallets opened, and the wallet notice, which a later change adds.
      - A wallet address worked out from a key, balances and transactions.
      - Paying web_shop from a wallet.
      - A forget inside web_wallet, which waits for a state step that finds a record by a unique field.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_1 leave out, and what did the owner decide? | Q9.1 to Q9.4 |

## Q10 · Can you give examples?

`Q10.1` The examples use the references of `CR_0`: `a1f4e09c` for Bachi Peachy and `5c7d2e81` for
Bachi, who holds no wallet.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` `a1f4e09c` enrolled | The person under `a1f4e09c` lists their wallets | Their three wallets, ETH, BTC and USD | This change |
| `Q10.3` `a1f4e09c` enrolled | The person under `5c7d2e81` lists their wallets | Refused: "Not authorized." | This change |
| `Q10.4` `a1f4e09c` enrolled | The wallet operator lists their own wallets | Refused: "Not authorized." | This change |

```yaml
RN-30:
  kind: case
  title: "A person lists their own wallets"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list my wallets
    caller: person
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {}
    then: my wallets listed
    keeps: a trail entry
    because: the reference names the user of RN-1, which owns the three wallets

RN-31:
  kind: case
  title: "A person who holds no wallet is refused"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list my wallets
    caller: 5c7d2e81
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: no user holds the reference 5c7d2e81

RN-32:
  kind: case
  title: "The wallet operator has no wallets of their own"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list my wallets
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only a person lists their own wallets
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show a person's own wallets, with real values? | Q10.1 to Q10.4 |
