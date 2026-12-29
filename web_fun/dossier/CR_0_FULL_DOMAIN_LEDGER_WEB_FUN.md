# CR_0_FULL_DOMAIN_LEDGER_WEB_FUN

identity: `web_fun::DOMAIN_LEDGER_WEB_FUN` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 0

## P. Problem

### Front office: the end user's view

### P-1 · domain · Is this a new domain or a change to an existing one, and what is it called?
`value` · seeds the domain profile · traces `6c` §10, DP-6
fields: `change`, either `new` or `existing`; `name`, suggested for a new domain
```yaml
change: new
name: web_fun
```

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: One Collatz step. Halve the current number if it is even. If it is odd, triple it and add 1. Both operations on an odd number together count as one step. Playing the game. The player enters a positive whole number on a simple web page and sees its sequence. The step budget is the most steps a run may take. The service repeats the step in a loop. It must never use recursion or run forever. Keeping results. For each run that reaches 1, the service tries to append the start and its sequence to the result log described in section 2. A person cleans up the log by hand.
leaves_out:
  - Federation, accounts and contact verification
  - Proving the conjecture
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `through`, such as a web page; `enters`; `sees`; `updates`; `messages`
```yaml
- through: a local web page
  enters:
    name: the email address the player signed in with
    start: required
    step budget: optional, default 1000
  sees:
    sequence computed: The full sequence and its graph
    stopped by the step budget: “The step budget of {budget} was reached.” Substitute the budget used. Show the last number and the graph so far.
    stopped by a loop: “Loop detected.”
    stopped, number too large: “Number too large to continue.” Show the last number only if the list has one.
    save note: Result not saved.
    sequence: Values in step order
    largest value: Label the highest point
    step budget: Steps allowed
    start: The starting value
  updates: nothing
  messages:
    - Enter a positive integer.
    - Enter a positive integer.
    - Not authorized.
    - Loop detected.
    - Number too large to continue.
```

### Back office: the support staff's view

### P-4 · platform_support · What do support staff need from the platform to run the domain?
`many` · seeds requests to the platform lanes · traces `3e`, `industry`
fields: `need`, such as a console log for troubleshooting; `for`; `kept`
```yaml
[]
```

### P-5 · application_support · What does the domain keep or do for support staff that the end user never sees?
`many` · seeds `DBCS` · traces `6c` §5 (its stores), §6
fields: `need`, `keeps`, `reviewed_by`, `removed_by`
```yaml
- need: Review results locally
  keeps: Completed sequences
  reviewed_by: anyone with file access
  removed_by: a person by hand
```

## B. Boundary

### B-1 · owner · Who decides this ledger?
`value` · seeds the domain profile · traces `6c` §3
fields: `owner`
```yaml
owner: the web_fun domain owner
```

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_fun keeps the Collatz runs its users ask for, so its owner decides every change to its rules.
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
- actor: collatz user
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when a game keeps something about its player
```

### B-5 · authorization · Who may start each operation, and what must the platform know about them?
`many` · seeds `DPCN`, `DBWF` · traces `2e`, `6c` §5
fields: `operation`; `actors`, each person and role that may command the operation, and each member whose request or reply starts it (O-6); `needs`, for an operation a person or a role may command, the facts about the caller that the platform must have proved, in the words of B-4's `proves`; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state operation checks (`3f` §4); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: compute sequence
  actors:
    - collatz user
  needs:
    - controls the address
  refuses_with: Not authorized.
  checked: before the entries
  keeps: nothing
  reason: only a person who holds the role collatz user plays, once they prove their address (policy.role, policy.sign_in)
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `operation`, `public_name`, `result_classes`, each outcome with its result class; `says`, for an outcome a rule or the authorization does not refuse, the sentence a person sees (P-3); `adds`, for such an outcome, the words its sentence gains when a condition in CEL over the inputs holds, each with `when` and `words`
```yaml
- operation: compute sequence
  public_name: collatz.sequence
  result_classes:
    sequence computed: accepted
    stopped by the step budget: accepted
    stopped by a loop: accepted
    stopped, number too large: accepted
    refused: refused
  says:
    stopped by a loop: Loop detected.
    stopped, number too large: Number too large to continue.
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: collatz_conjecture
  purpose: Follows the Collatz rule within the player's step budget
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, `2g` §6
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
[]
```

### B-9 · separation · Which acts does the domain keep apart, so nobody decides too much alone?
`many` · seeds `DPCN` · traces `2e`, `industry` (separation of duties)
fields: `roles`, two or more roles that one principal never holds together; or `operations`, each operation that a role may command and that changes a record about a person, with `own_record`, either `refused` or `allowed`, whether the role's holder may act there on a record about themselves; `refuses_with`, for `refused`, what the holder reads; `reason`, why the domain keeps the acts apart, or lets one person do both. Construction refuses the domain while such an operation has no answer
```yaml
[]
```

### B-10 · disclosure · Who may learn each protected value, and why?
`many` · seeds `DPCN` · traces `2e`, `industry` (data protection)
fields: `classes`, one or more classes that protect a C-1 field, or `operation` with `outcome`, an outcome that reveals that a protected value is already in use; `to`, the B-4 actor who may learn it; `about`, either `themselves` or `anyone`, whose values the actor may learn; `reason`, why the actor needs it. Construction refuses the domain while an operation shows a protected value to an actor without one, and while a disclosure opens a value that no operation shows
```yaml
[]
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field the record takes from one of the operation's inputs or, in a change to one record, from another field of that record when no input has its name, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: compute sequence
  subdomain: collatz_conjecture
  does: compute
  inputs:
    start:
      type: text
      required: true
    step budget:
      type: text
      required: false
      when_empty: "1000"
  outcomes:
    - sequence computed
    - stopped by the step budget
    - stopped by a loop
    - stopped, number too large
    - refused
  ends:
    reaches 1: append the run, then sequence computed
    step budget runs out: stopped by the step budget
    loop detected: stopped by a loop
    number too large: stopped, number too large
  routes: []
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
- applies_to: compute sequence
  holds: start.matches('^ *[1-9][0-9]* *$')
  refuses_with: Enter a positive integer.
  reason: For the two entries only, ignore ordinary spaces at either end. Empty text after this is blank. A positive integer here uses just digits `0` through `9` and starts with `1` through `9`. The player may set any positive step budget, with no upper limit.
- applies_to: compute sequence
  holds: step_budget.matches('^ *$') || step_budget.matches('^ *[1-9][0-9]* *$')
  refuses_with: Enter a positive integer.
  reason: For the two entries only, ignore ordinary spaces at either end. Empty text after this is blank. A positive integer here uses just digits `0` through `9` and starts with `1` through `9`. The player may set any positive step budget, with no upper limit.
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
- operation: compute sequence
  event: sequence computed
  meaning: The sequence reached 1, whether or not the result was saved
  carries: []
  published: false
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `known_as`, when `caller` names a role and the domain's people sign in through another member, the reference that member gives for the caller; `signed_in_as`, the address this person signed in with, when it is not the actor's `sample_name`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
  then: sequence computed
  shows:
    note: Complete in 16 steps. Save budget 1000. Mark 52 at step 5. Show and save `7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1`
  keeps: the run, appended to the result log
  because: Contract case 1. Complete in 16 steps. Save budget 1000. Mark 52 at step 5. Show and save `7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1`
  gives:
    - 7
    - 22
    - 11
    - 34
    - 17
    - 52
    - 26
    - 13
    - 40
    - 20
    - 10
    - 5
    - 16
    - 8
    - 4
    - 2
    - 1
- when: compute sequence
  caller: collatz user
  request:
    start: "0"
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 2. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: "27"
    step budget: "50"
  then: stopped by the step budget
  shows:
    note: Budget. Last 566. Plot 51 points and mark 1780 at step 38
  keeps: only a trail entry
  because: Contract case 3. Budget. Last 566. Plot 51 points and mark 1780 at step 38
- when: compute sequence
  caller: collatz user
  request:
    start: "1"
  then: sequence computed
  shows:
    note: Complete in zero steps. Show and save `1`. Mark 1
  keeps: the run, appended to the result log
  because: Contract case 4. Complete in zero steps. Show and save `1`. Mark 1
  gives:
    - 1
- when: compute sequence
  caller: collatz user
  request:
    start: "-3"
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 5. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: 7.5
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 6. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: abc
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 7. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: ""
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 8. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
  then: stopped by a loop
  shows:
    note: Loop. For this test only, force the first step to return the start again
  keeps: only a trail entry
  because: Contract case 9. Loop. For this test only, force the first step to return the start again
  given: the first step returns to the start
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
    step budget: "0"
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 10. Rule 3
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
    step budget: "-5"
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 11. Rule 3
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
    step budget: 7.5
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 12. Rule 3
- when: compute sequence
  caller: collatz user
  request:
    start: "7"
    step budget: abc
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 13. Rule 3
- when: compute sequence
  caller: collatz user
  request:
    start: " 7 "
  then: sequence computed
  shows:
    note: Complete as in case 1. Save start 7
  keeps: the run, appended to the result log
  because: Contract case 14. Complete as in case 1. Save start 7
  gives:
    - 7
    - 22
    - 11
    - 34
    - 17
    - 52
    - 26
    - 13
    - 40
    - 20
    - 10
    - 5
    - 16
    - 8
    - 4
    - 2
    - 1
- when: compute sequence
  caller: collatz user
  request:
    start: 007
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 15. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: +7
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 16. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: 7,000
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 17. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: 1e3
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 18. Rule 2
- when: compute sequence
  caller: collatz user
  request:
    start: "9007199254740991"
  then: stopped, number too large
  shows:
    note: Too large on the first step. Last 9007199254740991
  keeps: only a trail entry
  because: Contract case 19. Too large on the first step. Last 9007199254740991
- when: compute sequence
  caller: collatz user
  request:
    start: "100000000000000000000"
  then: stopped, number too large
  shows:
    note: Too large before the first step. No last number
  keeps: only a trail entry
  because: Contract case 20. Too large before the first step. No last number
- when: compute sequence
  caller: someone else
  request:
    start: "7"
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing
  because: Contract case 21. Rule 1
- when: compute sequence
  caller: ""
  request:
    start: "7"
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing
  because: Contract case 22. Rule 1
- when: compute sequence
  caller: Collatz User
  request:
    start: "7"
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing
  because: Contract case 23. Rule 1
- when: compute sequence
  caller: " collatz user "
  request:
    start: "7"
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing
  because: Contract case 24. Rule 1
- when: compute sequence
  caller: collatz user
  request:
    start: "2"
    step budget: " 1 "
  then: sequence computed
  shows:
    note: Complete on the last allowed step. Show and save `2, 1`. Mark 2
  keeps: the run, appended to the result log
  because: Contract case 25. Complete on the last allowed step. Show and save `2, 1`. Mark 2
  gives:
    - 2
    - 1
- when: compute sequence
  caller: collatz user
  request:
    start: "27"
    step budget: "   "
  then: sequence computed
  shows:
    note: Complete in 111 steps. Mark 9232 at step 77. Save budget 1000
  keeps: the run, appended to the result log
  because: Contract case 26. Complete in 111 steps. Mark 9232 at step 77. Save budget 1000
- when: compute sequence
  caller: someone else
  request:
    start: "0"
    step budget: "0"
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing
  because: Contract case 29. Rule 1
- when: compute sequence
  caller: collatz user
  request:
    start: "0"
    step budget: "0"
  then: refused
  shows:
    message: Enter a positive integer.
  keeps: only a trail entry
  because: Contract case 30. Rule 2
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `by`, for another member's event, the operation there that announces it; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`, and `otherwise`, for each other state the arrival can find the record in: the states `in`, the `answer`, `a later path starts it` or `it no longer matters`, and the `reason`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
[]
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
[]
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
- value:
    - start
    - step budget
    - sequence
    - largest value
  types:
    start: whole_number
    step budget: text
    sequence: list of whole_number
    largest value: whole_number
  by: work out the sequence
  from:
    - start
    - step budget
  reads_only: its inputs
  budget:
    default_steps: 1000
    request_may_set: true
    maximum_steps: unlimited
  outcomes:
    - reaches 1
    - step budget runs out
    - loop detected
    - number too large
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`; `when_it_fails` and `when_unknown`, each with the `outcome` the operation then ends with and what it `shows`: the first when nothing was written, the second when nobody can say whether it was
```yaml
- effect: append to the result log
  by: append the run
  after: sequence computed
  writes:
    start:
      type: whole_number
      means: The starting whole number used
    step budget:
      type: text
      means: The whole number of steps allowed, including the default when used
    sequence:
      type: list of whole_number
      means: The ordered list of whole numbers from the start through 1
    largest value:
      type: whole_number
      means: The greatest number in that list, including the start
  reads: nothing
  mode: append only, repeats included
  removed_by: a person by hand
  when_it_fails:
    outcome: sequence computed
    shows: Result not saved.
  when_unknown:
    outcome: sequence computed
    shows: We can't tell whether the result was saved.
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
- record: activity trail
  holds: The platform keeps a separate, append-only activity trail. Each request that enters the workflow leaves one entry, even if an input rule refuses it. Record the time, fingerprints of the caller and request, the operation, rule decisions, outcome and event if any. Keep the name, entries and sequence out of the trail. The game offers no way to browse either log.
  leaves_out: names, submitted entries and sequences
  reviewed_by: platform operator
  removed_by: nobody
  atomic_with:
    - compute sequence
  platform_records: Requests refused before the workflow starts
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
[]
```

### M-1 · binding · Where does a capability run, or keep its state?
`many` · seeds `DERB` · traces `3d`
fields: `capability`, `place`. Answer only when the machine asks. `[]` means it has not asked.
```yaml
- capability: work out the sequence
  place: local
- capability: append the run
  place: result_log
```

## T. Terms

### T-1 · terms · What does each term the domain uses mean?
`many` · seeds the names in every kind · traces `industry`
fields: `term`, `means`. The worker adds a term when the designer first uses it, and the designer confirms its meaning.
```yaml
- term: start
  means: The starting whole number used
- term: step budget
  means: The whole number of steps allowed, including the default when used
- term: sequence
  means: The ordered list of whole numbers from the start through 1
- term: largest value
  means: The greatest number in that list, including the start
- term: name
  means: The name the platform knows a caller by, the email address they signed in with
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
