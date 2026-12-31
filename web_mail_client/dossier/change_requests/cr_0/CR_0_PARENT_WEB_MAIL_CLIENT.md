# CR_0 · web_mail_client

## Non-authoritative

> web_mail_client lets one person read and send mail from their own Gmail account, through a small
> web page on their own machine: they list the inbox, open a message, mark it and send one. The
> mailbox also sends the notices web_contacts asks for. A later domain, `web_mail_server`, may serve
> its own mailboxes, such as accounts at omnibachi.org.
>
> The person lists the inbox first, because only the list shows the message ids that opening and
> marking need. Sending comes next, because it is the only workflow the person starts that changes
> the mailbox beyond a mark. The notice comes last, because web_contacts starts it.
>
> ## Problem statement · `web_mail_client`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_mail_client` | `CR_0`: the owner's Gmail inbox: list it, open a message, mark it and send one; and the notice and the wallet notice that web_contacts asks for | The web_mail_client owner | The worker, as the owner's proxy | Owner, at instance 7 |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | List inbox | The person sees what has arrived, newest first, and finds the message to open or mark. | [CR_0_LIST_INBOX.md](CR_0_LIST_INBOX.md) |
> | Open message | The person reads one message without changing it: an unread message stays unread. | [CR_0_OPEN_MESSAGE.md](CR_0_OPEN_MESSAGE.md) |
> | Mark message | The person keeps track of their mail by marking a message read, unread, flagged or unflagged. | [CR_0_MARK_MESSAGE.md](CR_0_MARK_MESSAGE.md) |
> | Send message | The person writes to someone from their own mailbox, in plain text. | [CR_0_SEND_MESSAGE.md](CR_0_SEND_MESSAGE.md) |
> | Send notice | web_contacts thanks each person it registers, through the owner's mailbox. | [CR_0_SEND_NOTICE.md](CR_0_SEND_NOTICE.md) |
>
> ---
>
> ### Q1 · What is the domain name?
>
> `Q1.1` `web_mail_client`. The name says the domain is a client of a mail server. A later domain,
> `web_mail_server`, may serve its own mailboxes, such as accounts at omnibachi.org.
>
> ### Q2 · What is the domain for?
>
> `Q2.1` One person reads and sends mail from their own Gmail account, through a small web page on
> their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail
> server.
>
> `Q2.2` A service that reaches a mailbox could read messages, change their marks and send mail in the
> person's name. The person must trust it to act only as asked. So the service governs every request
> it serves, and records its decision and the mail server's answer. The mail server decides what is in
> the mailbox: the service never shows a stored copy as the mailbox.
>
> `Q2.3` The person lists their inbox first. Every other workflow needs the list:
> a person opens or marks a message by its id, and only the list shows the ids (D-79).
>
> `Q2.5` web_mail_client claims authority of its own. It sends mail from the owner's mailbox, so its
> owner, not the platform's domains authority, decides every change to its rules. It reads no other
> domain's records.
>
> `Q2.6` The `web` federation may compose web_mail_client. Its manifest lets web_contacts ask
> web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send
> time. No other federation may compose web_mail_client.
>
> `Q2.7` The `web` federation's manifest now also lets web_contacts ask web_mail_client for each
> wallet notice.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | Who decides web_mail_client's rules, and which federation may compose it? | Q2.5, Q2.6 |
> | C2.2 | Which notices may web_contacts ask for, under which federation? | Q2.7 |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.1` **What it keeps.** The service remembers nothing between requests. Gmail keeps the messages,
> folders and marks.
>
> `Q6.2` **The secrets file.** The first-start page writes the person's name, Gmail address and app
> password once, to a file only its owner may read, on the person's machine. Only the platform reads
> it, to reach the mailbox. No snapshot, ledger, request or record holds its values. Deleting it
> sets the service back to first start.
>
> `Q6.3` **The execution records** hold identifiers and outcomes, never content: no sender, subject,
> address, text or password. A request's entries appear only as their digests.
>
> `Q6.4` **The debug log.** The platform keeps a debug log for troubleshooting: a line with a
> timestamp when each run starts, naming the public operation, and one when it ends, with its
> outcome. The log holds no inputs, results or names.
>
> `Q6.5` **The activity trail.** The service keeps an activity trail, as every domain does (D-19). Each
> request, admitted or refused, adds one entry: its position and time, the intent, the status shown,
> and the event announced. An entry holds no page, message, sender, subject or name. Support staff
> review the trail, and nobody changes or removes an entry.
>
> `Q6.6` **What stays private.** No log, record or announcement holds a message's content, an
> address or the app password. The address a person signs in with appears in no log, and in no
> result.
>
> `Q6.7` **Terms.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.8` Mailbox | The one Gmail account the person already has. It stays at Gmail | Inbox |
> | `Q6.9` Inbox | The mailbox's inbox folder, the only folder the service reads | Mailbox |
> | `Q6.11` Message | One message of the inbox, named by its id | Message id |
> | `Q6.12` Message id | The number the inbox gives a message, which the list shows and later workflows use to open or mark it | Page |
> | `Q6.13` Mark | Whether a message is unread, flagged or carries an attachment, as Gmail keeps it | Status |
> | `Q6.14` Mail server | Gmail's server, which the service reaches through IMAP | Mailbox |
> | `Q6.15` App password | The password Gmail issues for one application, kept only in the secrets file | Secrets file |
> | `Q6.16` Secrets file | The file on the person's machine that holds their name, Gmail address and app password | Execution record |
> | `Q6.17` Mailbox owner | The only actor who may list the inbox: a person who holds the role `mailbox owner` | Name |
> | `Q6.18` Name | The name the platform knows a caller by: the email address they signed in with | Mailbox owner |
> | `Q6.19` Debug log | The platform's timestamped log of each run's start and end, for troubleshooting | Activity trail |
> | `Q6.20` Activity trail | The list of every request, admitted or refused, in order, with its time, status and event. It holds no page, content or name | Debug log |
>
> ### Q5 · When are two the same?
>
> `Q5.1` The service keeps no record of people, and compares no request with what came before. When
> the same request arrives twice, the service asks the mail server twice. The two answers may
> differ, because the inbox may change between them.
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` Mailbox owner, `DBAC_MAILBOX_OWNER` | Sets up the mailbox once, at first start, and lists the inbox. It is a role: the owner assigns it and revokes it, and a person acts in it only while they hold it. They sign in with a link mailed to their address | Use the service under any other name |
> | `Q3.2` Gmail, the mail server | Keeps the messages and their marks, checks the app password, and answers each request | Receive a request the service has not admitted |
> | `Q3.3` Support staff | Read the activity trail and the platform's debug log | See a message's sender, subject, text or the app password |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` At first start, the page asks for the person's name, Gmail address and Gmail app
>    password, and the platform writes them to the mailbox's secrets file. Every later start opens
>    the inbox page. Gmail lets the service in through IMAP with an app password: the person turns
>    on 2-Step Verification, creates an app password, and checks that IMAP is on.
>
> `Q4.15` **Values.** The business may change these values without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.17` Longest wait for the mail server | 30 seconds |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.6` The business intends five workflows, and this change holds them all: list the inbox, open a
> message, mark it, send one, and send web_contacts' notice.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.4` Actor | `DBAC_MAILBOX_OWNER` |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.1` **Out of scope, in instance 7's `CR_0`:**
>
> - `Q9.2` Several people or several mailboxes.
> - `Q9.3` Folders other than the inbox, and moving or deleting messages.
> - `Q9.4` Marks other than read and flagged, and marking several messages at once.
> - `Q9.5` Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
> - `Q9.6` Search, sorting and threads.
>
> `Q9.8` **Not decided yet:** nothing.
>
> `Q9.9` **Out of scope, in instance 7's `CR_1`:**
>
> - `Q9.12` The `web` federation's manifest, which its steward writes. Q2.6 accepts the federation.
>
> `Q9.13` web_contacts' address service answers `address given`, with the field `current email`;
> `refused, notice not pending`; or `refused`. web_contacts' `CR_0` states the same answers.
>
> `Q9.17` **Out of scope, in instance 7's `CR_2`:** as in Q9.23 and Q9.24.
>
> `Q9.21` **Not decided yet:** nothing. The platform's door to the mail server keeps only a digest
> of each send in its intents and receipts log, and never the address (D131).
>
> `Q9.22` **Out of scope, in instance 7's `CR_3`:**
>
> - `Q9.23` Sending a notice again: web_contacts decides when to ask again, under its own rules.
> - `Q9.24` A forget request from web_contacts: web_mail_client keeps nothing about a person, so it has
>   nothing to forget.
>
> `Q9.25` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_1 leave out, and what waits on a decision? | Q9.9, Q9.12, Q9.13, Q9.21 |
> | C9.2 | What does CR_2 leave out, and what did it settle? | Q9.21 |
> | C9.3 | What does CR_3 leave out, and what did the owner decide? | Q9.22 to Q9.25 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` This statement moves the earlier `web_mail` into the conformance suite, as one change. It
> holds what the earlier statement added over three changes: listing the inbox, opening a message,
> marking it, sending one, and each event's meaning. Only a person who holds the role
> `mailbox owner` may use the service. The service checks the form of a page number and a message id
> itself. The mail server answers a change of mark with one of four words, so S5 covers every way it
> can refuse: no such message, the password, or no connection. To must start with an email address.
>
> `Q11.2` The domain lists the inbox, opens a message, marks it, sends one, and sends web_contacts'
> notice.
>
> `Q11.3` Every request, status and record stays as the earlier `web_mail` stated it, so every run case
> gives the same outcome.

## Authoritative

### Domain

```yaml
domain: web_mail_client
why: >-
  One person reads and sends mail from their own Gmail account, and the mailbox sends the notices that web_contacts
  asks for. The mailbox stays at Gmail.
owner: the web_mail_client owner
owner decides because: >-
  web_mail_client sends mail from the owner's mailbox, so its owner decides every change to its rules.
federation: web
trail read by: support staff
```

### Information model

```yaml
# ---- What values are valid ----

# A page has only digits and no 0 at the start between any spaces.
# Moat: List inbox.
Page:
  category: Definition
  has:
    word: page
    tests: [only digits and no 0 at the start between any spaces]
  otherwise: "No such page."
  examples:
    2 with a space at either end: page 2
    0, two, -1, 1.5 and 01: no pages
  from: [Q4.17]

# A message id has only digits and no 0 at the start.
# Moat: 2 of the 5 workflows.
Message id:
  category: Definition
  has:
    word: message id
    tests: [only digits and no 0 at the start]
  otherwise: "No such message."
  examples:
    1, 2 and 12: message ids
    0, two and 01: none
  from: [Q6.12]

# A mark is one of: read, unread, flagged, unflagged.
# Moat: Mark message.
Mark:
  category: Definition
  one of:
    word: mark
    values: [read, unread, flagged, unflagged]
  otherwise: "Choose read, unread, flagged or unflagged."
  from: [Q6.13, Q9.4]

# A list of addresses has an email address at the start.
# Moat: Send message.
List of addresses:
  category: Definition
  has:
    word: list of addresses
    tests: [an email address at the start]
  otherwise: "Enter at least one email address."
  examples:
    friend@example.org, other@example.org: two addresses
    nobody: none
  from: [Q11.1]

# ---- What we keep, and how it may change ----

# The web_mail_client subdomain keeps no record.
# It holds one person's own mailbox, which stays at Gmail: read it, mark it and send from it.
# Moat: every workflow.
Mailbox subdomain:
  category: Definition
  subdomain:
    subdomain: web_mail_client
    holds: "one person's own mailbox, which stays at Gmail: read it, mark it and send from it"
  from: [Q6.1]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The mail server is Gmail's server, which no domain runs.
# We reach it through the secrets file that the person fills in once, and wait at most 30 seconds for an answer.
# Moat: every workflow.
The mail server:
  category: Definition
  reached:
    who: the mail server
    as: Gmail's server
    through: the secrets file that the person fills in once
    wait: 30 seconds
  from: [Q4.1, Q4.17, Q6.2, Q6.14]

# Each message comes from the mail server, and we keep none of it.
# Moat: 2 of the 5 workflows.
Message:
  category: Definition
  comes from:
    word: message
    from: the mail server
    fields:
      message id: {is: a message id}
      from: {is: text}
      to: {is: text}
      subject: {is: text}
      date: {is: text}
      text: {is: text}
      has text: {is: yes or no}
      read: {is: yes or no}
      flagged: {is: yes or no}
      attachment: {is: yes or no}
  from: [Q6.1, Q6.11, Q6.12, Q6.13]

# The message line shows: message id, from, subject, date, read, flagged, attachment.
# Moat: List inbox.
Message line:
  category: Definition
  shows:
    card: message line
    fields: [message id, from, subject, date, read, flagged, attachment]
  from: [Q6.12, Q6.13]

# The whole message shows: message id, from, to, subject, date, text, has text, read, flagged, attachment.
# Moat: Open message.
Whole message:
  category: Definition
  shows:
    card: whole message
    fields: [message id, from, to, subject, date, text, has text, read, flagged, attachment]
  from: [Q6.11, Q6.13]

# A notice reads "Thank you for registering with web_contacts. This email confirms your address, and your registration is complete.", under the subject "Welcome to web_contacts".
# Moat: Send notice.
Notice:
  category: Definition
  reads:
    word: notice
    subject: Welcome to web_contacts
    text: >-
      Thank you for registering with web_contacts. This email confirms your address, and your registration is
      complete.
  from: [Q2.6]

# A wallet notice reads "web_wallet opened your ETH, BTC and USD wallets. Sign in to see them.", under the subject "Your wallets are open".
# Moat: Send notice.
Wallet notice:
  category: Definition
  reads:
    word: wallet notice
    subject: Your wallets are open
    text: web_wallet opened your ETH, BTC and USD wallets. Sign in to see them.
  from: [Q2.7]

# The mailbox owner is a role.
# We know the mailbox owner by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 4 of the 5 workflows.
Mailbox owner:
  category: Definition
  known:
    who: the mailbox owner
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.1, Q6.17, Q6.18]

# web_contacts is another domain.
# We know web_contacts by its key.
# That lasts one message.
# Moat: Send notice.
web_contacts:
  category: Definition
  known:
    who: web_contacts
    as: another domain
    by: its key
    lasts: one message
  from: [Q2.6]

# ---- What is always true ----

# A list must never show more than 50 messages.
# Moat: List inbox.
Messages to a page:
  category: Constraint
  list limit:
    number: "50"
    record: message
  from: [Q4.15]

# An announcement must never carry a message's message id, from, to, subject, date or text.
# Moat: List inbox.
Nothing of a message in an announcement:
  category: Constraint
  never announced:
    record: message
    field: [message id, from, to, subject, date, text]
  because: the activity trail keeps every announcement, and support staff read it
  from: [Q3.3, Q6.3, Q6.5, Q6.6]

# ---- What nobody may do or see ----

# Nobody may ask for a workflow unless a grant lets them.
# Moat: every workflow.
Nobody starts a workflow without a grant:
  category: Ban
  nobody may ask:
    what: a workflow
    unless: a grant lets them
  otherwise: "Not authorized."
  because: every request needs its own permission, and a stranger learns nothing more
  from: [Q4.8, Q4.24, Q4.37, Q4.53, Q4.66]

# ---- What we trust ----

# To know the mailbox owner, we trust that only the person opens mail sent to their address.
# We look again when somebody can reach the pages from another machine.
# Moat: everything that rests on it. No workflow can check it.
Only the person reads their mail:
  category: Trust
  trust:
    to know: the mailbox owner
    what: only the person opens mail sent to their address
    moment: somebody can reach the pages from another machine
  because: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
  from: [Q3.1]

# To know web_contacts, we trust that only the member holds its key, and a platform that runs both members names each sender truthfully.
# We look again when somebody else runs the platform of a member.
# Moat: everything that rests on it. No workflow can check it.
Only the member holds its key:
  category: Trust
  trust:
    to know: web_contacts
    what: only the member holds its key, and a platform that runs both members names each sender truthfully
    moment: somebody else runs the platform of a member
  because: >-
    the key signs every message and every answer between two platforms. When one platform runs both members, it reads
    the message from the sender's own store
  from: [Q2.6]
```

### Where test cases start

```yaml
starts:
  two messages:
    given: the inbox holds Ann's "Lunch on Friday", message 1, read, and Bob's "The report", message 2, unread, with an attachment
    the mail server:
      inbox:
        1:
          from: Ann <ann@example.org>
          to: owner@example.org
          subject: Lunch on Friday
          date: Mon, 2 Mar 2026 10:00:00 +0000
          text: Shall we meet at noon?
          read: "yes"
        2:
          from: Bob <bob@example.org>
          to: owner@example.org
          subject: The report
          date: Tue, 3 Mar 2026 09:30:00 +0000
          text: Attached.
          attachment: "yes"
  empty mailbox:
    given: the inbox and the sent folder are empty
  password refused:
    given: the mail server refuses the app password
    the mail server: {server: rejects}
  server closed:
    given: nobody can reach the mail server
    the mail server: {server: closed}
  acknowledgement lost:
    given: the mail server takes each message, and its acknowledgement never arrives
    the mail server: {server: loses_ack}
```
