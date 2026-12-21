# CR_3 Problem Statement · `web_wallet`

> This CR holds only what it changes. The tools compose it with `CR_0` to `CR_2` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it,
> and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_wallet` | `CR_3`: a wallet opens only under a User_ID that web_wallet knows | `DBWF_OPEN_WALLET`, `DBWF_OPEN_ETH_WALLET`, `DBWF_OPEN_BTC_WALLET`, `DBWF_OPEN_USD_WALLET` | The worker, as the owner's proxy | Owner |

---

## Q4 · How does the interaction start and end?

1. `Q4.1` **A wallet opens under a known user.** Before web_wallet opens a wallet, it finds the user the
   User_ID names. When no active user has it, web_wallet refuses with "No user has this User_ID." and
   opens nothing. This amends `CR_0`'s Q4.4 and Q4.8, which checked the kind alone.
2. `Q4.2` The check covers all four operations that open a wallet. After enrollment it always passes,
   since the event names the user just enrolled.

```yaml
WF-3:
  kind: workflow
  title: "Open a wallet"
  from: [Q4.1, Q4.2]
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
    outcomes: [wallet opened, "refused, user unknown", refused]
    finds:
      user: {missing: "refused, user unknown", out_of_state: "refused, user unknown", in: [active]}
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
        refused, user unknown: refused
        refused: refused
      says:
        wallet opened: The wallet is open.
        refused, user unknown: No user has this User_ID.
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
  from: [Q4.1, Q4.2]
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
    outcomes: [eth wallet opened, "refused, user unknown", refused]
    finds:
      user: {missing: "refused, user unknown", out_of_state: "refused, user unknown", in: [active]}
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
        refused, user unknown: refused
        refused: refused
      says:
        eth wallet opened: The ETH wallet is open.
        refused, user unknown: No user has this User_ID.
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
  from: [Q4.1, Q4.2]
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
    outcomes: [btc wallet opened, "refused, user unknown", refused]
    finds:
      user: {missing: "refused, user unknown", out_of_state: "refused, user unknown", in: [active]}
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
        refused, user unknown: refused
        refused: refused
      says:
        btc wallet opened: The BTC wallet is open.
        refused, user unknown: No user has this User_ID.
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
  from: [Q4.1, Q4.2]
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
    outcomes: [usd wallet opened, "refused, user unknown", refused]
    finds:
      user: {missing: "refused, user unknown", out_of_state: "refused, user unknown", in: [active]}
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
        refused, user unknown: refused
        refused: refused
      says:
        usd wallet opened: The USD wallet is open.
        refused, user unknown: No user has this User_ID.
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
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | Under which User_ID may a wallet open? | Q4.1, Q4.2 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` The change announces no new event. A refusal announces nothing.

```yaml
DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q4.1, Q7.1]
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
    - change: CR_3
      workflow: [open wallet, open eth wallet, open btc wallet, open usd wallet]
      plan: every wallet opens under a user web_wallet knows
    - change: later
      workflow: [open my own wallet]
      plan: a person's own upkeep
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Does anyone hear a refusal? | Q7.1 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_3`:** the wallets of a forgotten user, which stay as `CR_2` left them.

`Q9.2` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q4.1, Q9.1, Q9.2]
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
      wallet operator may open more for a user web_wallet knows. A person who signs in sees their own wallets: web_contacts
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
| C9.1 | What does CR_3 leave out? | Q9.1, Q9.2 |

## Q10 · Can you give examples?

`Q10.1` The examples use the User_ID `nobody`, which web_wallet never assigns.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` No users | The wallet operator asks to open wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." | This change |
| `Q10.3` No users | The wallet operator asks to open ETH wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." | This change |
| `Q10.4` No users | The wallet operator asks to open BTC wallet for the User_ID `nobody`, of kind BTC | Refused: "No user has this User_ID." | This change |
| `Q10.5` No users | The wallet operator asks to open USD wallet for the User_ID `nobody`, of kind USD | Refused: "No user has this User_ID." | This change |

```yaml
RN-37:
  kind: case
  title: "Open wallet refuses a User_ID nobody holds"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: open wallet
    caller: wallet operator
    given: no users
    request: {user: nobody, kind: ETH}
    then: refused, user unknown
    shows: {message: No user has this User_ID.}
    keeps: no new wallet, and a trail entry
    because: no user has the User_ID

RN-38:
  kind: case
  title: "Open eth wallet refuses a User_ID nobody holds"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: open eth wallet
    caller: wallet operator
    given: no users
    request: {user: nobody, kind: ETH}
    then: refused, user unknown
    shows: {message: No user has this User_ID.}
    keeps: no new wallet, and a trail entry
    because: no user has the User_ID

RN-39:
  kind: case
  title: "Open btc wallet refuses a User_ID nobody holds"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: open btc wallet
    caller: wallet operator
    given: no users
    request: {user: nobody, kind: BTC}
    then: refused, user unknown
    shows: {message: No user has this User_ID.}
    keeps: no new wallet, and a trail entry
    because: no user has the User_ID

RN-40:
  kind: case
  title: "Open usd wallet refuses a User_ID nobody holds"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_3
  value:
    when: open usd wallet
    caller: wallet operator
    given: no users
    request: {user: nobody, kind: USD}
    then: refused, user unknown
    shows: {message: No user has this User_ID.}
    keeps: no new wallet, and a trail entry
    because: no user has the User_ID
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which refusals show the check, with real values? | Q10.1 to Q10.5 |
