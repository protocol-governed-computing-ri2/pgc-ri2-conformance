# CR_2 Problem Statement · `web_wallet`

> This CR holds only what it changes. The tools compose it with `CR_0` and `CR_1` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it,
> and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_wallet` | `CR_2`: when web_contacts forgets a person, it asks web_wallet to forget them too, and web_wallet deletes their user | `DBWF_FORGET_USER` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_contacts ask web_wallet to forget a
person. This amends `CR_1`'s Q2.1.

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
      reason: "The conformance federation lets web_contacts ask web_wallet to enroll and to forget a person, and lets web_wallet ask web_contacts for its reference for a signed-in person."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | What may web_contacts now ask of web_wallet? | Q2.1 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Forget a user.** When web_contacts forgets a person, it asks web_wallet to forget them.
   The request holds web_contacts' own reference for the person, and nothing else.
2. `Q4.2` The platform finds the user whose contact reference matches, and web_wallet deletes that
   user with its contact reference. Nobody can then link the User_ID to the person.
3. `Q4.3` The person's wallets stay, under the User_ID, with their addresses, kinds and stages. The
   wallet operator still lists them. No person can list them as their own, because no user holds
   the reference any more.
4. `Q4.4` web_wallet refuses a reference that names no user with "refused, not enrolled". It
   refuses anyone but web_contacts with "Not authorized."
5. `Q4.5` web_wallet replies with the outcome only.

```yaml
WF-9:
  kind: workflow
  title: "Forget a user"
  from: [Q4.1, Q4.2, Q4.3, Q4.4, Q8.1, Q8.2]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_2
  value:
    operation: forget user
    subdomain: identity
    does: change
    thing: user
    may_change: everything; forget deletes the user
    keeps: nothing; the User_ID stays only on the wallets
    inputs:
      user:
        type: text
        required: true
        by: contact reference
        means: web_contacts' own reference for the person
    outcomes: [user forgotten, "refused, not enrolled", refused]
    finds:
      user: {missing: "refused, not enrolled", out_of_state: "refused, not enrolled"}
    affects:
      user:
        change: deleted
        from: active
        to: deleted
    authorization:
      actors: [web_contacts]
      when: "actor.name == 'web_contacts'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_wallet changes anything
      reason: only web_contacts forgets a person, when it forgets the contact (Q4.4)
    public:
      public_name: wallet.forget
      result_classes:
        user forgotten: accepted
        refused, not enrolled: refused
        refused: refused
      says:
        user forgotten: The user is deleted. Their wallets stay under the User_ID.
        refused, not enrolled: No user holds this reference.
    interface:
      through: a request from web_contacts
      enters:
        user: web_contacts' own reference for the person
      sees: the outcome, and nothing else
      updates: deletes the user
    type: simple
    trigger: {intent: forget user}
    announces: [EV-9]
    saved_together: [user, the activity trail entry]
    sisters: []

SV-2:
  kind: service
  title: "web_contacts asks web_wallet to forget a person"
  from: [Q4.1, Q4.5]
  feeds: [C-7]
  label: decision
  since: CR_2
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
    reason: web_contacts forgets the person, and web_wallet follows so no record links the User_ID to them

LS-2:
  kind: listener
  title: "web_contacts' forget request forgets the user"
  from: [Q4.1, Q4.2]
  feeds: [O-6]
  label: decision
  since: CR_2
  value:
    operation: forget user
    request: forget
    from: web_contacts
    inputs:
      - {input: user, field: reference}
    reason: web_contacts forgot the person, and web_wallet trusts that decision
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | What does web_wallet delete, and what stays? | Q4.1 to Q4.3 |
| C4.2 | Who may ask, and what does the reply give? | Q4.4, Q4.5 |

## Q5 · What stages does a record go through?

`Q5.1` A user starts active. Forget moves them to deleted, and deleted is final. This amends
`CR_0`'s Q6.3.

```yaml
LC-1:
  kind: lifecycle
  title: "The user's stages"
  from: [Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: user
    lifecycle:
      states: [active, deleted]
      initial: [active]
      final: [deleted]
      transitions:
        - {to: active, by: enroll user}
        - {from: active, to: deleted, by: forget user}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | Which stages does a user now pass through? | Q5.1 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` Forget user now also writes the user.
2. `Q6.2` The activity trail keeps each forget request, admitted or refused.

```yaml
RC-1:
  kind: record
  title: "The user"
  from: [Q6.1]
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
    written_by: [enroll user, forget user]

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
        and time, the request identity, the record's identity when there is one, and the outcome.
      leaves_out: every personal detail, which web_wallet never holds
      reviewed_by: the wallet operator
      removed_by: nobody; the trail keeps every entry
      atomic_with: [enroll user, open wallet, open eth wallet, open btc wallet, open usd wallet, list wallets, list my wallets, forget user]
      platform_records: >-
        the requests that the platform refuses before web_wallet runs. The platform keeps them
        under its own evidence rules.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which records does forget write? | Q6.1, Q6.2 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Forget user announces `DBEV_USER_FORGOTTEN`, which carries nothing. Nobody hears it.

```yaml
EV-9:
  kind: event
  title: "A user is forgotten"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_2
  value:
    operation: forget user
    event: user forgotten
    meaning: "web_wallet deleted a user, and no record links their User_ID to a person any more."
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
    - change: CR_2
      workflow: [forget user]
      plan: web_wallet forgets a person when web_contacts does
    - change: later
      workflow: [open my own wallet]
      plan: a person's own upkeep
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which event does the change announce, and who hears it? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_FORGET_USER` |
| `Q8.2` Event | `DBEV_USER_FORGOTTEN` |
| `Q8.3` Service | `forget`, which web_wallet serves |
| `Q8.4` Public name | `wallet.forget` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflow, event, service and public name? | Q8.1 to Q8.4 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_2`:**

- `Q9.2` Closing or deleting the wallets of a forgotten user: a later change, once wallets hold
  money.
- `Q9.3` A person opening another wallet themselves: a later change.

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
      web_contacts forgets the person, it asks web_wallet to forget them too. web_wallet deletes
      the user with the reference, and the wallets stay under the User_ID alone.
    leaves_out:
      - Personal profiles, KYC and its evidence, which web_contacts keeps.
      - A person opening a wallet themselves, which a later change adds.
      - Closing the wallets of a forgotten user, which a later change adds.
      - A wallet address worked out from a key, balances and transactions.
      - Paying web_shop from a wallet.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_2 leave out, and what did the owner decide? | Q9.1 to Q9.4 |

## Q10 · Can you give examples?

`Q10.1` The examples use the references of `CR_0`: `a1f4e09c` for Bachi Peachy and `5c7d2e81` for
Bachi, who holds no wallet.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `a1f4e09c` | The user is deleted; the three wallets stay | This change |
| `Q10.3` `a1f4e09c` forgotten | The person under `a1f4e09c` lists their wallets | Refused: "Not authorized." | This change |
| `Q10.4` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `5c7d2e81` | Refused, not enrolled | This change |
| `Q10.5` `a1f4e09c` enrolled | The wallet operator asks to forget `a1f4e09c` | Refused: "Not authorized." | This change |

```yaml
RN-33:
  kind: case
  title: "web_contacts forgets a person"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget user
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: a1f4e09c}
    then: user forgotten
    keeps: the three wallets and a trail entry; the user is gone
    because: the reference names the user of RN-1

RN-34:
  kind: case
  title: "A forgotten person has no wallets of their own"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: list my wallets
    caller: person
    after: [RN-1, RN-33]
    given: the user of RN-1, forgotten
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: no user holds the reference a1f4e09c any more

RN-35:
  kind: case
  title: "A reference that names no user is refused"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget user
    caller: web_contacts
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: 5c7d2e81}
    then: refused, not enrolled
    shows: {message: No user holds this reference.}
    keeps: only a trail entry
    because: no user holds the reference 5c7d2e81

RN-36:
  kind: case
  title: "The wallet operator cannot forget a person"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_2
  value:
    when: forget user
    caller: wallet operator
    after: [RN-1]
    given: the user of RN-1, with its three wallets
    request: {user: a1f4e09c}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_contacts forgets a person
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the forget, with real values? | Q10.1 to Q10.5 |
