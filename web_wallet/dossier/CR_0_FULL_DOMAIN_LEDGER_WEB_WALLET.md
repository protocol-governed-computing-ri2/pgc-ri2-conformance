# CR_0_FULL_DOMAIN_LEDGER_WEB_WALLET

identity: `web_wallet::DOMAIN_LEDGER_WEB_WALLET` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 0

## P. Problem

### Front office: the end user's view

### P-1 · domain · Is this a new domain or a change to an existing one, and what is it called?
`value` · seeds the domain profile · traces `6c` §10, DP-6
fields: `change`, either `new` or `existing`; `name`, suggested for a new domain
```yaml
change: new
name: web_wallet
```

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted. It knows each person by a User_ID, and never by who they are. When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, opaque and never changing, and alone keeps that reference on the user. The wallet subdomain opens three wallets under the User_ID, one each for ETH, BTC and USD, and the wallet operator may open more for a user web_wallet knows. A person who signs in sees their own wallets. web_contacts gives web_wallet its reference for them, and the platform finds their user by it. When web_contacts forgets the person, it asks web_wallet to forget them too. web_wallet erases the reference and closes every wallet of the user. The user and the wallets stay on record under the User_ID alone.
leaves_out:
  - Personal profiles, KYC and its evidence, which web_contacts keeps.
  - A person opening a wallet themselves, which a later change adds.
  - What a closed wallet does with money, once wallets hold money.
  - A wallet address worked out from a key, balances and transactions.
  - Paying web_shop from a wallet.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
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
    - You may not open or close a wallet of your own. Ask another wallet operator.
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
    - You may not open or close a wallet of your own. Ask another wallet operator.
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
    - You may not open or close a wallet of your own. Ask another wallet operator.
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
    - You may not open or close a wallet of your own. Ask another wallet operator.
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
  updates: erases the user's contact reference
  messages:
    - Not authorized.
    - web_wallet holds nothing that names this person.
- through: a web page
  enters:
    user: the User_ID of a forgotten user
  sees: one status
  updates: closes every open wallet of the user
  messages:
    - Not authorized.
    - You may not open or close a wallet of your own. Ask another wallet operator.
    - Every wallet of this user is closed.
    - No forgotten user has this User_ID.
```

### Back office: the support staff's view

### P-4 · platform_support · What do support staff need from the platform to run the domain?
`many` · seeds requests to the platform lanes · traces `3e`, `industry`
fields: `need`, such as a console log for troubleshooting; `for`; `kept`
```yaml
- need: the platform's debug log: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome and result class. The log holds no inputs, results or references, and web_wallet writes nothing of its own to it
  for: troubleshooting
  kept: as long as the platform's debug log keeps it
```

### P-5 · application_support · What does the domain keep or do for support staff that the end user never sees?
`many` · seeds `DBCS` · traces `6c` §5 (its stores), §6
fields: `need`, `keeps`, `reviewed_by`, `removed_by`
```yaml
- need: the activity trail
  keeps: every request, answered or refused, with no personal details
  reviewed_by: the wallet operator
  removed_by: nobody; the trail keeps every entry
```

## B. Boundary

### B-1 · owner · Who decides this ledger?
`value` · seeds the domain profile · traces `6c` §3
fields: `owner`
```yaml
owner: the web_wallet domain owner
```

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_wallet keeps people's financial identities, so its owner decides every change to its rules.
  owner: owner@omnibachi.org
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC`, `DEID` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (another member of the federation, which never calls by command); `identified_by`, the method by which the platform knows them, one of `a mailed link`, `a member's key`, `a sign-in through a member` or `a declared name`; `signs_in_through`, for a sign-in through a member, that member and its service, `from` and `service`, so the domain sees the caller only under the reference that service gives; `proves`, the facts about the caller that the method proves, among `controls the address`, `holds the key` and `one principal per person`, or `[]` for a declared name; `lasts`, how long one identification lasts, and what ends it; `trusts`, what the method takes on trust: `covers`, `looked_at`, what the owner looked at before they decided to trust it, and `look_again`, when to look again
```yaml
- actor: web_contacts
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
- actor: wallet operator
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when wallets hold money
- actor: person
  kind: person
  signs_in_through:
    from: web_contacts
    service: pseudonym
  identified_by: a sign-in through a member
  proves:
    - controls the address
  lasts: one request. The platform asks web_contacts each time
  trusts:
    covers: web_contacts names the right person
    looked_at: web_contacts proves an address with a mailed link, and one contact holds each address
    look_again: when web_contacts changes how it knows people
```

### B-5 · authorization · Who may start each operation, and what must the platform know about them?
`many` · seeds `DPCN`, `DBWF` · traces `2e`, `6c` §5
fields: `operation`; `actors`, each person and role that may command the operation, and each member whose request or reply starts it (O-6); `needs`, for an operation a person or a role may command, the facts about the caller that the platform must have proved, in the words of B-4's `proves`; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state operation checks (`3f` §4); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: enroll user
  actors:
    - web_contacts
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts enrolls a person, once KYC accepts them (actor.web_contacts)
- operation: open wallet
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: the wallet operator opens another wallet for a user; the first wallet opens when the user is enrolled (purpose.three_kinds)
- operation: list wallets
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: only the wallet operator sees the wallets
- operation: open eth wallet
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's ether wallet (purpose.three_kinds); the wallet operator may open one again
- operation: open btc wallet
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's bitcoin wallet (purpose.three_kinds); the wallet operator may open one again
- operation: open usd wallet
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's US dollar wallet (purpose.three_kinds); the wallet operator may open one again
- operation: list my wallets
  actors:
    - person
  needs:
    - controls the address
  account: true
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: a person sees only the wallets their own user holds (workflow.list_my_wallets)
- operation: forget user
  actors:
    - web_contacts
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts forgets a person, when it forgets the contact (purpose.three_kinds)
- operation: close wallets
  actors:
    - wallet operator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: the wallets of a forgotten user close on their own (policy.forget); the wallet operator may close them by hand
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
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
    settled: accepted
    refused: refused
  says:
    settled: web_wallet holds nothing that names this person.
- operation: close wallets
  public_name: wallet.close_wallets
  result_classes:
    wallets closed: accepted
    refused, no forgotten user: refused
    refused: refused
  says:
    wallets closed: Every wallet of this user is closed.
    refused, no forgotten user: No forgotten user has this User_ID.
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: identity
  purpose: the users, each with its User_ID and web_contacts' reference for the person
- subdomain: wallet
  purpose: the wallets each User_ID holds
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, `2g` §6
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: web
  reason: The web federation lets web_contacts ask web_wallet to enroll and to forget a person, and lets web_wallet ask web_contacts for its reference for a signed-in person.
```

### B-9 · separation · Which acts does the domain keep apart, so nobody decides too much alone?
`many` · seeds `DPCN` · traces `2e`, `industry` (separation of duties)
fields: `roles`, two or more roles that one principal never holds together; or `operations`, each operation that a role may command and that changes a record about a person, with `own_record`, either `refused` or `allowed`, whether the role's holder may act there on a record about themselves; `refuses_with`, for `refused`, what the holder reads; `reason`, why the domain keeps the acts apart, or lets one person do both. Construction refuses the domain while such an operation has no answer
```yaml
- operations:
    - open wallet
    - open eth wallet
    - open btc wallet
    - open usd wallet
    - close wallets
  own_record: refused
  refuses_with: You may not open or close a wallet of your own. Ask another wallet operator.
  reason: nobody decides about their own money
```

### B-10 · disclosure · Who may learn each protected value, and why?
`many` · seeds `DPCN` · traces `2e`, `industry` (data protection)
fields: `classes`, one or more classes that protect a C-1 field, or `operation` with `outcome`, an outcome that reveals that a protected value is already in use; `to`, the B-4 actor who may learn it; `about`, either `themselves` or `anyone`, whose values the actor may learn; `reason`, why the actor needs it. Construction refuses the domain while an operation shows a protected value to an actor without one, and while a disclosure opens a value that no operation shows
```yaml
- operation: enroll user
  outcome: refused, already enrolled
  to: web_contacts
  about: anyone
  reason: web_contacts gave the reference and asked for the enrollment, so it must hear how the request ended
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field the record takes from one of the operation's inputs or, in a change to one record, from another field of that record when no input has its name, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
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
  may_change: the user's stage, and its contact reference, which it erases
  keeps: the User_ID, which the user's wallets name
  inputs:
    user:
      type: text
      required: true
      by: contact reference
      means: web_contacts' own reference for the person
  outcomes:
    - settled
    - refused
  finds:
    user:
      missing: settled
      out_of_state: settled
  affects:
    user:
      change: forgotten
      from: active
      to: forgotten
      erases:
        - contact reference
  type: simple
- operation: close wallets
  subdomain: wallet
  does: change
  thing: wallet
  may_change: the stage of every open wallet the user holds
  keeps: each wallet's address, its kind and the User_ID it opened under
  inputs:
    user:
      type: text
      required: true
      means: the User_ID of a forgotten user
  outcomes:
    - wallets closed
    - refused, no forgotten user
    - refused
  finds:
    user:
      missing: refused, no forgotten user
      out_of_state: refused, no forgotten user
      in:
        - forgotten
  affects:
    wallet:
      change: closed
      every: user
      from: open
      to: closed
  type: simple
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
- applies_to: open wallet
  holds: kind == 'ETH' || kind == 'BTC' || kind == 'USD'
  refuses_with: The kind is ETH, BTC or USD.
  reason: web_wallet keeps ether, bitcoin and US dollar wallets
- applies_to: open eth wallet
  holds: kind == 'ETH'
  refuses_with: This operation opens only ETH wallets.
  reason: each open operation opens wallets of its own kind
- applies_to: open btc wallet
  holds: kind == 'BTC'
  refuses_with: This operation opens only BTC wallets.
  reason: each open operation opens wallets of its own kind
- applies_to: open usd wallet
  holds: kind == 'USD'
  refuses_with: This operation opens only USD wallets.
  reason: each open operation opens wallets of its own kind
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBWF` · traces `3a` §8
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
- operation: forget user
  event: settled
  meaning: web_wallet erased its reference for a person, and no record links their User_ID to them any more.
  carries:
    - user
- operation: close wallets
  event: wallets closed
  meaning: A forgotten user holds no open wallet any more.
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `known_as`, when `caller` names a role and the domain's people sign in through another member, the reference that member gives for the caller; `signed_in_as`, the address this person signed in with, when it is not the actor's `sample_name`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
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
  given: the user of enroll_user/case.enrolls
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
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: wallet opened
  shows:
    message: The wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets
- when: open wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never learns or uses a User_ID
- when: open wallet
  caller: wallet operator
  known_as: a1f4e09c
  given: the user of enroll_user/case.enrolls, who is the wallet operator
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: refused
  shows:
    message: You may not open or close a wallet of your own. Ask another wallet operator.
  keeps: only a trail entry
  because: web_contacts gives the operator the reference that user holds
- when: list wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: wallets listed
  keeps: a trail entry
  because: the operator sees each wallet's address and User_ID, and never a contact reference
- when: list wallets
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never sees a wallet
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: EUR
  then: refused
  shows:
    message: The kind is ETH, BTC or USD.
  keeps: only a trail entry
  because: web_wallet keeps ether, bitcoin and US dollar wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: eth wallet opened
  shows:
    message: The ETH wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open btc wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: btc wallet opened
  shows:
    message: The BTC wallet is open.
  keeps: a fourth wallet, of kind BTC, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open usd wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: usd wallet opened
  shows:
    message: The USD wallet is open.
  keeps: a fourth wallet, of kind USD, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open eth wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open btc wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open usd wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: BTC
  then: refused
  shows:
    message: This operation opens only ETH wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open btc wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: USD
  then: refused
  shows:
    message: This operation opens only BTC wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open usd wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: BTC
  then: refused
  shows:
    message: This operation opens only USD wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: list my wallets
  caller: person
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: my wallets listed
  keeps: a trail entry
  because: the reference names the user of enroll_user/case.enrolls, which owns the three wallets
- when: list my wallets
  caller: 5c7d2e81
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference 5c7d2e81
- when: list my wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a person lists their own wallets
- when: forget user
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: a1f4e09c
  then: settled
  shows:
    message: web_wallet holds nothing that names this person.
  keeps: the user at forgotten without its reference, the three wallets, which close in the run the event starts, and a trail entry
  delivers:
    - wallets closed
  because: the reference names the user of enroll_user/case.enrolls
- when: list my wallets
  caller: person
  given: the user of enroll_user/case.enrolls, forgotten
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference a1f4e09c any more
- when: forget user
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: 5c7d2e81
  then: settled
  shows:
    message: web_wallet holds nothing that names this person.
  keeps: only a trail entry
  finds_nothing: yes
  because: no user holds the reference 5c7d2e81, and the answer does not say so
- when: forget user
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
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
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  holding: none
  then: refused
  shows:
    message: You do not hold the role wallet operator.
  keeps: only a trail entry
  because: a person acts as the wallet operator only while they hold the role
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  holding: revoked
  then: refused
  shows:
    message: You do not hold the role wallet operator.
  keeps: only a trail entry
  because: the owner's revocation takes effect on the next request
- when: close wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, forgotten, whose wallets closed
  request:
    user: @enroll_user/case.enrolls
  then: wallets closed
  shows:
    message: Every wallet of this user is closed.
  keeps: only a trail entry
  because: the user's wallets closed when web_wallet forgot them
- when: close wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, active, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused, no forgotten user
  shows:
    message: No forgotten user has this User_ID.
  keeps: only a trail entry
  because: only a forgotten user's wallets close
- when: close wallets
  caller: wallet operator
  known_as: a1f4e09c
  given: the user of enroll_user/case.enrolls, who is the wallet operator
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: You may not open or close a wallet of your own. Ask another wallet operator.
  keeps: only a trail entry
  because: web_contacts gives the operator the reference that user holds
- when: close wallets
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, forgotten
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts asks web_wallet to forget a person, and never learns of a wallet
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, forgotten
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: only a trail entry
  because: every opening needs an active user
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `by`, for another member's event, the operation there that announces it; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`, and `otherwise`, for each other state the arrival can find the record in: the states `in`, the `answer`, `a later path starts it` or `it no longer matters`, and the `reason`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: enroll user
  request: enroll
  from: web_contacts
  inputs:
    - input: contact reference
      field: reference
  reason: KYC accepted the person at web_contacts, and web_wallet trusts that decision
- operation: forget user
  request: forget
  from: web_contacts
  inputs:
    - input: user
      field: reference
  reason: web_contacts forgot the person, and web_wallet trusts that decision
- operation: open eth wallet
  event: user enrolled
  inputs:
    - input: user
      carried: user
  reason: every enrolled user needs a ether wallet, and nobody has to ask for it
- operation: open btc wallet
  event: user enrolled
  inputs:
    - input: user
      carried: user
  reason: every enrolled user needs a bitcoin wallet, and nobody has to ask for it
- operation: open usd wallet
  event: user enrolled
  inputs:
    - input: user
      carried: user
  reason: every enrolled user needs a US dollar wallet, and nobody has to ask for it
- operation: close wallets
  event: settled
  inputs:
    - input: user
      carried: user
  reason: nobody may use a wallet once its user is forgotten, and nobody has to ask for it
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
[]
```

## C. Capabilities

### C-1 · state · What does the domain remember?
`many` · seeds `DPRT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `held_in`, the lifecycle states in which a record holds its unique value, when a state such as cancelled frees it, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, `normalize`, `lower case trimmed` for a value the platform stores and compares in that form, `names_principal`, `true` for a field that holds the name or the reference the domain knows a person by, `awaits_proof`, `true` for a field that holds a name a person asked for and has not proved yet, which a B-5 `guard` may compare with the caller and which decides nothing else, and `protected`, the classes that protect the field, in the domain's own words, for a value that reaches a person or a member only by a disclosure B-10 states; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: user
  lifecycle:
    states:
      - active
      - forgotten
    initial:
      - active
    final:
      - forgotten
    transitions:
      - to: active
        by: enroll user
      - from: active
        to: forgotten
        by: forget user
  subdomain: identity
  identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes
  fields:
    contact reference:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: This person is already enrolled.
      names_principal: true
      protected:
        - person link
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - enroll user
    - forget user
- state: wallet
  lifecycle:
    states:
      - open
      - closed
    initial:
      - open
    final:
      - closed
    transitions:
      - to: open
        by: open wallet
      - to: open
        by: open eth wallet
      - to: open
        by: open btc wallet
      - to: open
        by: open usd wallet
      - from: open
        to: closed
        by: close wallets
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
    - close wallets
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`; `when_it_fails` and `when_unknown`, each with the `outcome` the operation then ends with and what it `shows`: the first when nothing was written, the second when nobody can say whether it was
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPRL` · traces `6c` §5 (its stores), `3a` §6.2
fields: `link`; `from` and `to`, each a state C-1 declares; `cardinality`, one of one to one, one to many or many to many; `when_from_goes` and `when_to_goes`, each one of ends the link, removes the other or refuses; `subdomain`, the B-7 subdomain that owns it
```yaml
[]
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
    - forget user
    - close wallets
  platform_records: the requests that the platform refuses before web_wallet runs. The platform keeps them under its own evidence rules.
```

### C-6 · outside · Which outside system does an operation reach, and what does it ask there?
`many` · seeds `DBCS`, `DBCC` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `operation`; `reaches`, an outside system the platform offers, such as a mail server; `asks`, what the operation asks of it, one of list, open, mark or send; `answers`, each answer the system gives and the operation outcome it ends with; `gives`, each output of the answer, with its `type` and what it `means`
```yaml
[]
```

## M. Asked by the machine

### C-7 · serves · Which requests does the domain serve for other members?
`many` · seeds `DBSC`, `DPCN` · traces `2g` §7.3
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
- service: enroll
  takes:
    reference:
      type: text
  replies:
    user enrolled:
      gives: {}
    refused, already enrolled:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 3600
  rule: web_wallet acts once on each enrollment request, and its reply gives only the outcome
  reason: web_contacts runs KYC, and web_wallet enrolls only a person KYC accepted
- service: forget
  takes:
    reference:
      type: text
  replies:
    settled:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 3600
  rule: web_wallet acts once on each forget request, and its reply never tells whether it knew the person
  reason: web_contacts forgets the person, and web_wallet follows so no record links the User_ID to them
```

### M-1 · binding · Where does a capability run, or keep its state?
`many` · seeds `DERB` · traces `3d`
fields: `capability`, `place`. Answer only when the machine asks. `[]` means it has not asked.
```yaml
[]
```

## T. Terms

### T-1 · terms · What does each term the domain uses mean?
`many` · seeds the names in every kind · traces `industry`
fields: `term`, `means`. The worker adds a term when the designer first uses it, and the designer confirms its meaning.
```yaml
- term: contact reference
  means: web_contacts' own reference for a person, which it gives web_wallet alone. Not the contact id
- term: user
  means: One enrolled person, as web_wallet knows them. As an input, its User_ID
- term: User_ID
  means: The opaque identifier the service assigns a user at enrollment. It never changes
- term: enroll
  means: Create a user, with a new User_ID, for web_contacts' reference. Not opening a wallet
- term: wallet
  means: One account a user holds. As an input, its wallet address
- term: wallet address
  means: The identifier the service assigns a wallet when it opens. Not the User_ID
- term: forget
  means: web_contacts forgets a person and asks web_wallet to forget them. web_wallet erases its reference for the person and closes their wallets
- term: kind
  means: What a wallet holds: ETH for ether, BTC for bitcoin, or USD for US dollars
- term: close
  means: end a wallet for good; it stays on record with its address and kind, and no list shows it
```

## X. Open and parked

### X-1 · open · Which questions wait on someone?
`many` · seeds nothing, and refuses what it blocks · traces `industry`
fields: `asks`, `waits_on`, `blocks`, `undecided`. `undecided` lists the options still undecided when a `many` answer chooses only some of them
```yaml
[]
```

### X-2 · parked · What did the designer say that belongs to a later question?
`many` · seeds nothing · traces `industry`
fields: `said`, the designer's own words; `for`, the question it waits for. The worker tells the designer when it parks an item, and brings it back when that question comes up.
```yaml
[]
```

### X-3 · unplaced · What did the designer say that no question can hold?
`many` · seeds nothing, and keeps the ledger incomplete · traces `industry`
fields: `said`, the designer's own words; `nearest`, the closest question; `why`, why it fits none. The template steward resolves each item: it moves to an existing question, the template changes to ask it, or the designer closes it with a reason.
```yaml
[]
```
