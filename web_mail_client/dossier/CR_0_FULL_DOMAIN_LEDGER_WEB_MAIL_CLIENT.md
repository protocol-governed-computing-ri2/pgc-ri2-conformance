# CR_0_FULL_DOMAIN_LEDGER_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 0

## P. Problem

### Front office: the end user's view

### P-1 · domain · Is this a new domain or a change to an existing one, and what is it called?
`value` · seeds the domain profile · traces `6c` §10, DP-6
fields: `change`, either `new` or `existing`; `name`, suggested for a new domain
```yaml
change: new
name: web_mail_client
```

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: One person reads and sends mail from their own Gmail account, through a small web page on their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail server. The service governs every request it serves, and records its decision and the mail server's answer. It records no message content and no credentials. When web_contacts asks, the mailbox also sends a notice to a person web_contacts registered, or a wallet notice once their wallets open, at the address web_contacts gives at send time, and keeps that address nowhere.
leaves_out:
  - Several people or several mailboxes.
  - Folders other than the inbox, and moving or deleting messages.
  - Marks other than read and flagged, and marking several messages at once.
  - Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
  - Search, sorting and threads.
  - Sending a notice again.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `through`, such as a web page; `enters`; `sees`; `updates`; `messages`
```yaml
- through: a web page on this machine
  enters:
    name: the email address the mailbox owner signed in with
    page: which page of the inbox to show, 1 when left empty
  sees: the inbox, 50 messages to a page, newest first, each with its sender, subject, date and its unread, flagged and attachment marks, and whether older messages exist
  updates: nothing
  messages:
    - No such page.
    - Not authorized.
    - No such page.
    - The mailbox refused the password.
    - The mail server did not answer.
- through: a web page on this machine
  enters:
    name: the email address the mailbox owner signed in with
    message: the id of the message to open, from the inbox list
  sees: one message's sender, recipients, subject, date and plain text, and its read, flagged and attachment marks
  updates: nothing
  messages:
    - No such message.
    - Not authorized.
    - No such message.
    - The mailbox refused the password.
    - The mail server did not answer.
- through: a web page on this machine
  enters:
    name: the email address the mailbox owner signed in with
    message: the id of the message to mark, from the message page
    mark: read, unread, flagged or unflagged
  sees: whether the mark was set
  updates: one read or flagged mark of one message, at Gmail
  messages:
    - No such message.
    - Choose read, unread, flagged or unflagged.
    - Not authorized.
    - "No change: the message already has that mark."
    - The mark was not set.
    - The mail server's answer does not say whether it took the request.
- through: a web page on this machine
  enters:
    name: the email address the mailbox owner signed in with
    to: one or more email addresses, separated by commas
    subject: the subject, which may be left out
    text: the message's plain text, which may be left out
  sees: whether the message was sent
  updates: one sent message, at Gmail
  messages:
    - Enter at least one email address.
    - Not authorized.
    - The message was not sent.
    - The mail server's answer does not say whether it took the request.
- through: a request from web_contacts
  enters:
    reference: web_contacts' own reference for the person
  sees: the outcome, and nothing else
  updates: one sent notice, at Gmail
  messages:
    - Not authorized.
    - The notice was not sent.
    - The mail server's answer does not say whether it took the notice.
    - web_contacts gave no address, so no notice went out.
```

### Back office: the support staff's view

### P-4 · platform_support · What do support staff need from the platform to run the domain?
`many` · seeds requests to the platform lanes · traces `3e`, `industry`
fields: `need`, such as a console log for troubleshooting; `for`; `kept`
```yaml
- need: the platform's debug log: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome and result class. The log holds no inputs, results or caller names
  for: troubleshooting
  kept: as long as the platform's debug log keeps it
- need: the mailbox's secrets file, which the first-start page writes once: the person's name, Gmail address and app password. Only the platform reads it, and no snapshot, ledger, request or record holds it
  for: reaching the mailbox
  kept: until the person deletes it
```

### P-5 · application_support · What does the domain keep or do for support staff that the end user never sees?
`many` · seeds `DBCS` · traces `6c` §5 (its stores), §6
fields: `need`, `keeps`, `reviewed_by`, `removed_by`
```yaml
[]
```

## B. Boundary

### B-1 · owner · Who decides this ledger?
`value` · seeds the domain profile · traces `6c` §3
fields: `owner`
```yaml
owner: the web_mail_client owner
```

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_mail_client sends mail from the owner's mailbox, so its owner decides every change to its rules.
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
- actor: mailbox owner
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when somebody can reach the pages from another machine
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
```

### B-5 · authorization · Who may start each operation, and what must the platform know about them?
`many` · seeds `DPCN`, `DBWF` · traces `2e`, `6c` §5
fields: `operation`; `actors`, each person and role that may command the operation, and each member whose request or reply starts it (O-6); `needs`, for an operation a person or a role may command, the facts about the caller that the platform must have proved, in the words of B-4's `proves`; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state operation checks (`3f` §4); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: list inbox
  actors:
    - mailbox owner
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner reads the mailbox
- operation: open message
  actors:
    - mailbox owner
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner reads the mailbox
- operation: mark message
  actors:
    - mailbox owner
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner changes the mailbox
- operation: send message
  actors:
    - mailbox owner
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner sends from the mailbox
- operation: send notice
  actors:
    - web_contacts
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches web_contacts or the mailbox
  reason: only web_contacts asks for a notice, and only about a person it registered (actor.web_contacts)
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `operation`, `public_name`, `result_classes`, each outcome with its result class; `says`, for an outcome a rule or the authorization does not refuse, the sentence a person sees (P-3); `adds`, for such an outcome, the words its sentence gains when a condition in CEL over the inputs holds, each with `when` and `words`
```yaml
- operation: list inbox
  public_name: web_mail_client.list_inbox
  result_classes:
    inbox listed: accepted
    no such page: refused
    the mailbox refused the password: refused
    the mail server did not answer: unavailable
    refused: refused
  says:
    no such page: No such page.
    the mailbox refused the password: The mailbox refused the password.
    the mail server did not answer: The mail server did not answer.
- operation: open message
  public_name: web_mail_client.open_message
  result_classes:
    message opened: accepted
    no such message: refused
    the mailbox refused the password: refused
    the mail server did not answer: unavailable
    refused: refused
  says:
    no such message: No such message.
    the mailbox refused the password: The mailbox refused the password.
    the mail server did not answer: The mail server did not answer.
- operation: mark message
  public_name: web_mail_client.mark_message
  result_classes:
    message marked: accepted
    no change: accepted
    not marked: refused
    outcome unknown: unavailable
    refused: refused
  says:
    no change: No change: the message already has that mark.
    not marked: The mark was not set.
    outcome unknown: The mail server's answer does not say whether it took the request.
- operation: send message
  public_name: web_mail_client.send_message
  result_classes:
    message sent: accepted
    not sent: refused
    outcome unknown: unavailable
    refused: refused
  says:
    not sent: The message was not sent.
    outcome unknown: The mail server's answer does not say whether it took the request.
- operation: send notice
  public_name: web_mail_client.send_notice
  result_classes:
    notice sent: accepted
    notice not sent: refused
    notice uncertain: unavailable
    no address: unavailable
    refused: refused
  says:
    notice not sent: The notice was not sent.
    notice uncertain: The mail server's answer does not say whether it took the notice.
    no address: web_contacts gave no address, so no notice went out.
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
[]
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, `2g` §6
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: web
  reason: The web federation lets web_contacts ask web_mail_client for each notice and each wallet notice, and lets web_mail_client ask for the address at send time.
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
- operation: list inbox
  does: read
  thing: the inbox
  inputs:
    page:
      type: text
      required: false
      when_empty: "1"
      means: which page of the inbox to show
  outcomes:
    - inbox listed
    - no such page
    - the mailbox refused the password
    - the mail server did not answer
    - refused
  routes: []
  type: simple
- operation: open message
  does: read
  thing: a message
  keeps: every mark of the message unchanged
  inputs:
    message:
      type: text
      required: true
      means: the message's id in the inbox
  outcomes:
    - message opened
    - no such message
    - the mailbox refused the password
    - the mail server did not answer
    - refused
  routes: []
  type: simple
- operation: mark message
  does: change
  thing: a message's read or flagged mark
  may_change: one mark of one message
  inputs:
    message:
      type: text
      required: true
      means: the message's id in the inbox
    mark:
      type: text
      required: true
      means: read, unread, flagged or unflagged
  outcomes:
    - message marked
    - no change
    - not marked
    - outcome unknown
    - refused
  routes: []
  type: simple
- operation: send message
  does: create
  thing: a message, sent from the mailbox
  creates: one sent message, which the mail server keeps in its sent folder
  inputs:
    to:
      type: text
      required: true
      means: one or more email addresses, separated by commas
    subject:
      type: text
      required: false
      when_empty: ""
      means: the subject
    text:
      type: text
      required: false
      when_empty: ""
      means: the message's plain text
  outcomes:
    - message sent
    - not sent
    - outcome unknown
    - refused
  routes: []
  type: simple
- operation: send notice
  does: create
  thing: a message, sent from the mailbox
  creates: one sent notice, which the mail server keeps in its sent folder
  inputs:
    reference:
      type: text
      required: true
      means: web_contacts' own reference for the person
    subject:
      type: text
      required: false
      when_empty: Welcome to web_contacts
      means: the notice's subject
    text:
      type: text
      required: false
      when_empty: Thank you for registering with web_contacts. This email confirms your address, and your registration is complete.
      means: the notice's plain text
  outcomes:
    - notice sent
    - notice not sent
    - notice uncertain
    - no address
    - refused
  asks:
    from: web_contacts
    service: address
    takes:
      reference: reference
    gives:
      current email:
        type: text
        as: to
    ends:
      address given: goes on
      refused, notice not pending: no address
      refused: no address
      no reply: no address
  routes: []
  type: simple
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
- applies_to: list inbox
  holds: page.matches('^ *$') || page.matches('^ *[1-9][0-9]* *$')
  refuses_with: No such page.
- applies_to: open message
  holds: message.matches('^[1-9][0-9]*$')
  refuses_with: No such message.
- applies_to: mark message
  holds: message.matches('^[1-9][0-9]*$')
  refuses_with: No such message.
- applies_to: mark message
  holds: mark == 'read' || mark == 'unread' || mark == 'flagged' || mark == 'unflagged'
  refuses_with: Choose read, unread, flagged or unflagged.
- applies_to: send message
  holds: to.matches('^ *[^@ ,]+@[^@ ,]+')
  refuses_with: Enter at least one email address.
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
- operation: list inbox
  event: inbox listed
  meaning: The person read one page of their inbox at the mail server, and nothing changed.
  carries: []
- operation: open message
  event: message opened
  meaning: The person opened one message at the mail server.
  carries: []
- operation: mark message
  event: message marked
  meaning: The person changed the read or flagged mark of one message at the mail server.
  carries: []
- operation: send message
  event: message sent
  meaning: The person sent a message from their mailbox, through the mail server.
  carries: []
- operation: send notice
  event: notice sent
  meaning: The mailbox sent a notice web_contacts asked for.
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `known_as`, when `caller` names a role and the domain's people sign in through another member, the reference that member gives for the caller; `signed_in_as`, the address this person signed in with, when it is not the actor's `sample_name`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: list inbox
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    page: ""
  then: inbox listed
  keeps: every mark unchanged, and a trail entry with S2 and the event inbox listed
  because: listing reads the inbox, newest first, and changes no mark
- when: list inbox
  caller: mailbox owner
  given:
    inbox: []
  request:
    page: ""
  then: inbox listed
  keeps: every mark unchanged, and a trail entry with S2 and the event inbox listed
  because: an empty inbox is a valid answer
- when: list inbox
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    page: "2"
  then: no such page
  shows:
    message: No such page.
  keeps: only a trail entry with S1
  because: two messages fill one page of 50
- when: list inbox
  caller: mailbox owner
  given:
    inbox: []
  request:
    page: two
  then: refused
  shows:
    message: No such page.
  keeps: only a trail entry with S1
  because: a page is a whole number from 1, checked before the service reaches the mail server
- when: list inbox
  caller: mailbox owner
  given:
    inbox: []
  request:
    page: "0"
  then: refused
  shows:
    message: No such page.
  keeps: only a trail entry with S1
  because: pages count from 1
- when: list inbox
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    page: " 1 "
  then: inbox listed
  keeps: every mark unchanged, and a trail entry with S2 and the event inbox listed
  because: spaces at either end are removed, so the page is 1
- when: list inbox
  caller: mailbox owner
  given:
    inbox: []
    server: rejects
  request:
    page: ""
  then: the mailbox refused the password
  shows:
    message: The mailbox refused the password.
  keeps: only a trail entry with S3
  because: the mail server decides who reaches the mailbox
- when: list inbox
  caller: mailbox owner
  given:
    inbox: []
    server: closed
  request:
    page: ""
  then: the mail server did not answer
  shows:
    message: The mail server did not answer.
  keeps: only a trail entry with S4
  because: the service never shows a stored copy as the mailbox
- when: list inbox
  caller: stranger
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    page: ""
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry with S0
  because: only the exact name mailbox owner may list the inbox, and the name is checked first
- when: open message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "2"
  then: message opened
  keeps: every mark unchanged, and a trail entry with S2 and the event message opened
  because: opening a message reads it and changes no mark
- when: open message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "7"
  then: no such message
  shows:
    message: No such message.
  keeps: only a trail entry with S1
  because: the inbox holds no message 7
- when: open message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: two
  then: refused
  shows:
    message: No such message.
  keeps: only a trail entry with S1
  because: a message id is a whole number from 1, checked before the service reaches the mail server
- when: open message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: 01
  then: refused
  shows:
    message: No such message.
  keeps: only a trail entry with S1
  because: a message id does not begin with 0
- when: open message
  caller: mailbox owner
  given:
    inbox: []
    server: rejects
  request:
    message: "1"
  then: the mailbox refused the password
  shows:
    message: The mailbox refused the password.
  keeps: only a trail entry with S3
  because: the mail server decides who reaches the mailbox
- when: open message
  caller: mailbox owner
  given:
    inbox: []
    server: closed
  request:
    message: "1"
  then: the mail server did not answer
  shows:
    message: The mail server did not answer.
  keeps: only a trail entry with S4
  because: the service never shows a stored copy as the mailbox
- when: open message
  caller: stranger
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "1"
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry with S0
  because: only the exact name mailbox owner may open a message, and the name is checked first
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "2"
    mark: read
  then: message marked
  keeps: Bob's message read, and a trail entry with S3 and the event message marked
  because: the mail server set the mark
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "1"
    mark: read
  then: no change
  shows:
    message: No change: the message already has that mark.
  keeps: every mark unchanged, and a trail entry with S4
  because: Ann's message is already read
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "2"
    mark: flagged
  then: message marked
  keeps: Bob's message flagged and unread, and a trail entry with S3 and the event message marked
  because: a mark changes only that one mark
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "1"
    mark: unread
  then: message marked
  keeps: Ann's message unread, and a trail entry with S3 and the event message marked
  because: the mail server set the mark
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "7"
    mark: read
  then: not marked
  shows:
    message: The mark was not set.
  keeps: every mark unchanged, and a trail entry with S5
  because: the inbox holds no message 7
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: two
    mark: read
  then: refused
  shows:
    message: No such message.
  keeps: only a trail entry with S1
  because: a message id is a whole number from 1, checked before the service reaches the mail server
- when: mark message
  caller: mailbox owner
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "1"
    mark: starred
  then: refused
  shows:
    message: Choose read, unread, flagged or unflagged.
  keeps: only a trail entry with S2
  because: a mark is one of the four the mailbox keeps
- when: mark message
  caller: mailbox owner
  given:
    inbox: []
    server: rejects
  request:
    message: "1"
    mark: read
  then: not marked
  shows:
    message: The mark was not set.
  keeps: only a trail entry with S5
  because: the mail server decides who reaches the mailbox
- when: mark message
  caller: mailbox owner
  given:
    inbox: []
    server: closed
  request:
    message: "1"
    mark: read
  then: not marked
  shows:
    message: The mark was not set.
  keeps: only a trail entry with S5
  because: no mark is set when the mail server cannot be reached
- when: mark message
  caller: stranger
  given:
    inbox:
      - from: Ann <ann@example.org>
        to: owner@example.org
        subject: Lunch on Friday
        date: Mon, 2 Mar 2026 10:00:00 +0000
        text: Shall we meet at noon?
        seen: true
      - from: Bob <bob@example.org>
        to: owner@example.org
        subject: The report
        date: Tue, 3 Mar 2026 09:30:00 +0000
        text: Attached.
        attachment: true
  request:
    message: "1"
    mark: read
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry with S0
  because: only the exact name mailbox owner may mark a message, and the name is checked first
- when: send message
  caller: mailbox owner
  given:
    inbox: []
  request:
    to: friend@example.org
    subject: Hello
    text: See you soon.
  then: message sent
  keeps: one message in the sent folder, and a trail entry with S2 and the event message sent
  because: the mail server took the message
- when: send message
  caller: mailbox owner
  given:
    inbox: []
  request:
    to: friend@example.org, other@example.org
    subject: Hello
    text: See you soon.
  then: message sent
  keeps: one message in the sent folder, to both addresses
  because: commas separate the addresses
- when: send message
  caller: mailbox owner
  given:
    inbox: []
  request:
    to: friend@example.org
    subject: ""
    text: ""
  then: message sent
  keeps: one message in the sent folder
  because: the subject and the text may be left out
- when: send message
  caller: mailbox owner
  given:
    inbox: []
  request:
    to: nobody
    subject: Hello
    text: ""
  then: refused
  shows:
    message: Enter at least one email address.
  keeps: nothing in the sent folder, and only a trail entry with S1
  because: a message needs somewhere to go
- when: send message
  caller: mailbox owner
  given:
    inbox: []
  request:
    to: ""
    subject: Hello
    text: ""
  then: refused
  shows:
    message: Enter at least one email address.
  keeps: nothing in the sent folder, and only a trail entry with S1
  because: a message needs somewhere to go
- when: send message
  caller: mailbox owner
  given:
    inbox: []
    server: rejects
  request:
    to: friend@example.org
    subject: Hello
    text: ""
  then: not sent
  shows:
    message: The message was not sent.
  keeps: nothing in the sent folder, and only a trail entry with S3
  because: the mail server decides who sends from the mailbox
- when: send message
  caller: mailbox owner
  given:
    inbox: []
    server: closed
  request:
    to: friend@example.org
    subject: Hello
    text: ""
  then: not sent
  shows:
    message: The message was not sent.
  keeps: nothing in the sent folder, and only a trail entry with S3
  because: the mail server could not be reached before the message left
- when: send message
  caller: stranger
  given:
    inbox: []
  request:
    to: friend@example.org
    subject: Hello
    text: ""
  then: refused
  shows:
    message: Not authorized.
  keeps: nothing in the sent folder, and only a trail entry with S0
  because: only the exact name mailbox owner may send, and the name is checked first
- when: send notice
  caller: web_contacts
  given:
    inbox: []
  request:
    reference: 9e1c47b2
  then: no address
  shows:
    message: web_contacts gave no address, so no notice went out.
  keeps: a trail entry, and nothing in the sent folder
  because: no member answers the address request here, so the ask ends in no reply
- when: send notice
  caller: mailbox owner
  given:
    inbox: []
  request:
    reference: 9e1c47b2
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts asks for a notice
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `by`, for another member's event, the operation there that announces it; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`, and `otherwise`, for each other state the arrival can find the record in: the states `in`, the `answer`, `a later path starts it` or `it no longer matters`, and the `reason`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: send notice
  request: notice
  from: web_contacts
  inputs:
    - input: reference
      field: reference
  reason: the mailbox owner lets web_contacts ask for a notice to each person it registers
- operation: send notice
  request: wallet notice
  from: web_contacts
  inputs:
    - input: reference
      field: reference
    - input: subject
      value: Your wallets are open
    - input: text
      value: web_wallet opened your ETH, BTC and USD wallets. Sign in to see them.
  reason: the mailbox owner lets web_contacts ask for a wallet notice to each person whose wallets open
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
  holds: every request to list the inbox, or to open, mark or send a message, admitted or refused. Each entry holds its position and time, the intent, the status shown, and the event announced.
  leaves_out: the page, the message id, the mark, the addresses, the messages, their senders, recipients, subjects and text, and the name
  reviewed_by: support staff
  removed_by: nobody; the trail keeps every entry
  atomic_with: []
  platform_records: the requests that the platform refuses before web_mail_client runs. The platform keeps them under its own evidence rules.
```

### C-6 · outside · Which outside system does an operation reach, and what does it ask there?
`many` · seeds `DBCS`, `DBCC` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `operation`; `reaches`, an outside system the platform offers, such as a mail server; `asks`, what the operation asks of it, one of list, open, mark or send; `answers`, each answer the system gives and the operation outcome it ends with; `gives`, each output of the answer, with its `type` and what it `means`
```yaml
- operation: list inbox
  reaches: a mail server
  asks: list
  answers:
    answered: inbox listed
    not_found: no such page
    credentials_rejected: the mailbox refused the password
    unreachable: the mail server did not answer
    timed_out: the mail server did not answer
  gives:
    messages:
      type: list of message summaries
      means: the page's messages, newest first: each message's id, sender, subject, date, and whether it is read, flagged and carries an attachment
    more:
      type: yes or no
      means: whether older messages exist
- operation: open message
  reaches: a mail server
  asks: open
  answers:
    answered: message opened
    not_found: no such message
    credentials_rejected: the mailbox refused the password
    unreachable: the mail server did not answer
    timed_out: the mail server did not answer
  gives:
    message:
      type: text
      means: the message's id
    from:
      type: text
      means: the sender
    to:
      type: text
      means: the recipients
    subject:
      type: text
      means: the subject
    date:
      type: text
      means: the date the message carries
    text:
      type: text
      means: the plain text, empty when the message has none
    has text:
      type: yes or no
      means: whether the message has a plain-text part
    seen:
      type: yes or no
      means: whether the message is read
    flagged:
      type: yes or no
      means: whether the message is flagged
    attachment:
      type: yes or no
      means: whether the message carries an attachment
- operation: mark message
  reaches: a mail server
  asks: mark
  answers:
    mutated: message marked
    unchanged: no change
    not_mutated: not marked
    unknown: outcome unknown
  gives: {}
- operation: send message
  reaches: a mail server
  asks: send
  answers:
    mutated: message sent
    not_mutated: not sent
    unknown: outcome unknown
  gives: {}
- operation: send notice
  reaches: a mail server
  asks: send
  answers:
    mutated: notice sent
    not_mutated: notice not sent
    unknown: notice uncertain
  gives: {}
```

## M. Asked by the machine

### C-7 · serves · Which requests does the domain serve for other members?
`many` · seeds `DBSC`, `DPCN` · traces `2g` §7.3
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
- service: notice
  takes:
    reference:
      type: text
  replies:
    notice sent:
      gives: {}
    notice not sent:
      gives: {}
    notice uncertain:
      gives: {}
    no address:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 600
  rule: web_mail_client acts once on each notice request, and its reply gives only the outcome
  reason: web_contacts registers people, and the mailbox thanks each one
- service: wallet notice
  takes:
    reference:
      type: text
  replies:
    notice sent:
      gives: {}
    notice not sent:
      gives: {}
    notice uncertain:
      gives: {}
    no address:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 600
  rule: web_mail_client acts once on each wallet notice request, and its reply gives only the outcome
  reason: web_contacts tells a person their wallets are open, and the mailbox sends that email
```

### M-1 · binding · Where does a capability run, or keep its state?
`many` · seeds `DERB` · traces `3d`
fields: `capability`, `place`. Answer only when the machine asks. `[]` means it has not asked.
```yaml
- capability: list inbox
  place: mailbox
- capability: open message
  place: mailbox
- capability: mark message
  place: mailbox
- capability: send message
  place: mailbox
- capability: send notice
  place: mailbox
```

## T. Terms

### T-1 · terms · What does each term the domain uses mean?
`many` · seeds the names in every kind · traces `industry`
fields: `term`, `means`. The worker adds a term when the designer first uses it, and the designer confirms its meaning.
```yaml
- term: mailbox
  means: the one Gmail account the person already has. It stays at Gmail
- term: inbox
  means: the mailbox's inbox folder, the only folder the service reads
- term: page
  means: up to 50 messages of the inbox, newest first. Pages count from 1
- term: message
  means: one message of the inbox, named by its id
- term: message id
  means: the number the inbox gives a message, which the list shows and later workflows use to open or mark it
- term: mark
  means: whether a message is unread, flagged or carries an attachment, as Gmail keeps it
- term: mail server
  means: Gmail's server, which the service reaches through IMAP
- term: app password
  means: the password Gmail issues for one application, kept only in the secrets file
- term: secrets file
  means: the file on the person's machine that holds their name, Gmail address and app password
- term: mailbox owner
  means: the only actor who may list the inbox, and open, mark or send a message: a person who holds the role mailbox owner
- term: name
  means: the name the platform knows a caller by, the email address they signed in with
- term: debug log
  means: the platform's timestamped log of each run's start and end, for troubleshooting
- term: activity trail
  means: the list of every request, admitted or refused, in order, with its time, status and event. It holds no page, content or name
- term: plain text
  means: the part of a message written without formatting, which the service shows. The service shows no HTML
- term: sent folder
  means: the mailbox's folder where Gmail keeps each message the person sends
- term: to
  means: the email addresses a message the person sends goes to, separated by commas
- term: subject
  means: the line that names what a message is about
- term: text
  means: a message's plain text, the body the person writes or reads
- term: reference
  means: web_contacts' own reference for a person, which it gives web_mail_client alone. Not the person's email address
- term: notice
  means: The message the mailbox sends a person web_contacts registered, on web_contacts' request
- term: wallet notice
  means: The message the mailbox sends a person once their wallets open, on web_contacts' request, in the mailbox owner's words. Not the notice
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
