# CR_1_DIFF_WEB_WALLET

identity: `web_wallet::DOMAIN_LEDGER_WEB_WALLET` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 1
predecessor: `63dd1d317f91d88c892b159158b4ebaf0189287e44db016cecd69dafe49ed3a7` · baseline `ddf7aa957b289c0f46c0be448f621c0d2119acd9b6864a8677a14ea0bc4fd9a0`

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted. It knows each person by a User_ID, and never by who they are. When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, opaque and never changing, and alone keeps that reference on the user. The wallet subdomain opens three wallets under the User_ID, one each for ETH, BTC and USD, and the wallet operator may open more. A person who signs in sees their own wallets: web_contacts gives web_wallet its reference for them, and the platform finds their user by it. When web_contacts forgets the person, it deletes the contact, and nobody can work out the reference again.
leaves_out:
  - Personal profiles, KYC and its evidence, which web_contacts keeps.
  - A person opening a wallet themselves, which a later change adds.
  - Telling web_contacts that the wallets opened, and the wallet notice, which a later change adds.
  - A wallet address worked out from a key, balances and transactions.
  - Paying web_shop from a wallet.
  - A forget inside web_wallet, which waits for a state step that finds a record by a unique field.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
fields: `through`, such as a web page; `enters`; `sees`; `updates`; `messages`
```yaml
- through: a request from web_contacts
  enters:
    contact reference: web_contacts' own reference for the person
  sees: the outcome, and nothing else
  updates: enrolls the person under a new User_ID
  messages:
    - Not authorized.
    - This person is already enrolled.
- through: a web page
  enters:
    user: the User_ID and the wallet's kind
  sees: one status
  updates: opens a wallet
  messages:
    - The kind is ETH, BTC or USD.
    - Not authorized.
    - The wallet is open.
- through: a web page
  enters:
    user: a User_ID, or nothing for every wallet
  sees: the wallets, each with its wallet address, kind and User_ID
  updates: nothing
  messages:
    - Not authorized.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens an ETH wallet
  messages:
    - This operation opens only ETH wallets.
    - Not authorized.
    - The ETH wallet is open.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens a BTC wallet
  messages:
    - This operation opens only BTC wallets.
    - Not authorized.
    - The BTC wallet is open.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens a USD wallet
  messages:
    - This operation opens only USD wallets.
    - Not authorized.
    - The USD wallet is open.
- through: a web page
  enters:
    kind: a kind, or nothing for every wallet
  sees: their own wallets, each with its wallet address, kind and stage
  updates: nothing
  messages:
    - Not authorized.
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: web_contacts
  identified_by: the name web_contacts, which the platform gives a request it relays from that member. The service reads that name and never grants it.
- actor: wallet operator
  identified_by: the name wallet operator, which the service takes on trust until login arrives. The service reads that authorization and never grants it.
- actor: person
  signs_in_through:
    from: web_contacts
    service: pseudonym
  identified_by: web_contacts' reference for them, which the platform gives in place of their sign-in name. The service reads that reference and never grants it.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: enroll user
  actors:
    - web_contacts
  when: actor.name == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts enrolls a person, once KYC accepts them (Q3.1)
- operation: open wallet
  actors:
    - wallet operator
  when: actor.name == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: the wallet operator opens another wallet for a user; the first wallet opens when the user is enrolled (Q4.4)
- operation: list wallets
  actors:
    - wallet operator
  when: actor.name == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: only the wallet operator sees the wallets
- operation: open eth wallet
  actors:
    - wallet operator
  when: actor.name == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's ether wallet (Q4.4); the wallet operator may open one again
- operation: open btc wallet
  actors:
    - wallet operator
  when: actor.name == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's bitcoin wallet (Q4.4); the wallet operator may open one again
- operation: open usd wallet
  actors:
    - wallet operator
  when: actor.name == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's US dollar wallet (Q4.4); the wallet operator may open one again
- operation: list my wallets
  actors:
    - person
  account: true
  when: actor.name != '' && actor.name != 'wallet operator' && actor.name != 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: a person sees only the wallets their own user holds (Q4.1)
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
fields: `operation`, `public_name`, `result_classes`, each outcome with its result class; `says`, for an outcome a rule or the authorization does not refuse, the sentence a person sees (P-3); `adds`, for such an outcome, the words its sentence gains when a condition in CEL over the inputs holds, each with `when` and `words`
```yaml
- operation: enroll user
  public_name: wallet.enroll
  result_classes:
    user enrolled: accepted
    refused, already enrolled: refused
    refused: refused
  says:
    refused, already enrolled: This person is already enrolled.
- operation: open wallet
  public_name: wallet.open
  result_classes:
    wallet opened: accepted
    refused: refused
  says:
    wallet opened: The wallet is open.
- operation: list wallets
  public_name: wallet.list
  result_classes:
    wallets listed: accepted
    refused: refused
- operation: open eth wallet
  public_name: wallet.open_eth
  result_classes:
    eth wallet opened: accepted
    refused: refused
  says:
    eth wallet opened: The ETH wallet is open.
- operation: open btc wallet
  public_name: wallet.open_btc
  result_classes:
    btc wallet opened: accepted
    refused: refused
  says:
    btc wallet opened: The BTC wallet is open.
- operation: open usd wallet
  public_name: wallet.open_usd
  result_classes:
    usd wallet opened: accepted
    refused: refused
  says:
    usd wallet opened: The USD wallet is open.
- operation: list my wallets
  public_name: wallet.my_wallets
  result_classes:
    my wallets listed: accepted
    refused: refused
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, design 2a §7.2
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: conformance
  reason: The conformance federation lets web_contacts ask web_wallet to enroll a person, and lets web_wallet ask web_contacts for its reference for a signed-in person.
```

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: enroll user
  subdomain: identity
  does: create
  thing: user
  creates: a user at active, with the User_ID the service assigns, keeping the contact reference
  inputs:
    contact reference:
      type: text
      required: true
      means: web_contacts' own reference for the person
  outcomes:
    - user enrolled
    - refused, already enrolled
    - refused
  refuses:
    refused, already enrolled: contact reference
  affects:
    user:
      change: created
      to: active
  type: simple
- operation: open wallet
  subdomain: wallet
  does: create
  thing: wallet
  creates: a wallet at open, with the wallet address the service assigns, under the User_ID
  inputs:
    user:
      type: text
      required: true
      means: the User_ID the wallet opens under
    kind:
      type: text
      required: true
      means: the wallet's kind, ETH, BTC or USD
  outcomes:
    - wallet opened
    - refused
  affects:
    wallet:
      change: created
      to: open
      copies:
        kind: kind
  type: simple
- operation: list wallets
  subdomain: wallet
  does: query
  thing: wallet
  inputs:
    user:
      type: text
      required: false
      when_empty: ""
      means: the User_ID whose wallets to list, or nothing for every wallet
  outcomes:
    - wallets listed
    - refused
  filters:
    match:
      user: user
    same_when: exactly
    states:
      - open
    when_none_given: lists every record
  visible:
    - user
    - kind
    - stage
  at_most: 100
  type: simple
- operation: open eth wallet
  subdomain: wallet
  does: create
  thing: wallet
  creates: a wallet of kind ETH at open, with the wallet address the service assigns, under the User_ID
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
  outcomes:
    - eth wallet opened
    - refused
  affects:
    wallet:
      change: created
      to: open
      copies:
        kind: kind
  type: simple
- operation: open btc wallet
  subdomain: wallet
  does: create
  thing: wallet
  creates: a wallet of kind BTC at open, with the wallet address the service assigns, under the User_ID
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
  outcomes:
    - btc wallet opened
    - refused
  affects:
    wallet:
      change: created
      to: open
      copies:
        kind: kind
  type: simple
- operation: open usd wallet
  subdomain: wallet
  does: create
  thing: wallet
  creates: a wallet of kind USD at open, with the wallet address the service assigns, under the User_ID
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
  outcomes:
    - usd wallet opened
    - refused
  affects:
    wallet:
      change: created
      to: open
      copies:
        kind: kind
  type: simple
- operation: list my wallets
  subdomain: wallet
  does: query
  thing: wallet
  inputs:
    kind:
      type: text
      required: false
      when_empty: ""
      means: the kind to list, or nothing for every kind
  outcomes:
    - my wallets listed
    - refused
  filters:
    match:
      kind: kind
    same_when: exactly
    states:
      - open
    when_none_given: lists every record
  visible:
    - kind
    - stage
  at_most: 100
  type: simple
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBEV` · traces `3a` §8
fields: `operation`; `event`, named once in the domain; `carries`, the C-1 states the operation affects whose identifiers the event carries; `meaning`, one sentence for the fact the event reports; `subject`, the carried state the fact is about, when the event carries more than one; `fields`, for each carried state, the fields the event carries with it; `published`, `yes` when other members of a federation may subscribe to the event
```yaml
- operation: enroll user
  event: user enrolled
  meaning: A person KYC accepted holds a new User_ID.
  carries:
    - user
- operation: open wallet
  event: wallet opened
  meaning: A user holds a new wallet.
  carries:
    - wallet
- operation: list wallets
  event: wallets listed
  meaning: The wallet operator looked at the wallets, and nothing changed.
  carries: []
- operation: open eth wallet
  event: eth wallet opened
  meaning: A user holds an ether wallet.
  carries:
    - wallet
- operation: open btc wallet
  event: btc wallet opened
  meaning: A user holds a bitcoin wallet.
  carries:
    - wallet
- operation: open usd wallet
  event: usd wallet opened
  meaning: A user holds a US dollar wallet.
  carries:
    - wallet
- operation: list my wallets
  event: my wallets listed
  meaning: A person looked at their own wallets, and nothing changed.
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: enroll user
  caller: web_contacts
  given: no users
  request:
    contact reference: a1f4e09c
  then: user enrolled
  keeps: a user at active with a new User_ID and the contact reference, and a trail entry
  delivers:
    - btc wallet opened
    - eth wallet opened
    - usd wallet opened
  because: no user holds the reference; the event opens the three wallets
- when: enroll user
  caller: web_contacts
  given: the user of RN-1
  request:
    contact reference: a1f4e09c
  then: refused, already enrolled
  shows:
    message: This person is already enrolled.
  keeps: only a trail entry
  because: a user already holds the reference, so no second User_ID and no second wallet
- when: enroll user
  caller: wallet operator
  given: no users
  request:
    contact reference: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts enrolls a person
- when: open wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
    kind: ETH
  then: wallet opened
  shows:
    message: The wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets
- when: open wallet
  caller: web_contacts
  given: the user of RN-1
  request:
    user: @RN-1
    kind: ETH
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never learns or uses a User_ID
- when: list wallets
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request: {}
  then: wallets listed
  keeps: a trail entry
  because: the operator sees each wallet's address and User_ID, and never a contact reference
- when: list wallets
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never sees a wallet
- when: open wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
    kind: EUR
  then: refused
  shows:
    message: The kind is ETH, BTC or USD.
  keeps: only a trail entry
  because: web_wallet keeps ether, bitcoin and US dollar wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: eth wallet opened
  shows:
    message: The ETH wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open btc wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: btc wallet opened
  shows:
    message: The BTC wallet is open.
  keeps: a fourth wallet, of kind BTC, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open usd wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: usd wallet opened
  shows:
    message: The USD wallet is open.
  keeps: a fourth wallet, of kind USD, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open eth wallet
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open btc wallet
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open usd wallet
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
    kind: BTC
  then: refused
  shows:
    message: This operation opens only ETH wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open btc wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
    kind: USD
  then: refused
  shows:
    message: This operation opens only BTC wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open usd wallet
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: @RN-1
    kind: BTC
  then: refused
  shows:
    message: This operation opens only USD wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: list my wallets
  caller: person
  given: the user of RN-1, with its three wallets
  request: {}
  then: my wallets listed
  keeps: a trail entry
  because: the reference names the user of RN-1, which owns the three wallets
- when: list my wallets
  caller: 5c7d2e81
  given: the user of RN-1, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference 5c7d2e81
- when: list my wallets
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a person lists their own wallets
```

### C-1 · state · What does the domain remember?
`many` · seeds `DPOT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, and `normalize`, `lower case trimmed` for a value the platform stores and compares in that form; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: user
  lifecycle:
    states:
      - active
    initial:
      - active
    final:
      - active
    transitions:
      - to: active
        by: enroll user
  subdomain: identity
  identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes
  fields:
    contact reference:
      type: text
      role: attribute
      required: true
      unique_within: the service
      refuses_with: This person is already enrolled.
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - enroll user
- state: wallet
  lifecycle:
    states:
      - open
    initial:
      - open
    final:
      - open
    transitions:
      - to: open
        by: open wallet
      - to: open
        by: open eth wallet
      - to: open
        by: open btc wallet
      - to: open
        by: open usd wallet
  subdomain: wallet
  identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes
  object_owner: user
  fields:
    user:
      type: reference
      of: user
      role: attribute
      required: true
    kind:
      type: text
      role: attribute
      required: true
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - open wallet
    - open eth wallet
    - open btc wallet
    - open usd wallet
```

### C-5 · request_record · What does the domain record about every request, answered or refused?
`many` · seeds `DBCS`, and requests to the platform lanes · traces `3e`, `6c` §5 (its stores), SM-7a
fields: `record`, `holds`, `leaves_out`, `reviewed_by`, `removed_by`; `atomic_with`, the operations whose entry commits with their change; `platform_records`, the requests the platform refuses before the domain runs
```yaml
- record: the activity trail
  holds: every request, admitted or refused. Each entry holds who asked, the operation, its position and time, the request identity, the record's identity when there is one, and the outcome.
  leaves_out: every personal detail, which web_wallet never holds
  reviewed_by: the wallet operator
  removed_by: nobody; the trail keeps every entry
  atomic_with:
    - enroll user
    - open wallet
    - open eth wallet
    - open btc wallet
    - open usd wallet
    - list wallets
    - list my wallets
  platform_records: the requests that the platform refuses before web_wallet runs. The platform keeps them under its own evidence rules.
```
