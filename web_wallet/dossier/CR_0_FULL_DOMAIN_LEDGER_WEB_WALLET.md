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
statement: web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted. It knows each person by a User_ID, and never by who they are. When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, opaque and never changing, and alone keeps the link between the User_ID and that reference. The wallet subdomain opens the person's first wallet under the User_ID, and may open more. When the person is forgotten, the identity subdomain deletes the link, and the wallet points to nobody.
leaves_out:
  - Personal profiles, KYC and its evidence, which web_contacts keeps.
  - A person's own view of their wallets, which waits for login.
  - Telling web_contacts that a wallet opened, which waits on the platform (Q9.9).
  - A wallet address worked out from a key, balances and transactions.
clarified:
  - asked: May the worker add a one-paragraph summary of the requirements?
    answered_in:
      - Q2.10
  - asked: Who calls web_wallet, and who must never reach the link?
    answered_in:
      - Q3.1
      - Q3.2
      - Q3.3
      - Q3.4
  - asked: How does enrollment start and end, and what does web_contacts hear back?
    answered_in:
      - Q4.1
      - Q4.2
      - Q4.3
      - Q4.4
      - Q4.5
      - Q4.6
  - asked: When are two enrollments the same, and what of the same request twice?
    answered_in:
      - Q5.1
      - Q5.2
      - Q5.3
  - asked: Which subdomain keeps which record, and what stays private?
    answered_in:
      - Q6.1
      - Q6.2
      - Q6.3
      - Q6.4
      - Q6.5
      - Q6.6
      - Q6.7
      - Q6.8
  - asked: Which choices wait on the owner or the platform?
    answered_in:
      - Q9.8
      - Q9.9
      - Q9.10
      - Q9.11
      - Q9.12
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
- through: a request from web_contacts
  enters:
    enrollment: web_contacts' own reference for the person
  sees: the outcome, and nothing else
  updates: deletes the enrollment, which ends the link between the person and their User_ID
  messages:
    - Not authorized.
    - No wallet user has this reference.
- through: a web page
  enters:
    user: the User_ID
  sees: one status
  updates: opens a wallet
  messages:
    - Not authorized.
    - The wallet is open.
    - No user has this User_ID.
- through: a web page
  enters:
    user: a User_ID, or nothing for every wallet
  sees: the wallets, each with its wallet address and User_ID
  updates: nothing
  messages:
    - Not authorized.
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
answers: `authority`, with its `basis`; or `concern`, with the authority it is a concern `of`
```yaml
concern:
  of: platform::PPAU_DOMAINS
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`
```yaml
- actor: web_contacts
  identified_by: the name web_contacts, which the platform gives a request it relays from that member. The service reads that name and never grants it.
- actor: wallet operator
  identified_by: the name wallet operator, which the service takes on trust until login arrives. The service reads that authorization and never grants it.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: enroll user
  actors:
    - web_contacts
  when: actor.name == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts enrolls a person, once KYC accepts them (Q3.1)
- operation: forget user
  actors:
    - web_contacts
  when: actor.name == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: web_contacts forgets a person, and its forget reaches every member that holds them (Q3.1)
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
- operation: forget user
  public_name: wallet.forget
  result_classes:
    user forgotten: accepted
    refused, not enrolled: refused
    refused: refused
  says:
    refused, not enrolled: No wallet user has this reference.
- operation: open wallet
  public_name: wallet.open
  result_classes:
    wallet opened: accepted
    refused, no such user: refused
    refused: refused
  says:
    wallet opened: The wallet is open.
    refused, no such user: No user has this User_ID.
- operation: list wallets
  public_name: wallet.list
  result_classes:
    wallets listed: accepted
    refused: refused
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: identity
  purpose: who is enrolled, and the User_ID each enrolled person holds
- subdomain: wallet
  purpose: the wallets each User_ID holds
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, design 2a §7.2
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
[]
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: enroll user
  subdomain: identity
  does: create
  thing: user
  creates: a user at active, with the User_ID the service assigns; the enrollment for the contact reference; and the link between them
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
    refused, already enrolled: enrollment
  affects:
    user:
      change: created
      to: active
    enrollment:
      change: created
      to: enrolled
    enrolled as:
      change: adds the user to its enrollment
      link: adds
  type: simple
- operation: forget user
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
  outcomes:
    - user forgotten
    - refused, not enrolled
    - refused
  finds:
    enrollment:
      missing: refused, not enrolled
      out_of_state: refused, not enrolled
  affects:
    enrollment:
      change: deleted
      from: enrolled
      to: forgotten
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
  outcomes:
    - wallet opened
    - refused, no such user
    - refused
  finds:
    user:
      missing: refused, no such user
      out_of_state: refused, no such user
      in:
        - active
  affects:
    wallet:
      change: created
      to: open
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
    - stage
  at_most: 100
  type: simple
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
[]
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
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
- operation: forget user
  event: user forgotten
  meaning: web_wallet no longer links a person to a User_ID.
  carries: []
- operation: open wallet
  event: wallet opened
  meaning: A user holds a new wallet.
  carries:
    - wallet
- operation: list wallets
  event: wallets listed
  meaning: The wallet operator looked at the wallets, and nothing changed.
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: enroll user
  caller: web_contacts
  given: no enrollments
  request:
    contact reference: a1f4e09c
  then: user enrolled
  keeps: an enrollment at enrolled, a user at active with a new User_ID, the link between them, and a trail entry
  delivers:
    - wallet opened
  because: no enrollment holds the reference; the event opens the first wallet
- when: enroll user
  caller: web_contacts
  given: the enrollment of RN-1
  request:
    contact reference: a1f4e09c
  then: refused, already enrolled
  shows:
    message: This person is already enrolled.
  keeps: only a trail entry
  because: an enrollment already holds the reference, so no second User_ID and no second wallet
- when: enroll user
  caller: wallet operator
  given: no enrollments
  request:
    contact reference: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts enrolls a person
- when: forget user
  caller: web_contacts
  given: the enrollment of RN-1
  request:
    enrollment: a1f4e09c
  then: user forgotten
  keeps: no enrollment and no link; the user and its wallet stay; and a trail entry
  because: the enrollment holds the reference and stands at enrolled
- when: forget user
  caller: web_contacts
  given: no enrollments
  request:
    enrollment: 5c7d2e81
  then: refused, not enrolled
  shows:
    message: No wallet user has this reference.
  keeps: only a trail entry
  because: no enrollment holds the reference
- when: forget user
  caller: wallet operator
  given: the enrollment of RN-1
  request:
    enrollment: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts forgets a person
- when: open wallet
  caller: wallet operator
  given: the user of RN-1, with its first wallet
  request:
    user: @RN-1
  then: wallet opened
  shows:
    message: The wallet is open.
  keeps: a second wallet at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets
- when: open wallet
  caller: wallet operator
  given: no enrollments
  request:
    user: 0000
  then: refused, no such user
  shows:
    message: No user has this User_ID.
  keeps: only a trail entry
  because: no user has the User_ID
- when: open wallet
  caller: web_contacts
  given: the user of RN-1
  request:
    user: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never learns or uses a User_ID
- when: list wallets
  caller: wallet operator
  given: the user of RN-1, with its first wallet
  request: {}
  then: wallets listed
  keeps: a trail entry
  because: the operator sees each wallet's address and User_ID, and never the link
- when: list wallets
  caller: web_contacts
  given: the user of RN-1, with its first wallet
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never sees a wallet
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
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
    - input: enrollment
      field: reference
  reason: a forgotten person leaves no link behind in web_wallet
- operation: open wallet
  event: user enrolled
  inputs:
    - input: user
      carried: user
  reason: every enrolled user needs a wallet, and nobody has to ask for the first one
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
```yaml
[]
```

## C. Capabilities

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
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - enroll user
- state: enrollment
  lifecycle:
    states:
      - enrolled
      - forgotten
    initial:
      - enrolled
    final:
      - forgotten
    transitions:
      - to: enrolled
        by: enroll user
      - from: enrolled
        to: forgotten
        by: forget user
  subdomain: identity
  identity:
    - contact reference
  same_when: exactly
  fields:
    contact reference:
      type: text
      role: identity
      required: true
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
    initial:
      - open
    final:
      - open
    transitions:
      - to: open
        by: open wallet
  subdomain: wallet
  identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes
  fields:
    user:
      type: reference
      of: user
      role: attribute
      required: true
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - open wallet
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`, `when_it_fails`
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPLT` · traces `6c` §5 (its stores), `3a` §6.2
fields: `link`; `from` and `to`, each a state C-1 declares; `cardinality`, one of one to one, one to many or many to many; `when_from_goes` and `when_to_goes`, each one of ends the link, removes the other or refuses; `subdomain`, the B-7 subdomain that owns it
```yaml
- link: enrolled as
  from: enrollment
  to: user
  cardinality: one to one
  when_from_goes: ends the link
  when_to_goes: refuses
  subdomain: identity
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
    - forget user
    - open wallet
    - list wallets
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
`many` · seeds `DBSC`, `DPCN` · traces `2a` §7.4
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
    user forgotten:
      gives: {}
    refused, not enrolled:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 3600
  rule: web_wallet acts once on each forget request, and its reply gives only the outcome
  reason: a forget at web_contacts reaches every member that holds the person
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
- term: enrollment
  means: The record that a reference is enrolled. Forget deletes it. As an input, its contact reference
- term: wallet
  means: One account a user holds. As an input, its wallet address
- term: wallet address
  means: The identifier the service assigns a wallet when it opens. Not the User_ID
- term: forget
  means: Delete a person's enrollment, which ends the link to their User_ID. The wallets stay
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
