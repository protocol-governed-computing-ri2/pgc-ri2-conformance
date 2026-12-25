# CR_1_DIFF_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 1
predecessor: `8d360d51b67da88d268bf6934f4362fed3a14aa1eddc749179625ac5d9b7d442` · baseline `6ba828c520c5eed156031ab68e42db1bd72266faa9fd05ab98788f02f5b426d1`

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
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
