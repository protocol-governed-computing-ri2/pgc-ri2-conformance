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
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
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
> ### Q5 · When are two the same?
>
> `Q5.1` The service keeps no record of people, and compares no request with what came before. When
> the same request arrives twice, the service asks the mail server twice. The two answers may
> differ, because the inbox may change between them.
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

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_mail_client`, a client of a mail server. The web_mail_client owner decides every rule here. Only a person who holds the role `mailbox owner` may use the service, and only web_contacts may ask for a notice.
2. `purpose.reach_mailbox` · One person reads and sends mail from their own Gmail account, through a small web page on their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail server.
3. `purpose.govern_every_request` · A service that reaches a mailbox could read messages, change their marks and send mail in the person's name, so the person must trust it to act only as asked. The service governs every request it serves, and records its decision and the mail server's answer. The mail server decides what is in the mailbox: the service never shows a stored copy as the mailbox. When web_contacts asks, the mailbox also sends a notice to a person web_contacts registered, or a wallet notice once their wallets open, at the address web_contacts gives at send time, and keeps that address nowhere.
4. `purpose.summary` · The domain lists the inbox, opens a message, marks it, sends one, and sends web_contacts' notice. The business intends these five workflows, and this change holds them all.
5. `purpose.same_as_before` · Every request, status and record stays as the earlier `web_mail` stated it, so every case gives the same outcome. The service checks the form of a page number and a message id itself.
6. `scope.authority` · web_mail_client claims authority of its own. It sends mail from the owner's mailbox, so its owner, not the platform's domains authority, decides every change to its rules. It reads no other domain's records.
7. `scope.federation` · The `web` federation may compose web_mail_client. Its manifest lets web_contacts ask web_mail_client for each notice and each wallet notice, and lets web_mail_client ask web_contacts for the address at send time. No other federation may compose web_mail_client.
8. `scope.mail_server` · Gmail, the mail server, keeps the messages and their marks, checks the app password and answers each request. It never receives a request the service has not admitted.
9. `scope.later` · This change leaves out several people or several mailboxes; folders other than the inbox, and moving or deleting messages; marks other than read and flagged, and marking several messages at once; copies, blind copies, attachments, HTML display, replies, forwards and drafts; search, sorting and threads; sending a notice again, since web_contacts decides when to ask again, under its own rules; a forget request from web_contacts, since web_mail_client keeps nothing about a person, so it has nothing to forget; and the `web` federation's manifest, which its steward writes. Nothing waits on a decision.
10. `scope.address_service` · web_contacts' address service answers `address given`, with the field `current email`; `refused, notice not pending`; or `refused`. web_contacts' CR_0 states the same answers.
11. `scope.owner_principal` · Bhash Ganti, `owner@omnibachi.org`, owns web_mail_client. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.mailbox` | The one Gmail account the person already has. It stays at Gmail | Inbox |
| `term.inbox` | The mailbox's inbox folder, the only folder the service reads | Mailbox |
| `term.page` | Up to `setting.page_size` messages of the inbox, newest first. Pages count from 1 | Message |
| `term.message` | One message of the inbox, named by its id | Message id |
| `term.message_id` | The number the inbox gives a message, which the list shows and later workflows use to open or mark it | Page |
| `term.mark` | Whether a message is unread, flagged or carries an attachment, as Gmail keeps it | Status |
| `term.mail_server` | Gmail's server, which the service reaches through IMAP | Mailbox |
| `term.app_password` | The password Gmail issues for one application, kept only in the secrets file | Secrets file |
| `term.secrets_file` | The file on the person's machine that holds their name, Gmail address and app password | Execution record |
| `term.mailbox_owner` | The only actor who may list the inbox, and open, mark or send a message: a person who holds the role `mailbox owner` | Name |
| `term.name` | The name the platform knows a caller by: the email address they signed in with | Mailbox owner |
| `term.debug_log` | The platform's timestamped log of each run's start and end, for troubleshooting | Activity trail |
| `term.activity_trail` | The list of every request, admitted or refused, in order, with its time, status and event. It holds no page, content or name | Debug log |
| `term.plain_text` | The part of a message written without formatting, which the service shows. The service shows no HTML | Message |
| `term.sent_folder` | The mailbox's folder where Gmail keeps each message the person sends | Inbox |
| `term.to` | The email addresses a message the person sends goes to, separated by commas | Recipients |
| `term.subject` | The line that names what a message is about | Text |
| `term.text` | A message's plain text, the body the person writes or reads | Subject |
| `term.reference` | web_contacts' own reference for a person, which it gives web_mail_client alone. Only web_contacts can tell which person it names | The person's email address |
| `term.notice` | The message the mailbox sends a person web_contacts registered, on web_contacts' request | A message the mailbox owner sends |
| `term.wallet_notice` | The message the mailbox sends a person once their wallets open, on web_contacts' request, in the mailbox owner's words | The notice |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.mailbox_owner` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `mailbox owner` while they hold the role. The cases use Bachi Peachy, `bachi.peachy@omnibachi.org`, from the cast | Sets up the mailbox once, at first start; lists the inbox; opens, marks and sends messages | Use the service under any other name |
| `actor.web_contacts` | A member. By its key, as `policy.members` says | Asks for a notice to a registered person, naming the person by its own reference. Gives the person's address when web_mail_client asks for it | Send any other message, or read the inbox |

1. `policy.roles` · The mailbox owner is a role. The domain owner assigns it and revokes it, and a person acts in it only while they hold it. Each workflow admits its caller by the kind of actor they act as: the mailbox owner by role, and web_contacts as a member.
2. `policy.sign_in` · The platform mails a sign-in link to the address a person gives. Opening the link proves that the person controls that address. The link works once, within 15 minutes, and the sign-in lasts until the person signs out or the server stops. Every workflow a person starts, for themselves or in a role, needs that proof. So a caller who only states a name starts nothing. A person with two addresses counts as two people.
3. `policy.trust_sign_in` · We trust that only the person opens mail sent to their address. We looked at the link: it works once and soon ends, and the browser keeps only the session's random identifier. We look again when somebody can reach the pages from another machine.
4. `policy.members` · Another member never starts a workflow here by command. It sends a request, a reply or an event. The platform knows the member by its key, which signs each message between two platforms. When one platform runs both members, it reads the message from the sender's own store.
5. `policy.trust_members` · We trust that only the member holds its key, and that a platform which runs both members names each sender truthfully. We looked at the key: it signs every message and every answer. We look again when somebody else runs a member's platform.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.list_inbox` | `web_mail_client.list_inbox` | `actor.mailbox_owner` | Lists one page of the inbox |
| `workflow.open_message` | `web_mail_client.open_message` | `actor.mailbox_owner` | Shows one message |
| `workflow.mark_message` | `web_mail_client.mark_message` | `actor.mailbox_owner` | Sets one mark of one message |
| `workflow.send_message` | `web_mail_client.send_message` | `actor.mailbox_owner` | Sends one message |
| `workflow.send_notice` | `web_mail_client.send_notice` | `actor.web_contacts`, through the services `notice` and `wallet notice` | Sends web_contacts' notice, or its wallet notice, to the address web_contacts gives at send time |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.inbox_listed` | `workflow.list_inbox` | Once each time the mail server lists a page. It states that the person read one page of their inbox at the mail server, and nothing changed | No message, page or name | Nobody yet; the activity trail keeps it |
| `event.message_opened` | `workflow.open_message` | Once each time the mail server shows a message. It states that the person opened one message at the mail server | No message id, content or name | Nobody yet; the activity trail keeps it |
| `event.message_marked` | `workflow.mark_message` | Once each time the mail server sets a mark. It states that the person changed the read or flagged mark of one message at the mail server | No message id, mark or name | Nobody yet; the activity trail keeps it |
| `event.message_sent` | `workflow.send_message` | Once each time the mail server takes a message. It states that the person sent a message from their mailbox, through the mail server | No address, subject, text or name | Nobody yet; the activity trail keeps it |
| `event.notice_sent` | `workflow.send_notice` | Once each time the mailbox sends a notice web_contacts asked for | Nothing | Nobody; web_contacts hears the reply, and moves the person on from awaiting notice |

### What we keep

1. `policy.keeps_nothing` · The service remembers nothing between requests, and keeps no record of people. Gmail keeps the messages, folders, marks and each sent message in the sent folder. The service compares no request with what came before: when the same request arrives twice, it asks the mail server twice, and the two answers may differ.
2. `policy.secrets_file` · At first start, the page asks for the person's name, Gmail address and Gmail app password, and the platform writes them once to the secrets file, which only its owner may read, on the person's machine. Every later start opens the inbox page. Only the platform reads the file, to reach the mailbox. No snapshot, ledger, request or record holds its values. Deleting it sets the service back to first start. Gmail lets the service in through IMAP with an app password: the person turns on 2-Step Verification, creates an app password, and checks that IMAP is on.
3. `policy.notice_service` · web_contacts reaches web_mail_client through the service `notice`, a queued request the platform relays and names by its sender. The request takes one field, the reference. web_mail_client acts once on each notice request, and its reply gives only the outcome: notice sent, notice not sent, notice uncertain, no address or refused, within 600 seconds. The mailbox owner lets web_contacts ask for a notice to each person it registers.
4. `policy.wallet_notice_service` · web_contacts asks web_mail_client for a wallet notice once a person's wallets open, through the service `wallet notice`, a queued request like `notice`. The request holds web_contacts' own reference for the person, and nothing else. The mailbox sends it through the same workflow as the notice, with the words of `setting.wallet_notice_subject` and `setting.wallet_notice_text`. web_mail_client acts once on each wallet notice request, and its reply gives only the outcome. The mailbox owner lets web_contacts ask for a wallet notice to each person whose wallets open.
5. `policy.asks_address` · web_mail_client asks web_contacts for the address through the interactive service `address`, which the platform runs at once.
6. `policy.keeps_no_notice` · web_mail_client keeps no record of its own for a notice. The mail server keeps the sent notice in the mailbox's sent folder, as it keeps every sent message. The reference is an opaque value web_contacts gives, and web_mail_client keeps it nowhere either.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.page_size` | Messages to a page. The business may change it without changing the rules | 50 |
| `setting.longest_wait` | The longest wait for the mail server. The business may change it without changing the rules | 30 seconds |
| `setting.notice_subject` | The notice's subject. The business may change it without changing the rules | Welcome to web_contacts |
| `setting.notice_text` | The notice's text. The business may change it without changing the rules | Thank you for registering with web_contacts. This email confirms your address, and your registration is complete. |
| `setting.wallet_notice_subject` | The wallet notice's subject, which the mailbox owner chooses | Your wallets are open |
| `setting.wallet_notice_text` | The wallet notice's text, which the mailbox owner chooses | web_wallet opened your ETH, BTC and USD wallets. Sign in to see them. |

### Lifecycle and privacy

1. `privacy.execution_records` · The execution records hold identifiers and outcomes, never content: no sender, subject, address, text or password. A request's entries appear only as their digests.
2. `privacy.debug_log` · The platform keeps a debug log for troubleshooting: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome. The log holds no inputs, results or names. Support staff read the debug log and the activity trail, and never see a message's sender, subject, text or the app password.
3. `privacy.activity_trail` · Each request, admitted or refused, adds one entry to the activity trail: its position and time, the intent, the status shown, and the event announced. An entry holds no page, message id, mark, sender, recipient, address, subject, text or name. Support staff review the trail, and nobody changes or removes an entry.
4. `privacy.address` · The address reaches only the step that sends the notice. It never appears in the activity trail, the reply to web_contacts, an event or an evidence record.
5. `privacy.mail_door` · The platform's door to the mail server keeps only a digest of each send in its intents and receipts log, and never the address (D131).
6. `privacy.no_content` · No log, record or announcement holds a message's content, sender, recipients, subject, an address or the app password. The address a person signs in with and the message id appear in no log, and the address in no result.

### Rules for every workflow

1. `policy.check_order` · The service checks who asks first, then each entry in the order its child lists the refusals, before it reaches the mail server. It shows one status: the first refusal, or else the mail server's answer. The interaction ends when the service shows the status.
2. `testing.stand_in` · Every case runs against a stand-in mail server on the person's machine, so none needs the network. Unless a case says otherwise, the inbox holds two messages: Ann's “Lunch on Friday”, message 1, dated Mon 2 Mar 2026 10:00, read; and Bob's “The report”, message 2, dated Tue 3 Mar 2026 09:30, unread, with an attachment. The sent folder starts empty.
3. `testing.reference` · The notice's examples use the reference `9e1c47b2`, which web_contacts gives for Bachi Peachy from the cast. No example names a person to web_mail_client.
