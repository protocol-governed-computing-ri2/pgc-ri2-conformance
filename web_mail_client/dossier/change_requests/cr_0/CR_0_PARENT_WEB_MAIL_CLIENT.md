# CR_0 Contract · web_mail_client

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
> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.
>
> | Domain | Change | Workflow | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_mail_client` | `CR_0`: the owner's Gmail inbox: list it, open a message, mark it and send one; and the notice and the wallet notice that web_contacts asks for | `DBWF_LIST_INBOX`, `DBWF_OPEN_MESSAGE`, `DBWF_MARK_MESSAGE`, `DBWF_SEND_MESSAGE`, `DBWF_SEND_NOTICE` | The worker, as the owner's proxy | Owner, at instance 7 |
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
> **From instance 7's `CR_1`.**
>
> `Q2.5` web_mail_client claims authority of its own. It sends mail from the owner's mailbox, so its
> owner, not the platform's domains authority, decides every change to its rules. It reads no other
> domain's records.
>
> `Q2.6` The `web` federation may compose web_mail_client. Its manifest lets web_contacts ask
> web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send
> time. No other federation may compose web_mail_client.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | Who decides web_mail_client's rules, and which federation may compose it? | Q2.5, Q2.6 |
>
> **From instance 7's `CR_3`.**
>
> `Q2.7` The `web` federation's manifest now also lets web_contacts ask web_mail_client for each
> wallet notice.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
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
> #### Open a message
>
> `Q3.4` None new. The mailbox owner opens a message, under the same check as listing, and Gmail
> answers.
>
> #### Mark a message
>
> `Q3.5` None new. The mailbox owner marks a message, under the same check as listing, and Gmail
> keeps the mark.
>
> #### Send a message
>
> `Q3.6` None new. The mailbox owner sends a message, under the same check as listing, and Gmail
> delivers it and keeps a copy in the sent folder.
>
> **From instance 7's `CR_1`.**
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.7` web_contacts, the contacts service | Asks for a notice to a registered person, naming the person by its own reference. Gives the person's address when web_mail_client asks for it | Send any other message, or read the inbox |
>
> `Q3.8` web_contacts reaches web_mail_client through a service request, which the platform relays
> and names by its sender. It knows web_contacts by its key. web_mail_client asks web_contacts for
> the address through an interactive request, which the platform runs at once.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who asks for a notice, and how does web_mail_client learn where to send it? | Q3.7, Q3.8 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` At first start, the page asks for the person's name, Gmail address and Gmail app
>    password, and the platform writes them to the mailbox's secrets file. Every later start opens
>    the inbox page. Gmail lets the service in through IMAP with an app password: the person turns
>    on 2-Step Verification, creates an app password, and checks that IMAP is on.
> 2. `Q4.2` The person opens the inbox page. It shows a page field.
> 3. `Q4.3` The person signs in, gives a page if they like, and asks for the inbox.
> 4. `Q4.4` The service checks who asks first, then the page, before it reaches the mail server.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.5` Page | No | The page is 1. An entry of spaces only counts as left out | Once spaces at either end are removed, it is plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, `1.5` and `01` are not valid |
>
> 5. `Q4.6` The service asks the mail server for the page: 50 messages, newest first. It waits at
>    most 30 seconds for the answer.
> 6. `Q4.7` The service shows one status. The check of who asks comes first, then the page, then the
>    mail server's answer.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.8` S0 | The caller does not hold the role `mailbox owner` | "Not authorized." |
>    | `Q4.9` S1 | The page is not valid, or the inbox has no such page | "No such page." |
>    | `Q4.10` S2 | The mail server lists the page | The page's messages, newest first, each with its sender, subject, date, and its unread, flagged and attachment marks; and whether older messages exist. An empty inbox is listed as empty |
>    | `Q4.11` S3 | The mail server refuses the app password | "The mailbox refused the password." |
>    | `Q4.12` S4 | The mail server cannot be reached, or does not answer within 30 seconds | "The mail server did not answer." |
>
> 7. `Q4.13` The interaction ends when the service shows the status. Listing changes no mark at Gmail.
>
> `Q4.14` The service keeps the page as a whole number, after it removes the spaces at either end:
> ` 2 ` is page 2.
>
> `Q4.15` **Values.** The business may change these values without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.16` Messages to a page | 50 |
> | `Q4.17` Longest wait for the mail server | 30 seconds |
>
> #### Open a message
>
> 1. `Q4.18` The person lists the inbox and chooses a message. The list links each message
>    by its message id.
> 2. `Q4.19` The person asks to open the message. The request carries the message id.
> 3. `Q4.20` The service checks who asks first, then the message id, before it reaches the mail server.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.21` Message id | Yes | S1, "No such message." | Plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, ` 1 ` and `01` are not valid |
>
> 4. `Q4.22` The service asks the mail server for the message. It waits at most 30 seconds for the
>    answer, as it does for a list.
> 5. `Q4.23` The service shows one status. The check of who asks comes first, then the message id,
>    then the mail server's answer.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.24` S0 | The caller does not hold the role `mailbox owner` | "Not authorized." |
>    | `Q4.25` S1 | The message id is not valid, or the inbox has no such message | "No such message." |
>    | `Q4.26` S2 | The mail server shows the message | Its sender, recipients, subject, date and plain text, and its read, flagged and attachment marks. A message with no plain text says so |
>    | `Q4.27` S3 | The mail server refuses the app password | "The mailbox refused the password." |
>    | `Q4.28` S4 | The mail server cannot be reached, or does not answer within 30 seconds | "The mail server did not answer." |
>
> 6. `Q4.29` The interaction ends when the service shows the status. Opening a message changes no
>    mark at Gmail: an unread message stays unread.
>
> #### Mark a message
>
> 1. `Q4.30` The person opens a message, as above. The message page offers each mark the message does
>    not have yet: read or unread, and flagged or unflagged.
> 2. `Q4.31` The person chooses a mark. The request carries the message id and the mark.
> 3. `Q4.32` The service checks who asks first, then the message id, then the mark, before it
>    reaches the mail server.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.33` Message id | Yes | S1, "No such message." | Plain digits that do not begin with 0, as for opening |
>    | `Q4.34` Mark | Yes | S2, "Choose read, unread, flagged or unflagged." | Exactly `read`, `unread`, `flagged` or `unflagged` |
>
> 4. `Q4.35` The service asks the mail server to set the mark. It waits at most 30 seconds for the
>    answer.
> 5. `Q4.36` The service shows one status. The check of who asks comes first, then the message id,
>    then the mark, then the mail server's answer.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.37` S0 | The caller does not hold the role `mailbox owner` | "Not authorized." |
>    | `Q4.38` S1 | The message id is not valid | "No such message." |
>    | `Q4.39` S2 | The mark is not one of the four | "Choose read, unread, flagged or unflagged." |
>    | `Q4.40` S3 | The mail server sets the mark | "Message marked." |
>    | `Q4.41` S4 | The message already has the mark | "No change: the message already has that mark." |
>    | `Q4.42` S5 | The mail server does not set the mark: the inbox has no such message, it refuses the app password, or it cannot be reached | "The mark was not set." |
>    | `Q4.43` S6 | The mail server's answer does not say whether it set the mark | "The mail server's answer does not say whether it took the request." |
>
> 6. `Q4.44` The interaction ends when the service shows the status. A mark changes only that one
>    mark of that one message.
>
> #### Send a message
>
> 1. `Q4.45` The inbox page offers a form to send a message: to, subject and text.
> 2. `Q4.46` The person fills in the form and sends it. The request carries the addresses, the
>    subject and the text.
> 3. `Q4.47` The service checks who asks first, then the addresses, before it reaches the mail server.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.48` To | Yes | S1, "Enter at least one email address." | It starts with an email address, after any spaces. Several addresses are separated by commas |
>    | `Q4.49` Subject | No | The message has no subject | Any text |
>    | `Q4.50` Text | No | The message has no text | Any plain text |
>
> 4. `Q4.51` The service asks the mail server to send the message, in plain text, from the Gmail address
>    in the secrets file, under the name the secrets file holds. It waits at most 30 seconds for the
>    answer.
> 5. `Q4.52` The service shows one status. The check of who asks comes first, then the addresses,
>    then the mail server's answer.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.53` S0 | The caller does not hold the role `mailbox owner` | "Not authorized." |
>    | `Q4.54` S1 | To does not start with an email address | "Enter at least one email address." |
>    | `Q4.55` S2 | The mail server takes the message | "Message sent." |
>    | `Q4.56` S3 | The mail server does not take the message: it refuses the app password, or it cannot be reached | "The message was not sent." |
>    | `Q4.57` S4 | The mail server's answer does not say whether it took the message | "The mail server's answer does not say whether it took the request." |
>
> 6. `Q4.58` The interaction ends when the service shows the status. A sent message lands in the
>    mailbox's sent folder, and the inbox stays as it was.
>
> **From instance 7's `CR_1`.**
>
> 1. `Q4.59` **Ask for a notice.** web_contacts asks web_mail_client for a notice about a person. The
>    request holds one field, the reference: web_contacts' own reference for the person.
> 2. `Q4.60` **Ask for the address.** web_mail_client asks web_contacts for the person's address at
>    once, under the same reference, and waits as long as web_contacts' address service allows.
> 3. `Q4.61` **Send.** When web_contacts gives the address, the mailbox sends the notice to it, with
>    the subject and text of Q4.71 and Q4.72.
> 4. `Q4.62` **No address.** When web_contacts refuses, or gives no answer in time, web_mail_client
>    sends nothing, and ends with "no address".
> 5. `Q4.63` The mail server's answer decides the rest: sent, not sent, or uncertain when the server
>    took the request and its acknowledgement was lost. An uncertain notice is never sent again.
> 6. `Q4.64` web_mail_client's reply to web_contacts gives the outcome and nothing else.
> 7. `Q4.65` web_mail_client keeps the address nowhere: no trail entry, reply, event or evidence
>    record holds it (Q9.21).
> 8. `Q4.66` web_mail_client refuses any caller but web_contacts with "Not authorized."
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | How does a notice start and end, and what does web_contacts hear back? | Q4.59 to Q4.66 |
> | C4.2 | Which settings may the business change? | Q4.71, Q4.72 |
>
> **From instance 7's `CR_2`.**
>
> `Q4.70` The notice says what its reply does: web_contacts completes the registration once the
> email goes out.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.71` The notice's subject | Welcome to web_contacts |
> | `Q4.72` The notice's text | Thank you for registering with web_contacts. This email confirms your address, and your registration is complete. |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.3 | What do the notice's subject and text say? | Q4.70 to Q4.72 |
>
> **From instance 7's `CR_3`.**
>
> 1. `Q4.73` **The wallet notice.** web_contacts asks web_mail_client for a wallet notice once a
>    person's wallets open. The request holds web_contacts' own reference for the person, and
>    nothing else.
> 2. `Q4.74` The mailbox sends the wallet notice through the same operation as the registration notice:
>    it asks web_contacts for the address at send time, sends once, and keeps the address nowhere. Its
>    reply gives the outcome and nothing else.
> 3. `Q4.75` The mailbox owner chooses the words. The wallet notice's subject is "Your wallets are
>    open", and its text is "web_wallet opened your ETH, BTC and USD wallets. Sign in to see them."
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.4 | How does the wallet notice reach the mailbox, and what does it send? | Q4.73 to Q4.75 |
>
> **Since instance 7.**
>
> `Q4.76` web_mail_client acts once on each notice request, and answers within 600 seconds: notice
> sent, notice not sent, notice uncertain, no address or refused.
>
> ### Q5 · When are two the same?
>
> `Q5.1` The service keeps no record of people, and compares no request with what came before. When
> the same request arrives twice, the service asks the mail server twice. The two answers may
> differ, because the inbox may change between them.
>
> #### Open a message
>
> `Q5.3` Opening a message compares nothing with what came before. When the same request arrives twice,
> the service asks the mail server twice, and shows what it answers each time.
>
> #### Mark a message
>
> `Q5.4` Two requests for the same mark of the same message ask the mail server twice. The first sets
> the mark, and the second changes nothing: S4.
>
> #### Send a message
>
> `Q5.5` Each request to send is its own message. When the same request arrives twice, the service
> sends two messages.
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
> | `Q6.10` Page | Up to 50 messages of the inbox, newest first. Pages count from 1 | Message |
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
> #### Open a message
>
> `Q6.21` **What it keeps.** The service still remembers nothing between requests. Gmail keeps the
> messages and their marks.
>
> `Q6.22` **The activity trail.** Each request to open a message, admitted or refused, adds one
> entry, as a request to list does: its position and time, the intent, the status shown, and the
> event announced. An entry holds no message id, sender, recipient, subject, text or name.
>
> `Q6.23` **What stays private.** No log, record or announcement holds a message's content, sender,
> recipients or subject. The message id appears in no log.
>
> `Q6.24` **Terms.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.25` Mailbox owner | The only actor who may list the inbox and open a message: a person who holds the role `mailbox owner` | Name |
> | `Q6.26` Plain text | The part of a message written without formatting, which the service shows. The service shows no HTML | Message |
>
> #### Mark a message
>
> `Q6.27` **What it keeps.** The service still remembers nothing between requests. Gmail keeps the mark.
>
> `Q6.28` **The activity trail.** Each request to mark a message, admitted or refused, adds one entry,
> as a request to list or open does. An entry holds no message id, mark, sender, subject, text or
> name.
>
> `Q6.29` **Terms.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.30` Mailbox owner | The only actor who may list the inbox, and open or mark a message: a person who holds the role `mailbox owner` | Name |
>
> #### Send a message
>
> `Q6.31` **What it keeps.** The service still remembers nothing between requests. Gmail keeps each sent
> message in the sent folder.
>
> `Q6.32` **The activity trail.** Each request to send a message, admitted or refused, adds one entry,
> as every other request does. An entry holds no address, subject, text or name.
>
> `Q6.33` **What stays private.** No log, record or announcement holds an address, a subject or the
> text of a message the person sends.
>
> `Q6.34` **Terms.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.35` Mailbox owner | The only actor who may list the inbox, and open, mark or send a message: a person who holds the role `mailbox owner` | Name |
> | `Q6.36` Sent folder | The mailbox's folder where Gmail keeps each message the person sends | Inbox |
> | `Q6.37` To | The email addresses a message the person sends goes to, separated by commas | Recipients |
> | `Q6.38` Subject | The line that names what a message is about | Text |
> | `Q6.39` Text | A message's plain text, the body the person writes or reads | Subject |
>
> **From instance 7's `CR_1`.**
>
> `Q6.40` web_mail_client keeps no record of its own for a notice. The mail server keeps the sent notice
> in the mailbox's sent folder, as it keeps every sent message.
>
> `Q6.41` The address reaches only the step that sends the notice. It never appears in the activity
> trail, the reply to web_contacts, an event or an evidence record.
>
> `Q6.42` The reference is an opaque value web_contacts gives. web_mail_client keeps it nowhere either.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.43` Reference | web_contacts' own reference for a person, which it gives web_mail_client alone. Only web_contacts can tell which person it names | The person's email address |
> | `Q6.44` Notice | The message the mailbox sends a person web_contacts registered, on web_contacts' request | A message the mailbox owner sends |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | What does a notice leave behind, and where may the address appear? | Q6.40 to Q6.42 |
> | C6.2 | Which words could a reader take two ways? | Q6.43, Q6.44 |
>
> **Since instance 7.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.45` Wallet notice | The message the mailbox sends a person once their wallets open, on web_contacts' request, in the mailbox owner's words | The notice |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` When the mail server lists a page, the service announces "inbox listed" (D-77). The
> announcement carries no message, page or name. Nobody hears it yet; the activity trail keeps it.
>
> `Q7.6` The business intends five workflows, and this change holds them all: list the inbox, open a
> message, mark it, send one, and send web_contacts' notice.
>
> #### Open a message
>
> `Q7.7` When the mail server shows a message, the service announces "message opened" (D-77). The
> announcement carries no message id, content or name. Nobody hears it yet; the activity trail keeps
> it.
>
> #### Mark a message
>
> `Q7.8` When the mail server sets a mark, the service announces "message marked" (D-77). The
> announcement carries no message id, mark or name. Nobody hears it yet; the activity trail keeps it.
>
> #### Send a message
>
> `Q7.9` When the mail server takes a message, the service announces "message sent" (D-77). The
> announcement carries no address, subject, text or name. Nobody hears it yet; the activity trail
> keeps it. With this change the domain holds every workflow the business intends.
>
> `Q7.10` When the service announces "inbox listed", the event states the fact it reports in one
> sentence: the person read one page of their inbox at the mail server, and nothing changed.
>
> `Q7.11` When the service announces "message opened", the event states the fact it reports in one
> sentence: the person opened one message at the mail server.
>
> `Q7.12` When the service announces "message marked", the event states the fact it reports in one
> sentence: the person changed the read or flagged mark of one message at the mail server.
>
> `Q7.13` When the service announces "message sent", the event states the fact it reports in one
> sentence: the person sent a message from their mailbox, through the mail server.
>
> **From instance 7's `CR_1`.**
>
> `Q7.14` A sent notice announces "notice sent", which carries nothing. web_contacts hears the
> reply, and moves the person on from awaiting notice.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Who hears about a notice? | Q7.14 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | Kind | Name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_LIST_INBOX` |
> | `Q8.3` Event | "inbox listed" |
> | `Q8.4` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.5` Public name | `web_mail_client.list_inbox` |
>
> #### Open a message
>
> | Kind | Name |
> | --- | --- |
> | `Q8.6` Workflow | `DBWF_OPEN_MESSAGE` |
> | `Q8.8` Event | "message opened" |
> | `Q8.9` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.10` Public name | `web_mail_client.open_message` |
>
> #### Mark a message
>
> | Kind | Name |
> | --- | --- |
> | `Q8.11` Workflow | `DBWF_MARK_MESSAGE` |
> | `Q8.13` Event | "message marked" |
> | `Q8.14` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.15` Public name | `web_mail_client.mark_message` |
>
> #### Send a message
>
> | Kind | Name |
> | --- | --- |
> | `Q8.16` Workflow | `DBWF_SEND_MESSAGE` |
> | `Q8.18` Event | "message sent" |
> | `Q8.19` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.20` Public name | `web_mail_client.send_message` |
>
> **From instance 7's `CR_1`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.21` Workflow | `DBWF_SEND_NOTICE` |
> | `Q8.22` Event | "notice sent" |
> | `Q8.23` Public name | `web_mail_client.send_notice` |
> | `Q8.24` Actor | `DBAC_WEB_CONTACTS` |
> | `Q8.25` Service | `notice`, which web_mail_client serves |
> | `Q8.26` Service | `address`, which web_contacts serves, and web_mail_client asks |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflow, event, actor, public name and services? | Q8.21 to Q8.26 |
>
> **From instance 7's `CR_3`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.27` Service | `wallet notice`, which web_mail_client serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.2 | What does the business call the new service? | Q8.27 |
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
> **From instance 7's `CR_1`.**
>
> `Q9.9` **Out of scope, in instance 7's `CR_1`:**
>
> - `Q9.12` The `web` federation's manifest, which its steward writes. Q2.6 accepts the federation.
>
> `Q9.13` web_contacts' address service answers `address given`, with the field `current email`;
> `refused, notice not pending`; or `refused`. web_contacts' `CR_0` states the same answers.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_1 leave out, and what waits on a decision? | Q9.9, Q9.12, Q9.13, Q9.21 |
>
> **From instance 7's `CR_2`.**
>
> `Q9.17` **Out of scope, in instance 7's `CR_2`:** as in Q9.23 and Q9.24.
>
> `Q9.21` **Not decided yet:** nothing. The platform's door to the mail server keeps only a digest
> of each send in its intents and receipts log, and never the address (D131).
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.2 | What does CR_2 leave out, and what did it settle? | Q9.21 |
>
> **From instance 7's `CR_3`.**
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
> | C9.3 | What does CR_3 leave out, and what did the owner decide? | Q9.22 to Q9.25 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` Every example runs against a stand-in mail server on the person's machine, so none needs the
> network. The inbox below holds two messages: Ann's "Lunch on Friday", dated Mon 2 Mar 2026 10:00,
> read; and Bob's "The report", dated Tue 3 Mar 2026 09:30, unread, with an attachment.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.2` The inbox above | Page left out | S2. Bob's "The report" first, unread, with an attachment; then Ann's "Lunch on Friday", read. No older messages. "inbox listed" is announced, and the activity trail gains one entry: the time, S2 and the announcement. No mark changes | This change |
> | `Q10.3` An empty inbox | Page left out | S2. The inbox is empty | This change |
> | `Q10.4` The inbox above | Page `2` | S1: "No such page." The mail server has one page only | This change |
> | `Q10.5` An empty inbox | Page `two` | S1: "No such page." A page is a whole number from 1 | This change |
> | `Q10.6` An empty inbox | Page `0` | S1: "No such page." | This change |
> | `Q10.7` The inbox above | Page ` 1 ` | S2, as for page left out: spaces at either end are removed | This change |
> | `Q10.8` The mail server refuses the app password | Page left out | S3: "The mailbox refused the password." | This change |
> | `Q10.9` The mail server is closed | Page left out | S4: "The mail server did not answer." | This change |
> | `Q10.10` The inbox above | A person without the role, page left out | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |
>
> #### Open a message
>
> `Q10.11` Every example runs against a stand-in mail server on the person's machine, with the inbox
> above: Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with
> an attachment.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.12` The inbox above | Message `2` | S2. Bob's "The report", from Bob, to owner@example.org, dated Tue 3 Mar 2026 09:30, with the text "Attached." and an attachment. It stays unread. "message opened" is announced, and the activity trail gains one entry: the time, S2 and the announcement | This change |
> | `Q10.13` The inbox above | Message `7` | S1: "No such message." The inbox holds two messages | This change |
> | `Q10.14` The inbox above | Message `two` | S1: "No such message." A message id is a whole number from 1, checked before the service reaches the mail server | This change |
> | `Q10.15` The inbox above | Message `01` | S1: "No such message." A message id does not begin with 0 | This change |
> | `Q10.16` The mail server refuses the app password | Message `1` | S3: "The mailbox refused the password." | This change |
> | `Q10.17` The mail server is closed | Message `1` | S4: "The mail server did not answer." | This change |
> | `Q10.18` The inbox above | A person without the role, message `1` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |
>
> #### Mark a message
>
> `Q10.19` Every example runs against a stand-in mail server on the person's machine, with the inbox
> above: Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with
> an attachment.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.20` The inbox above | Message `2`, mark `read` | S3: "Message marked." Bob's message is read. "message marked" is announced, and the activity trail gains one entry: the time, S3 and the announcement | This change |
> | `Q10.21` The inbox above | Message `1`, mark `read` | S4: "No change: the message already has that mark." | This change |
> | `Q10.22` The inbox above | Message `2`, mark `flagged` | S3: "Message marked." Bob's message is flagged, and stays unread | This change |
> | `Q10.23` The inbox above | Message `1`, mark `unread` | S3: "Message marked." Ann's message is unread | This change |
> | `Q10.24` The inbox above | Message `7`, mark `read` | S5: "The mark was not set." The inbox holds two messages | This change |
> | `Q10.25` The inbox above | Message `two`, mark `read` | S1: "No such message." The service does not reach the mail server | This change |
> | `Q10.26` The inbox above | Message `1`, mark `starred` | S2: "Choose read, unread, flagged or unflagged." | This change |
> | `Q10.27` The mail server refuses the app password | Message `1`, mark `read` | S5: "The mark was not set." | This change |
> | `Q10.28` The mail server is closed | Message `1`, mark `read` | S5: "The mark was not set." | This change |
> | `Q10.29` The inbox above | A person without the role, message `1`, mark `read` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |
>
> #### Send a message
>
> `Q10.30` Every example runs against a stand-in mail server on the person's machine, with an empty
> inbox and an empty sent folder.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.31` An empty mailbox | To `friend@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message. "message sent" is announced, and the activity trail gains one entry: the time, S2 and the announcement | This change |
> | `Q10.32` An empty mailbox | To `friend@example.org, other@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message, to both | This change |
> | `Q10.33` An empty mailbox | To `friend@example.org`, subject and text left out | S2: "Message sent." A message with no subject and no text | This change |
> | `Q10.34` An empty mailbox | To `nobody`, subject `Hello` | S1: "Enter at least one email address." The service does not reach the mail server | This change |
> | `Q10.35` An empty mailbox | To left out, subject `Hello` | S1: "Enter at least one email address." | This change |
> | `Q10.36` The mail server refuses the app password | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." | This change |
> | `Q10.37` The mail server is closed | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." | This change |
> | `Q10.38` An empty mailbox | A person without the role, to `friend@example.org` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |
>
> **From instance 7's `CR_1`.**
>
> `Q10.39` The examples use the reference `9e1c47b2`, which web_contacts gives for Bachi Peachy from
> the cast. No example names a person to web_mail_client.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.40` web_contacts gives no address | web_contacts asks for a notice to `9e1c47b2` | No address; nothing is sent | This change |
> | `Q10.41` An empty inbox | The mailbox owner asks for a notice to `9e1c47b2` | Refused: "Not authorized." | This change |
> | `Q10.42` web_contacts gives `bachi.peachy@omnibachi.org` for `9e1c47b2` | web_contacts asks for a notice to `9e1c47b2` | The notice is sent; the reply says notice sent, and holds no address | The pair's federation |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which success and refusals show the notice, with real values? | Q10.39 to Q10.42 |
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
>
> **Where each answer came from.** This statement joins `CR_0`, `CR_1`, `CR_2` and `CR_3` of
> instance 7. Events have plain names here, people have the addresses of today's cast, and the
> federation is called `web`.
>
> | Instance 7 | Its answers | Here | What later decisions changed |
> | --- | --- | --- | --- |
> | `CR_0` | Q1.1, Q2.1 to Q2.3, Q3.2, Q3.3, Q4.1, Q4.5, Q4.6, Q4.9 to Q4.18, Q4.21, Q4.22, Q4.25 to Q4.30, Q4.33 to Q4.35, Q4.38 to Q4.45, Q4.48 to Q4.51, Q4.54 to Q4.58, Q5.1, Q5.3 to Q5.5, Q6.1 to Q6.5, Q6.7 to Q6.16, Q6.19 to Q6.24, Q6.26 to Q6.29, Q6.31 to Q6.34, Q6.36 to Q6.39, Q7.1, Q7.7 to Q7.13, Q8.1, Q8.3 to Q8.6, Q8.8 to Q8.11, Q8.13 to Q8.16, Q8.18 to Q8.20, Q9.1 to Q9.6, Q9.8, Q10.1 to Q10.9, Q10.11 to Q10.17, Q10.19 to Q10.28, Q10.30 to Q10.37, Q11.3 | The same number | Nothing |
> | `CR_0` | Q3.1, Q3.4 to Q3.6, Q4.2 to Q4.4, Q4.7, Q4.8, Q4.19, Q4.20, Q4.23, Q4.24, Q4.31, Q4.32, Q4.36, Q4.37, Q4.46, Q4.47, Q4.52, Q4.53, Q6.6, Q6.17, Q6.18, Q6.25, Q6.30, Q6.35, Q10.10, Q10.18, Q10.29, Q10.38, Q11.1 | The same number | The mailbox owner is a role, and signs in by a mailed link |
> | `CR_0` | Q7.6, Q11.2 | The same number | The notice is the fifth workflow |
> | `CR_0` | Q2.4 | Q2.5 | web_mail_client claimed an authority of its own |
> | `CR_0` | Q5.2 | Q3.1 | No name is typed any more. The role decides |
> | `CR_0` | Q8.2, Q8.7, Q8.12, Q8.17 | Gone | RI-2 no longer has the kind `intent` |
> | `CR_0` | Q9.7 | Q4.59 | Done: the notice |
> | `CR_1` | Q2.2 | Q2.6 | Nothing |
> | `CR_1` | Q3.1 | Q3.7 | Nothing |
> | `CR_1` | Q4.1, Q4.2, Q4.4 to Q4.6, Q4.8 | Q4.59, Q4.60, Q4.62 to Q4.64, Q4.66 | Nothing |
> | `CR_1` | Q6.1 to Q6.5 | Q6.40 to Q6.44 | Nothing |
> | `CR_1` | Q7.1 | Q7.14 | Nothing |
> | `CR_1` | Q8.1 to Q8.6 | Q8.21 to Q8.26 | Nothing |
> | `CR_1` | Q9.1, Q9.4 | Q9.9, Q9.12 | Nothing |
> | `CR_1` | Q10.1 to Q10.4 | Q10.39 to Q10.42 | Nothing |
> | `CR_1` | Q2.1 | Q2.5 | Keeps the last sentence of CR_0's Q2.4 |
> | `CR_1` | Q3.2 | Q3.8 | The platform knows a member by its key |
> | `CR_1` | Q4.3 | Q4.61 | CR_2 gave the notice its words |
> | `CR_1` | Q9.5 | Q9.13 | web_contacts' mail path is now in its `CR_0` |
> | `CR_1` | Q4.7 | Q4.65 | The reference follows the answer |
> | `CR_1` | Q4.9 to Q4.11 | Q4.71, Q4.72 | CR_2 gave the notice its words |
> | `CR_1` | Q9.2 | Q4.73 | Done: the wallet notice |
> | `CR_1` | Q9.3 | Q9.23 | CR_3 says it last |
> | `CR_1` | Q9.6 to Q9.8 | Q4.70, Q9.21 | CR_2 settled both questions |
> | `CR_1` | Q11.1 | Gone | It only said that CR_0 stays as it is |
> | `CR_2` | Q4.1 to Q4.3 | Q4.70 to Q4.72 | Nothing |
> | `CR_2` | Q9.5 | Q9.21 | The old question is gone, and its answer stays |
> | `CR_2` | Q9.1 | Q9.17 | CR_3 says it last |
> | `CR_2` | Q9.2 | Q4.73 | Done: the wallet notice |
> | `CR_2` | Q9.3 | Q9.23 | CR_3 says it last |
> | `CR_2` | Q9.4 | Q9.24 | CR_3 says it last |
> | `CR_3` | Q2.1 | Q2.7 | Nothing |
> | `CR_3` | Q4.1 to Q4.3 | Q4.73 to Q4.75 | Nothing |
> | `CR_3` | Q8.1 | Q8.27 | Nothing |
> | `CR_3` | Q9.1 to Q9.4 | Q9.22 to Q9.25 | Nothing |
>
> Decisions after instance 7 added Q4.76, Q6.45.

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
