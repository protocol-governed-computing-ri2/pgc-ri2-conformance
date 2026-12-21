# CR_3_DIFF_WEB_WALLET

identity: `web_wallet::DOMAIN_LEDGER_WEB_WALLET` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 3
predecessor: `39d02c981cfd4c89d79a169f81e24fec1bf45ed0fb66bb941b7681c2f8e378f1` · baseline `015d14240e826f4d090004cb45ad3190b51930615353645e17e58d09ec22e4c4`

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted. It knows each person by a User_ID, and never by who they are. When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, opaque and never changing, and alone keeps that reference on the user. The wallet subdomain opens three wallets under the User_ID, one each for ETH, BTC and USD, and the wallet operator may open more for a user web_wallet knows. A person who signs in sees their own wallets: web_contacts gives web_wallet its reference for them, and the platform finds their user by it. When web_contacts forgets the person, it asks web_wallet to forget them too. web_wallet deletes the user with the reference, and the wallets stay under the User_ID alone.
leaves_out:
  - Personal profiles, KYC and its evidence, which web_contacts keeps.
  - A person opening a wallet themselves, which a later change adds.
  - Closing the wallets of a forgotten user, which a later change adds.
  - A wallet address worked out from a key, balances and transactions.
  - Paying web_shop from a wallet.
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
    - No user has this User_ID.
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
    - No user has this User_ID.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens a BTC wallet
  messages:
    - This operation opens only BTC wallets.
    - Not authorized.
    - The BTC wallet is open.
    - No user has this User_ID.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens a USD wallet
  messages:
    - This operation opens only USD wallets.
    - Not authorized.
    - The USD wallet is open.
    - No user has this User_ID.
- through: a web page
  enters:
    kind: a kind, or nothing for every wallet
  sees: their own wallets, each with its wallet address, kind and stage
  updates: nothing
  messages:
    - Not authorized.
- through: a request from web_contacts
  enters:
    user: web_contacts' own reference for the person
  sees: the outcome, and nothing else
  updates: deletes the user
  messages:
    - Not authorized.
    - The user is deleted. Their wallets stay under the User_ID.
    - No user holds this reference.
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
    refused, user unknown: refused
    refused: refused
  says:
    wallet opened: The wallet is open.
    refused, user unknown: No user has this User_ID.
- operation: list wallets
  public_name: wallet.list
  result_classes:
    wallets listed: accepted
    refused: refused
- operation: open eth wallet
  public_name: wallet.open_eth
  result_classes:
    eth wallet opened: accepted
    refused, user unknown: refused
    refused: refused
  says:
    eth wallet opened: The ETH wallet is open.
    refused, user unknown: No user has this User_ID.
- operation: open btc wallet
  public_name: wallet.open_btc
  result_classes:
    btc wallet opened: accepted
    refused, user unknown: refused
    refused: refused
  says:
    btc wallet opened: The BTC wallet is open.
    refused, user unknown: No user has this User_ID.
- operation: open usd wallet
  public_name: wallet.open_usd
  result_classes:
    usd wallet opened: accepted
    refused, user unknown: refused
    refused: refused
  says:
    usd wallet opened: The USD wallet is open.
    refused, user unknown: No user has this User_ID.
- operation: list my wallets
  public_name: wallet.my_wallets
  result_classes:
    my wallets listed: accepted
    refused: refused
- operation: forget user
  public_name: wallet.forget
  result_classes:
    user forgotten: accepted
    refused, not enrolled: refused
    refused: refused
  says:
    user forgotten: The user is deleted. Their wallets stay under the User_ID.
    refused, not enrolled: No user holds this reference.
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
    - refused, user unknown
    - refused
  finds:
    user:
      missing: refused, user unknown
      out_of_state: refused, user unknown
      in:
        - active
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
    - refused, user unknown
    - refused
  finds:
    user:
      missing: refused, user unknown
      out_of_state: refused, user unknown
      in:
        - active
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
    - refused, user unknown
    - refused
  finds:
    user:
      missing: refused, user unknown
      out_of_state: refused, user unknown
      in:
        - active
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
    - refused, user unknown
    - refused
  finds:
    user:
      missing: refused, user unknown
      out_of_state: refused, user unknown
      in:
        - active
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
- operation: forget user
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
  outcomes:
    - user forgotten
    - refused, not enrolled
    - refused
  finds:
    user:
      missing: refused, not enrolled
      out_of_state: refused, not enrolled
  affects:
    user:
      change: deleted
      from: active
      to: deleted
  type: simple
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
- when: forget user
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request:
    user: a1f4e09c
  then: user forgotten
  keeps: the three wallets and a trail entry; the user is gone
  because: the reference names the user of RN-1
- when: list my wallets
  caller: person
  given: the user of RN-1, forgotten
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference a1f4e09c any more
- when: forget user
  caller: web_contacts
  given: the user of RN-1, with its three wallets
  request:
    user: 5c7d2e81
  then: refused, not enrolled
  shows:
    message: No user holds this reference.
  keeps: only a trail entry
  because: no user holds the reference 5c7d2e81
- when: forget user
  caller: wallet operator
  given: the user of RN-1, with its three wallets
  request:
    user: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts forgets a person
- when: open wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: ETH
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open eth wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: ETH
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open btc wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: BTC
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open usd wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: USD
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
```
