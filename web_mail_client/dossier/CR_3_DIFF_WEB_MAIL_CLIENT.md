# CR_3_DIFF_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 3
predecessor: `c1e9ebf1e830f35b24f34caf00711acf6cd4c15a46bda1f19f85d56be8ad3545` · baseline `c39d3d2006b79ef457cc2cec33536e92305d559a0704bd24c029731b5991b194`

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

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, design 2a §7.2
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: conformance
  reason: The conformance federation lets web_contacts ask web_mail_client for each notice and each wallet notice, and lets web_mail_client ask for the address at send time.
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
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

### C-7 · serves · Which requests does the domain serve for other members?
`many` · seeds `DBSC`, `DPCN` · traces `2a` §7.4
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
