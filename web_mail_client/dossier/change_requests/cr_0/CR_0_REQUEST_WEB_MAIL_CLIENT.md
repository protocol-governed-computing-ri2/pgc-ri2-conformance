# CR_0 Problem Statement · `web_mail_client`

> The forward-deployed business analyst answers these questions, in consultation with the business
> staff as required.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_mail_client` | `CR_0`: the owner's Gmail inbox: list it, open a message, mark it and send one | `DBWF_LIST_INBOX`, `DBWF_OPEN_MESSAGE`, `DBWF_MARK_MESSAGE`, `DBWF_SEND_MESSAGE` | The worker, from the earlier web_mail_client | Owner |

---

## Q1 · What is the domain name?

`Q1.1` `web_mail_client`. The name says the domain is a client of a mail server. A later domain,
`web_mail_server`, may serve its own mailboxes, such as accounts at omnibachi.org.

```yaml
DN-1:
  kind: domain
  title: What is the domain, and is it new?
  from:
    - Q1.1
  feeds:
    - P-1
  label: decision
  since: CR_0
  value:
    change: new
    name: web_mail_client
```

## Q2 · What is the domain for?

`Q2.1` One person reads and sends mail from their own Gmail account, through a small web page on their own
machine. The mailbox stays at Gmail: the service only reaches it, through the mail server.

`Q2.2` A service that reaches a mailbox could read messages, change their marks and send mail in the
person's name. The person must trust it to act only as asked. So the service governs every request
it serves, and records its decision and the mail server's answer. The mail server decides what is in
the mailbox: the service never shows a stored copy as the mailbox.

`Q2.3` The person lists their inbox first. Every other workflow needs the list:
a person opens or marks a message by its id, and only the list shows the ids (D-79).

`Q2.4` `web_mail_client` claims no authority of its own: the platform's domain authority governs it, and none of
its rules overrides a platform rule. It reads no other domain.

```yaml
DN-4:
  kind: authority_claim
  title: Is the domain an authority, or a concern of one?
  from:
    - Q2.4
  feeds:
    - B-2
  label: decision
  since: CR_0
  value:
    concern:
      of: platform::PPAU_DOMAINS
```

```yaml
DN-5:
  kind: depends_on
  title: Which other domains does it read?
  from:
    - Q2.4
  feeds:
    - B-3
  label: decision
  since: CR_0
  value: []
```

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` Mailbox owner, `DBAC_MAILBOX_OWNER` | Sets up the mailbox once, at first start, and lists the inbox. They declare their name in the page's name field, and the service takes it on trust | List the inbox under any other name |
| `Q3.2` Gmail, the mail server | Keeps the messages and their marks, checks the app password, and answers each request | Receive a request the service has not admitted |
| `Q3.3` Support staff | Read the activity trail and the platform's debug log | See a message's sender, subject, text or the app password |

### Open a message

`Q3.4` None new. The mailbox owner opens a message, under the same name check as listing, and Gmail
answers.

### Mark a message

`Q3.5` None new. The mailbox owner marks a message, under the same name check as listing, and Gmail
keeps the mark.

### Send a message

`Q3.6` None new. The mailbox owner sends a message, under the same name check as listing, and Gmail
delivers it and keeps a copy in the sent folder.

```yaml
AC-1:
  kind: actor
  title: The mailbox owner
  from:
    - Q3.1
    - Q4.8
    - Q5.2
  feeds:
    - B-4
  label: decision
  since: CR_0
  value:
    actor: mailbox owner
    sample_name: mailbox owner
    identified_by: the name a person declares in the page's name field, taken on trust. The service runs on this machine only
```

```yaml
WF-2:
  kind: workflow
  title: Open a message
  from:
    - Q3.4
    - Q4.18
    - Q4.19
    - Q4.20
    - Q4.22
    - Q4.23
    - Q4.24
    - Q4.25
    - Q4.26
    - Q4.27
    - Q4.28
    - Q4.29
    - Q5.3
    - Q7.7
    - Q8.6
    - Q8.7
    - Q8.10
  feeds:
    - O-1
    - B-5
    - B-6
    - P-3
  label: decision
  since: CR_0
  value:
    operation: open message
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
    authorization:
      actors:
        - mailbox owner
      when: actor.name == 'mailbox owner'
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before the service reaches the mailbox
      reason: only the mailbox owner reads the mailbox
    public:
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
    interface:
      through: a web page on this machine
      enters:
        name: required, declared and taken on trust
        message: the id of the message to open, from the inbox list
      sees: one message's sender, recipients, subject, date and plain text, and its read, flagged and attachment marks
      updates: nothing
      messages:
        - Not authorized.
        - No such message.
        - The mailbox refused the password.
        - The mail server did not answer.
    type: simple
    trigger:
      intent: open message
    announces:
      - EV-2
    statuses:
      S0: the authorization
      S1:
        - RU-2
        - no such message
      S2: message opened
      S3: the mailbox refused the password
      S4: the mail server did not answer
    saved_together:
      - the activity trail entry
    sisters: []
```

```yaml
WF-3:
  kind: workflow
  title: Mark a message
  from:
    - Q3.5
    - Q4.30
    - Q4.31
    - Q4.32
    - Q4.35
    - Q4.36
    - Q4.37
    - Q4.38
    - Q4.39
    - Q4.40
    - Q4.41
    - Q4.42
    - Q4.43
    - Q4.44
    - Q5.4
    - Q7.8
    - Q8.11
    - Q8.12
    - Q8.15
  feeds:
    - O-1
    - B-5
    - B-6
    - P-3
  label: decision
  since: CR_0
  value:
    operation: mark message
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
    authorization:
      actors:
        - mailbox owner
      when: actor.name == 'mailbox owner'
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before the service reaches the mailbox
      reason: only the mailbox owner changes the mailbox
    public:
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
    interface:
      through: a web page on this machine
      enters:
        name: required, declared and taken on trust
        message: the id of the message to mark, from the message page
        mark: read, unread, flagged or unflagged
      sees: whether the mark was set
      updates: one read or flagged mark of one message, at Gmail
      messages:
        - Not authorized.
        - No such message.
        - Choose read, unread, flagged or unflagged.
        - "No change: the message already has that mark."
        - The mark was not set.
        - The mail server's answer does not say whether it took the request.
    type: simple
    trigger:
      intent: mark message
    announces:
      - EV-3
    statuses:
      S0: the authorization
      S1:
        - RU-3
      S2:
        - RU-4
      S3: message marked
      S4: no change
      S5: not marked
      S6: outcome unknown
    saved_together:
      - the activity trail entry
    sisters: []
```

```yaml
WF-4:
  kind: workflow
  title: Send a message
  from:
    - Q3.6
    - Q4.45
    - Q4.46
    - Q4.47
    - Q4.49
    - Q4.50
    - Q4.51
    - Q4.52
    - Q4.53
    - Q4.54
    - Q4.55
    - Q4.56
    - Q4.57
    - Q4.58
    - Q5.5
    - Q7.9
    - Q8.16
    - Q8.17
    - Q8.20
  feeds:
    - O-1
    - B-5
    - B-6
    - P-3
  label: decision
  since: CR_0
  value:
    operation: send message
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
    authorization:
      actors:
        - mailbox owner
      when: actor.name == 'mailbox owner'
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before the service reaches the mailbox
      reason: only the mailbox owner sends from the mailbox
    public:
      public_name: web_mail_client.send_message
      result_classes:
        message sent: accepted
        not sent: refused
        outcome unknown: unavailable
        refused: refused
      says:
        not sent: The message was not sent.
        outcome unknown: The mail server's answer does not say whether it took the request.
    interface:
      through: a web page on this machine
      enters:
        name: required, declared and taken on trust
        to: one or more email addresses, separated by commas
        subject: the subject, which may be left out
        text: the message's plain text, which may be left out
      sees: whether the message was sent
      updates: one sent message, at Gmail
      messages:
        - Not authorized.
        - Enter at least one email address.
        - The message was not sent.
        - The mail server's answer does not say whether it took the request.
    type: simple
    trigger:
      intent: send message
    announces:
      - EV-4
    statuses:
      S0: the authorization
      S1:
        - RU-5
      S2: message sent
      S3: not sent
      S4: outcome unknown
    saved_together:
      - the activity trail entry
    sisters: []
```

## Q4 · How does the interaction start and end?

1. `Q4.1` At first start, the page asks for the person's name, Gmail address and Gmail app password, and
   the platform writes them to the mailbox's secrets file. Every later start opens the inbox page.
   Gmail lets the service in through IMAP with an app password: the person turns on 2-Step
   Verification, creates an app password, and checks that IMAP is on.
2. `Q4.2` The person opens the inbox page. It shows a name field and a page field.
3. `Q4.3` The person types their name and, if they like, a page, and asks for the inbox.
4. `Q4.4` The service checks the name first, then the page, before it reaches the mail server.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.5` Page | No | The page is 1. An entry of spaces only counts as left out | Once spaces at either end are removed, it is plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, `1.5` and `01` are not valid |

5. `Q4.6` The service asks the mail server for the page: 50 messages, newest first. It waits at most 30
   seconds for the answer.
6. `Q4.7` The service shows one status. The name check comes first, then the page, then the mail server's
   answer.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.8` S0 | The name is not exactly `mailbox owner` | "Not authorized." |
   | `Q4.9` S1 | The page is not valid, or the inbox has no such page | "No such page." |
   | `Q4.10` S2 | The mail server lists the page | The page's messages, newest first, each with its sender, subject, date, and its unread, flagged and attachment marks; and whether older messages exist. An empty inbox is listed as empty |
   | `Q4.11` S3 | The mail server refuses the app password | "The mailbox refused the password." |
   | `Q4.12` S4 | The mail server cannot be reached, or does not answer within 30 seconds | "The mail server did not answer." |

7. `Q4.13` The interaction ends when the service shows the status. Listing changes no mark at Gmail.

`Q4.14` The service keeps the page as a whole number, after it removes the spaces at either end: ` 2 ` is
page 2.

`Q4.15` **Values.** The business may change these values without changing the rules above.

| Value | Current setting |
| --- | --- |
| `Q4.16` Messages to a page | 50 |
| `Q4.17` Longest wait for the mail server | 30 seconds |

### Open a message

1. `Q4.18` The person lists the inbox and chooses a message. The list links each message
   by its message id.
2. `Q4.19` The person asks to open the message. The request carries their name and the message id.
3. `Q4.20` The service checks the name first, then the message id, before it reaches the mail server.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.21` Message id | Yes | S1, "No such message." | Plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, ` 1 ` and `01` are not valid |

4. `Q4.22` The service asks the mail server for the message. It waits at most 30 seconds for the answer,
   as it does for a list.
5. `Q4.23` The service shows one status. The name check comes first, then the message id, then the mail
   server's answer.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.24` S0 | The name is not exactly `mailbox owner` | "Not authorized." |
   | `Q4.25` S1 | The message id is not valid, or the inbox has no such message | "No such message." |
   | `Q4.26` S2 | The mail server shows the message | Its sender, recipients, subject, date and plain text, and its read, flagged and attachment marks. A message with no plain text says so |
   | `Q4.27` S3 | The mail server refuses the app password | "The mailbox refused the password." |
   | `Q4.28` S4 | The mail server cannot be reached, or does not answer within 30 seconds | "The mail server did not answer." |

6. `Q4.29` The interaction ends when the service shows the status. Opening a message changes no mark at
   Gmail: an unread message stays unread.

### Mark a message

1. `Q4.30` The person opens a message, as above. The message page offers each mark the message does
   not have yet: read or unread, and flagged or unflagged.
2. `Q4.31` The person chooses a mark. The request carries their name, the message id and the mark.
3. `Q4.32` The service checks the name first, then the message id, then the mark, before it reaches the
   mail server.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.33` Message id | Yes | S1, "No such message." | Plain digits that do not begin with 0, as for opening |
   | `Q4.34` Mark | Yes | S2, "Choose read, unread, flagged or unflagged." | Exactly `read`, `unread`, `flagged` or `unflagged` |

4. `Q4.35` The service asks the mail server to set the mark. It waits at most 30 seconds for the answer.
5. `Q4.36` The service shows one status. The name check comes first, then the message id, then the mark,
   then the mail server's answer.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.37` S0 | The name is not exactly `mailbox owner` | "Not authorized." |
   | `Q4.38` S1 | The message id is not valid | "No such message." |
   | `Q4.39` S2 | The mark is not one of the four | "Choose read, unread, flagged or unflagged." |
   | `Q4.40` S3 | The mail server sets the mark | "Message marked." |
   | `Q4.41` S4 | The message already has the mark | "No change: the message already has that mark." |
   | `Q4.42` S5 | The mail server does not set the mark: the inbox has no such message, it refuses the app password, or it cannot be reached | "The mark was not set." |
   | `Q4.43` S6 | The mail server's answer does not say whether it set the mark | "The mail server's answer does not say whether it took the request." |

6. `Q4.44` The interaction ends when the service shows the status. A mark changes only that one mark of
   that one message.

### Send a message

1. `Q4.45` The inbox page offers a form to send a message: to, subject and text.
2. `Q4.46` The person fills in the form and sends it. The request carries their name, the addresses,
   the subject and the text.
3. `Q4.47` The service checks the name first, then the addresses, before it reaches the mail server.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.48` To | Yes | S1, "Enter at least one email address." | It starts with an email address, after any spaces. Several addresses are separated by commas |
   | `Q4.49` Subject | No | The message has no subject | Any text |
   | `Q4.50` Text | No | The message has no text | Any plain text |

4. `Q4.51` The service asks the mail server to send the message, in plain text, from the Gmail address
   in the secrets file, under the name the secrets file holds. It waits at most 30 seconds for the
   answer.
5. `Q4.52` The service shows one status. The name check comes first, then the addresses, then the mail
   server's answer.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.53` S0 | The name is not exactly `mailbox owner` | "Not authorized." |
   | `Q4.54` S1 | To does not start with an email address | "Enter at least one email address." |
   | `Q4.55` S2 | The mail server takes the message | "Message sent." |
   | `Q4.56` S3 | The mail server does not take the message: it refuses the app password, or it cannot be reached | "The message was not sent." |
   | `Q4.57` S4 | The mail server's answer does not say whether it took the message | "The mail server's answer does not say whether it took the request." |

6. `Q4.58` The interaction ends when the service shows the status. A sent message lands in the
   mailbox's sent folder, and the inbox stays as it was.

```yaml
BD-1:
  kind: binding
  title: Where each capability runs
  from:
    - Q4.6
    - Q6.1
  feeds:
    - M-1
  label: platform constraint
  since: CR_0
  value:
    - capability: list inbox
      place: mailbox
```

```yaml
BD-2:
  kind: binding
  title: Where opening a message runs
  from:
    - Q4.22
    - Q6.21
  feeds:
    - M-1
  label: platform constraint
  since: CR_0
  value:
    - capability: open message
      place: mailbox
```

```yaml
BD-3:
  kind: binding
  title: Where marking a message runs
  from:
    - Q4.35
    - Q6.27
  feeds:
    - M-1
  label: platform constraint
  since: CR_0
  value:
    - capability: mark message
      place: mailbox
```

```yaml
BD-4:
  kind: binding
  title: Where sending a message runs
  from:
    - Q4.51
    - Q6.31
  feeds:
    - M-1
  label: platform constraint
  since: CR_0
  value:
    - capability: send message
      place: mailbox
```

```yaml
OS-1:
  kind: outside
  title: The mail server
  from:
    - Q4.6
    - Q4.9
    - Q4.10
    - Q4.11
    - Q4.12
    - Q5.1
  feeds:
    - C-6
  label: decision
  since: CR_0
  value:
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
```

```yaml
OS-2:
  kind: outside
  title: The mail server opens a message
  from:
    - Q4.22
    - Q4.25
    - Q4.26
    - Q4.27
    - Q4.28
    - Q5.3
  feeds:
    - C-6
  label: decision
  since: CR_0
  value:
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
```

```yaml
OS-3:
  kind: outside
  title: The mail server sets a mark
  from:
    - Q4.35
    - Q4.40
    - Q4.41
    - Q4.42
    - Q4.43
  feeds:
    - C-6
  label: decision
  since: CR_0
  value:
    - operation: mark message
      reaches: a mail server
      asks: mark
      answers:
        mutated: message marked
        unchanged: no change
        not_mutated: not marked
        unknown: outcome unknown
      gives: {}
```

```yaml
OS-4:
  kind: outside
  title: The mail server sends a message
  from:
    - Q4.51
    - Q4.55
    - Q4.56
    - Q4.57
  feeds:
    - C-6
  label: decision
  since: CR_0
  value:
    - operation: send message
      reaches: a mail server
      asks: send
      answers:
        mutated: message sent
        not_mutated: not sent
        unknown: outcome unknown
      gives: {}
```

```yaml
RU-1:
  kind: rule
  title: The page is left out, or a whole number from 1
  from:
    - Q4.5
    - Q4.9
    - Q4.14
  feeds:
    - O-2
  label: decision
  since: CR_0
  value:
    applies_to: list inbox
    holds: page.matches('^ *$') || page.matches('^ *[1-9][0-9]* *$')
    refuses_with: No such page.
```

```yaml
RU-2:
  kind: rule
  title: The message id is a whole number from 1
  from:
    - Q4.21
    - Q4.25
  feeds:
    - O-2
  label: accepted default
  since: CR_0
  value:
    applies_to: open message
    holds: message.matches('^[1-9][0-9]*$')
    refuses_with: No such message.
```

```yaml
RU-3:
  kind: rule
  title: The message id to mark is a whole number from 1
  from:
    - Q4.33
    - Q4.38
  feeds:
    - O-2
  label: accepted default
  since: CR_0
  value:
    applies_to: mark message
    holds: message.matches('^[1-9][0-9]*$')
    refuses_with: No such message.
```

```yaml
RU-4:
  kind: rule
  title: The mark is one of the four the mailbox keeps
  from:
    - Q4.34
    - Q4.39
  feeds:
    - O-2
  label: decision
  since: CR_0
  value:
    applies_to: mark message
    holds: mark == 'read' || mark == 'unread' || mark == 'flagged' || mark == 'unflagged'
    refuses_with: Choose read, unread, flagged or unflagged.
```

```yaml
RU-5:
  kind: rule
  title: The message goes to at least one email address
  from:
    - Q4.48
    - Q4.54
  feeds:
    - O-2
  label: decision
  since: CR_0
  value:
    applies_to: send message
    holds: to.matches('^ *[^@ ,]+@[^@ ,]+')
    refuses_with: Enter at least one email address.
```

```yaml
VL-1:
  kind: values
  title: Settings
  from:
    - Q4.15
    - Q4.16
    - Q4.17
  feeds: []
  label: decision
  since: CR_0
  value:
    messages to a page: "50"
    longest wait for the mail server: 30 seconds
```

```yaml
WF-1:
  kind: workflow
  title: List the inbox
  from:
    - Q4.1
    - Q4.2
    - Q4.3
    - Q4.4
    - Q4.5
    - Q4.6
    - Q4.7
    - Q4.8
    - Q4.9
    - Q4.10
    - Q4.11
    - Q4.12
    - Q4.13
    - Q7.1
    - Q8.1
    - Q8.2
    - Q8.5
  feeds:
    - O-1
    - B-5
    - B-6
    - P-3
  label: decision
  since: CR_0
  value:
    operation: list inbox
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
    authorization:
      actors:
        - mailbox owner
      when: actor.name == 'mailbox owner'
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before the service reaches the mailbox
      reason: only the mailbox owner reads the mailbox
    public:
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
    interface:
      through: a web page on this machine
      enters:
        name: required, declared and taken on trust
        page: which page of the inbox to show, 1 when left empty
      sees: the inbox, 50 messages to a page, newest first, each with its sender, subject, date and its unread, flagged and attachment marks, and whether older messages exist
      updates: nothing
      messages:
        - Not authorized.
        - No such page.
        - The mailbox refused the password.
        - The mail server did not answer.
    type: simple
    trigger:
      intent: list inbox
    announces:
      - EV-1
    statuses:
      S0: the authorization
      S1:
        - RU-1
        - no such page
      S2: inbox listed
      S3: the mailbox refused the password
      S4: the mail server did not answer
    saved_together:
      - the activity trail entry
    sisters: []
```

## Q5 · When are two the same?

`Q5.1` The service keeps no record of people, and compares no request with what came before. When the same
request arrives twice, the service asks the mail server twice. The two answers may differ, because
the inbox may change between them.

`Q5.2` The name matches only when it is exactly `mailbox owner`.

### Open a message

`Q5.3` Opening a message compares nothing with what came before. When the same request arrives twice,
the service asks the mail server twice, and shows what it answers each time.

### Mark a message

`Q5.4` Two requests for the same mark of the same message ask the mail server twice. The first sets
the mark, and the second changes nothing: S4.

### Send a message

`Q5.5` Each request to send is its own message. When the same request arrives twice, the service
sends two messages.

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **What it keeps.** The service remembers nothing between requests. Gmail keeps the messages,
folders and marks.

`Q6.2` **The secrets file.** The first-start page writes the person's name, Gmail address and app password
once, to a file only its owner may read, on the person's machine. Only the platform reads it, to
reach the mailbox. No snapshot, ledger, request or record holds its values. Deleting it sets the
service back to first start.

`Q6.3` **The execution records** hold identifiers and outcomes, never content: no sender, subject, address,
text or password. A request's entries appear only as their digests.

`Q6.4` **The debug log.** The platform keeps a debug log for troubleshooting: a line with a timestamp when
each run starts, naming the public operation, and one when it ends, with its outcome. The log holds
no inputs, results or names.

`Q6.5` **The activity trail.** The service keeps an activity trail, as every domain does (D-19). Each
request, admitted or refused, adds one entry: its position and time, the intent, the status shown,
and the event announced. An entry holds no page, message, sender, subject or name. Support staff
review the trail, and nobody changes or removes an entry.

`Q6.6` **What stays private.** No log, record or announcement holds a message's content, an address or
the app password. The name a person declares appears in no log, and in no result.

`Q6.7` **Terms.**

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.8` Mailbox | The one Gmail account the person already has. It stays at Gmail | Inbox |
| `Q6.9` Inbox | The mailbox's inbox folder, the only folder the service reads | Mailbox |
| `Q6.10` Page | Up to 50 messages of the inbox, newest first. Pages count from 1 | Message |
| `Q6.11` Message | One message of the inbox, named by its id | Message id |
| `Q6.12` Message id | The number the inbox gives a message, which the list shows and later workflows use to open or mark it | Page |
| `Q6.13` Mark | Whether a message is unread, flagged or carries an attachment, as Gmail keeps it | Status |
| `Q6.14` Mail server | Gmail's server, which the service reaches through IMAP | Mailbox |
| `Q6.15` App password | The password Gmail issues for one application, kept only in the secrets file | Secrets file |
| `Q6.16` Secrets file | The file on the person's machine that holds their name, Gmail address and app password | Execution record |
| `Q6.17` Mailbox owner | The only actor who may list the inbox: a person who types exactly `mailbox owner` in the page's name field | Name |
| `Q6.18` Name | The name a person declares in the page's name field | Mailbox owner |
| `Q6.19` Debug log | The platform's timestamped log of each run's start and end, for troubleshooting | Activity trail |
| `Q6.20` Activity trail | The list of every request, admitted or refused, in order, with its time, status and event. It holds no page, content or name | Debug log |

### Open a message

`Q6.21` **What it keeps.** The service still remembers nothing between requests. Gmail keeps the
messages and their marks.

`Q6.22` **The activity trail.** Each request to open a message, admitted or refused, adds one entry, as
a request to list does: its position and time, the intent, the status shown, and the event
announced. An entry holds no message id, sender, recipient, subject, text or name.

`Q6.23` **What stays private.** No log, record or announcement holds a message's content, sender,
recipients or subject. The message id appears in no log.

`Q6.24` **Terms.**

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.25` Mailbox owner | The only actor who may list the inbox and open a message: a person who types exactly `mailbox owner` in the page's name field | Name |
| `Q6.26` Plain text | The part of a message written without formatting, which the service shows. The service shows no HTML | Message |

### Mark a message

`Q6.27` **What it keeps.** The service still remembers nothing between requests. Gmail keeps the mark.

`Q6.28` **The activity trail.** Each request to mark a message, admitted or refused, adds one entry,
as a request to list or open does. An entry holds no message id, mark, sender, subject, text or
name.

`Q6.29` **Terms.**

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.30` Mailbox owner | The only actor who may list the inbox, and open or mark a message: a person who types exactly `mailbox owner` in the page's name field | Name |

### Send a message

`Q6.31` **What it keeps.** The service still remembers nothing between requests. Gmail keeps each sent
message in the sent folder.

`Q6.32` **The activity trail.** Each request to send a message, admitted or refused, adds one entry,
as every other request does. An entry holds no address, subject, text or name.

`Q6.33` **What stays private.** No log, record or announcement holds an address, a subject or the
text of a message the person sends.

`Q6.34` **Terms.**

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.35` Mailbox owner | The only actor who may list the inbox, and open, mark or send a message: a person who types exactly `mailbox owner` in the page's name field | Name |
| `Q6.36` Sent folder | The mailbox's folder where Gmail keeps each message the person sends | Inbox |
| `Q6.37` To | The email addresses a message the person sends goes to, separated by commas | Recipients |
| `Q6.38` Subject | The line that names what a message is about | Text |
| `Q6.39` Text | A message's plain text, the body the person writes or reads | Subject |

```yaml
DN-6:
  kind: platform_support
  title: What do support staff need from the platform?
  from:
    - Q6.2
    - Q6.4
    - Q4.1
    - Q3.3
  feeds:
    - P-4
  label: decision
  since: CR_0
  value:
    - need: the platform's debug log: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome and result class. The log holds no inputs, results or caller names
      for: troubleshooting
      kept: as long as the platform's debug log keeps it
    - need: the mailbox's secrets file, which the first-start page writes once: the person's name, Gmail address and app password. Only the platform reads it, and no snapshot, ledger, request or record holds it
      for: reaching the mailbox
      kept: until the person deletes it
```

```yaml
RQ-1:
  kind: request_record
  title: The activity trail
  from:
    - Q6.32
    - Q6.33
    - Q10.31
    - Q10.38
  feeds:
    - C-5
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: every request to list the inbox, or to open, mark or send a message, admitted or refused. Each entry holds its position and time, the intent, the status shown, and the event announced.
      leaves_out: the page, the message id, the mark, the addresses, the messages, their senders, recipients, subjects and text, and the name
      reviewed_by: support staff
      removed_by: nobody; the trail keeps every entry
      atomic_with: []
      platform_records: the requests that the platform refuses before web_mail_client runs. The platform keeps them under its own evidence rules.
```

```yaml
TM-1:
  kind: term
  title: Mailbox
  from:
    - Q6.8
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: mailbox
    means: the one Gmail account the person already has. It stays at Gmail
```

```yaml
TM-2:
  kind: term
  title: Inbox
  from:
    - Q6.9
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: inbox
    means: the mailbox's inbox folder, the only folder the service reads
```

```yaml
TM-3:
  kind: term
  title: Page
  from:
    - Q6.10
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: page
    means: up to 50 messages of the inbox, newest first. Pages count from 1
```

```yaml
TM-4:
  kind: term
  title: Message
  from:
    - Q6.11
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: message
    means: one message of the inbox, named by its id
```

```yaml
TM-5:
  kind: term
  title: Message id
  from:
    - Q6.12
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: message id
    means: the number the inbox gives a message, which the list shows and later workflows use to open or mark it
```

```yaml
TM-6:
  kind: term
  title: Mark
  from:
    - Q6.13
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: mark
    means: whether a message is unread, flagged or carries an attachment, as Gmail keeps it
```

```yaml
TM-7:
  kind: term
  title: Mail server
  from:
    - Q6.14
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: mail server
    means: Gmail's server, which the service reaches through IMAP
```

```yaml
TM-8:
  kind: term
  title: App password
  from:
    - Q6.15
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: app password
    means: the password Gmail issues for one application, kept only in the secrets file
```

```yaml
TM-9:
  kind: term
  title: Secrets file
  from:
    - Q6.16
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: secrets file
    means: the file on the person's machine that holds their name, Gmail address and app password
```

```yaml
TM-10:
  kind: term
  title: Mailbox owner
  from:
    - Q6.35
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: mailbox owner
    means: the only actor who may list the inbox, and open, mark or send a message: a person who types exactly mailbox owner in the page's name field
```

```yaml
TM-11:
  kind: term
  title: Name
  from:
    - Q6.18
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: name
    means: the name a person declares in the page's name field
```

```yaml
TM-12:
  kind: term
  title: Debug log
  from:
    - Q6.19
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: debug log
    means: the platform's timestamped log of each run's start and end, for troubleshooting
```

```yaml
TM-13:
  kind: term
  title: Activity trail
  from:
    - Q6.20
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: activity trail
    means: the list of every request, admitted or refused, in order, with its time, status and event. It holds no page, content or name
```

```yaml
TM-14:
  kind: term
  title: Plain text
  from:
    - Q6.26
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: plain text
    means: the part of a message written without formatting, which the service shows. The service shows no HTML
```

```yaml
TM-15:
  kind: term
  title: Sent folder
  from:
    - Q6.36
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: sent folder
    means: the mailbox's folder where Gmail keeps each message the person sends
```

```yaml
TM-16:
  kind: term
  title: To
  from:
    - Q6.37
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: to
    means: the email addresses a message the person sends goes to, separated by commas
```

```yaml
TM-17:
  kind: term
  title: Subject
  from:
    - Q6.38
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: subject
    means: the line that names what a message is about
```

```yaml
TM-18:
  kind: term
  title: Text
  from:
    - Q6.39
  feeds:
    - T-1
  label: decision
  since: CR_0
  value:
    term: text
    means: a message's plain text, the body the person writes or reads
```

## Q7 · Who should hear about it, and what comes next?

`Q7.1` When the mail server lists a page, the service announces `DBEV_INBOX_LISTED` (D-77). The
announcement carries no message, page or name. Nobody hears it yet; the activity trail keeps it.

`Q7.6` The business intends four workflows, and this change holds them all: list the inbox, open a
message, mark it, and send one.

### Open a message

`Q7.7` When the mail server shows a message, the service announces `DBEV_MESSAGE_OPENED` (D-77). The
announcement carries no message id, content or name. Nobody hears it yet; the activity trail keeps
it.

### Mark a message

`Q7.8` When the mail server sets a mark, the service announces `DBEV_MESSAGE_MARKED` (D-77). The
announcement carries no message id, mark or name. Nobody hears it yet; the activity trail keeps it.

### Send a message

`Q7.9` When the mail server takes a message, the service announces `DBEV_MESSAGE_SENT` (D-77). The
announcement carries no address, subject, text or name. Nobody hears it yet; the activity trail
keeps it. With this change the domain holds every workflow the business intends.

`Q7.10` When the service announces `DBEV_INBOX_LISTED`, the event states the fact it reports in one
sentence: the person read one page of their inbox at the mail server, and nothing changed.

`Q7.11` When the service announces `DBEV_MESSAGE_OPENED`, the event states the fact it reports in one
sentence: the person opened one message at the mail server.

`Q7.12` When the service announces `DBEV_MESSAGE_MARKED`, the event states the fact it reports in one
sentence: the person changed the read or flagged mark of one message at the mail server.

`Q7.13` When the service announces `DBEV_MESSAGE_SENT`, the event states the fact it reports in one
sentence: the person sent a message from their mailbox, through the mail server.

```yaml
DN-7:
  kind: workflows
  title: Which workflows does the business intend?
  from:
    - Q7.6
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: list the inbox
      plan: lists the inbox, 50 messages to a page
    - change: CR_0
      workflow: open a message
      plan: shows one message, and changes no mark
    - change: CR_0
      workflow: mark a message
      plan: marks it read, unread, flagged or unflagged
    - change: CR_0
      workflow: send a message
      plan: sends plain text to one or more addresses
```

```yaml
EV-1:
  kind: event
  title: The inbox was listed
  from:
    - Q7.10
    - Q11.3
  feeds:
    - O-4
  label: decision
  since: CR_0
  value:
    operation: list inbox
    event: inbox listed
    meaning: The person read one page of their inbox at the mail server, and nothing changed.
    carries: []
    heard_by: []
```

```yaml
EV-2:
  kind: event
  title: A message was opened
  from:
    - Q7.11
    - Q11.3
  feeds:
    - O-4
  label: decision
  since: CR_0
  value:
    operation: open message
    event: message opened
    meaning: The person opened one message at the mail server.
    carries: []
    heard_by: []
```

```yaml
EV-3:
  kind: event
  title: A message was marked
  from:
    - Q7.12
    - Q11.3
  feeds:
    - O-4
  label: decision
  since: CR_0
  value:
    operation: mark message
    event: message marked
    meaning: The person changed the read or flagged mark of one message at the mail server.
    carries: []
    heard_by: []
```

```yaml
EV-4:
  kind: event
  title: A message was sent
  from:
    - Q7.13
    - Q11.3
  feeds:
    - O-4
  label: decision
  since: CR_0
  value:
    operation: send message
    event: message sent
    meaning: The person sent a message from their mailbox, through the mail server.
    carries: []
    heard_by: []
```

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_LIST_INBOX` |
| `Q8.2` Intent | `DBIN_LIST_INBOX` |
| `Q8.3` Event | `DBEV_INBOX_LISTED` |
| `Q8.4` Actor | `DBAC_MAILBOX_OWNER` |
| `Q8.5` Public name | `web_mail_client.list_inbox` |

### Open a message

| Kind | Name |
| --- | --- |
| `Q8.6` Workflow | `DBWF_OPEN_MESSAGE` |
| `Q8.7` Intent | `DBIN_OPEN_MESSAGE` |
| `Q8.8` Event | `DBEV_MESSAGE_OPENED` |
| `Q8.9` Actor | `DBAC_MAILBOX_OWNER` |
| `Q8.10` Public name | `web_mail_client.open_message` |

### Mark a message

| Kind | Name |
| --- | --- |
| `Q8.11` Workflow | `DBWF_MARK_MESSAGE` |
| `Q8.12` Intent | `DBIN_MARK_MESSAGE` |
| `Q8.13` Event | `DBEV_MESSAGE_MARKED` |
| `Q8.14` Actor | `DBAC_MAILBOX_OWNER` |
| `Q8.15` Public name | `web_mail_client.mark_message` |

### Send a message

| Kind | Name |
| --- | --- |
| `Q8.16` Workflow | `DBWF_SEND_MESSAGE` |
| `Q8.17` Intent | `DBIN_SEND_MESSAGE` |
| `Q8.18` Event | `DBEV_MESSAGE_SENT` |
| `Q8.19` Actor | `DBAC_MAILBOX_OWNER` |
| `Q8.20` Public name | `web_mail_client.send_message` |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope:**

- `Q9.2` Several people or several mailboxes.
- `Q9.3` Folders other than the inbox, and moving or deleting messages.
- `Q9.4` Marks other than read and flagged, and marking several messages at once.
- `Q9.5` Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
- `Q9.6` Search, sorting and threads.
- `Q9.7` The notice the service sends when another member of a federation asks. A later change adds it.

`Q9.8` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: What does the domain do, and what does it leave out?
  from:
    - Q9.2
    - Q9.3
    - Q9.4
    - Q9.5
    - Q9.6
    - Q11.2
  feeds:
    - P-2
  label: decision
  since: CR_0
  value:
    statement: One person reads and sends mail from their own Gmail account, through a small web page on their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail server. The service governs every request it serves, and records its decision and the mail server's answer. It records no message content and no credentials.
    leaves_out:
      - Several people or several mailboxes.
      - Folders other than the inbox, and moving or deleting messages.
      - Marks other than read and flagged, and marking several messages at once.
      - Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
      - Search, sorting and threads.
```

## Q10 · Can you give examples?

`Q10.1` Every example runs against a stand-in mail server on the person's machine, so none needs the
network. The inbox below holds two messages: Ann's "Lunch on Friday", dated Mon 2 Mar 2026 10:00,
read; and Bob's "The report", dated Tue 3 Mar 2026 09:30, unread, with an attachment.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` The inbox above | Page left out | S2. Bob's "The report" first, unread, with an attachment; then Ann's "Lunch on Friday", read. No older messages. `DBEV_INBOX_LISTED` is announced, and the activity trail gains one entry: the time, S2 and the announcement. No mark changes | This change |
| `Q10.3` An empty inbox | Page left out | S2. The inbox is empty | This change |
| `Q10.4` The inbox above | Page `2` | S1: "No such page." The mail server has one page only | This change |
| `Q10.5` An empty inbox | Page `two` | S1: "No such page." A page is a whole number from 1 | This change |
| `Q10.6` An empty inbox | Page `0` | S1: "No such page." | This change |
| `Q10.7` The inbox above | Page ` 1 ` | S2, as for page left out: spaces at either end are removed | This change |
| `Q10.8` The mail server refuses the app password | Page left out | S3: "The mailbox refused the password." | This change |
| `Q10.9` The mail server is closed | Page left out | S4: "The mail server did not answer." | This change |
| `Q10.10` The inbox above | Name `stranger`, page left out | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |

### Open a message

`Q10.11` Every example runs against a stand-in mail server on the person's machine, with the inbox above:
Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with an
attachment.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.12` The inbox above | Message `2` | S2. Bob's "The report", from Bob, to owner@example.org, dated Tue 3 Mar 2026 09:30, with the text "Attached." and an attachment. It stays unread. `DBEV_MESSAGE_OPENED` is announced, and the activity trail gains one entry: the time, S2 and the announcement | This change |
| `Q10.13` The inbox above | Message `7` | S1: "No such message." The inbox holds two messages | This change |
| `Q10.14` The inbox above | Message `two` | S1: "No such message." A message id is a whole number from 1, checked before the service reaches the mail server | This change |
| `Q10.15` The inbox above | Message `01` | S1: "No such message." A message id does not begin with 0 | This change |
| `Q10.16` The mail server refuses the app password | Message `1` | S3: "The mailbox refused the password." | This change |
| `Q10.17` The mail server is closed | Message `1` | S4: "The mail server did not answer." | This change |
| `Q10.18` The inbox above | Name `stranger`, message `1` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |

### Mark a message

`Q10.19` Every example runs against a stand-in mail server on the person's machine, with the inbox above:
Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with an
attachment.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.20` The inbox above | Message `2`, mark `read` | S3: "Message marked." Bob's message is read. `DBEV_MESSAGE_MARKED` is announced, and the activity trail gains one entry: the time, S3 and the announcement | This change |
| `Q10.21` The inbox above | Message `1`, mark `read` | S4: "No change: the message already has that mark." | This change |
| `Q10.22` The inbox above | Message `2`, mark `flagged` | S3: "Message marked." Bob's message is flagged, and stays unread | This change |
| `Q10.23` The inbox above | Message `1`, mark `unread` | S3: "Message marked." Ann's message is unread | This change |
| `Q10.24` The inbox above | Message `7`, mark `read` | S5: "The mark was not set." The inbox holds two messages | This change |
| `Q10.25` The inbox above | Message `two`, mark `read` | S1: "No such message." The service does not reach the mail server | This change |
| `Q10.26` The inbox above | Message `1`, mark `starred` | S2: "Choose read, unread, flagged or unflagged." | This change |
| `Q10.27` The mail server refuses the app password | Message `1`, mark `read` | S5: "The mark was not set." | This change |
| `Q10.28` The mail server is closed | Message `1`, mark `read` | S5: "The mark was not set." | This change |
| `Q10.29` The inbox above | Name `stranger`, message `1`, mark `read` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |

### Send a message

`Q10.30` Every example runs against a stand-in mail server on the person's machine, with an empty
inbox and an empty sent folder.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.31` An empty mailbox | To `friend@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message. `DBEV_MESSAGE_SENT` is announced, and the activity trail gains one entry: the time, S2 and the announcement | This change |
| `Q10.32` An empty mailbox | To `friend@example.org, other@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message, to both | This change |
| `Q10.33` An empty mailbox | To `friend@example.org`, subject and text left out | S2: "Message sent." A message with no subject and no text | This change |
| `Q10.34` An empty mailbox | To `nobody`, subject `Hello` | S1: "Enter at least one email address." The service does not reach the mail server | This change |
| `Q10.35` An empty mailbox | To left out, subject `Hello` | S1: "Enter at least one email address." | This change |
| `Q10.36` The mail server refuses the app password | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." | This change |
| `Q10.37` The mail server is closed | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." | This change |
| `Q10.38` An empty mailbox | Name `stranger`, to `friend@example.org` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 | This change |

```yaml
RN-1:
  kind: case
  title: The inbox, newest first
  from:
    - Q10.2
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-2:
  kind: case
  title: An empty inbox
  from:
    - Q10.3
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
    caller: mailbox owner
    given:
      inbox: []
    request:
      page: ""
    then: inbox listed
    keeps: every mark unchanged, and a trail entry with S2 and the event inbox listed
    because: an empty inbox is a valid answer
```

```yaml
RN-3:
  kind: case
  title: A page past the end
  from:
    - Q10.4
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-4:
  kind: case
  title: A page that is not a number
  from:
    - Q10.5
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-5:
  kind: case
  title: Page 0
  from:
    - Q10.6
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-6:
  kind: case
  title: Spaces around the page
  from:
    - Q10.7
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-7:
  kind: case
  title: The mail server refuses the password
  from:
    - Q10.8
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-8:
  kind: case
  title: The mail server does not answer
  from:
    - Q10.9
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-9:
  kind: case
  title: Another name is not authorized
  from:
    - Q10.10
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: list inbox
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
```

```yaml
RN-10:
  kind: case
  title: Opening a message keeps it unread
  from:
    - Q10.12
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-11:
  kind: case
  title: A message the inbox lacks
  from:
    - Q10.13
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-12:
  kind: case
  title: A message id that is not a number
  from:
    - Q10.14
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-13:
  kind: case
  title: A message id that begins with 0
  from:
    - Q10.15
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-14:
  kind: case
  title: The mail server refuses the password
  from:
    - Q10.16
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-15:
  kind: case
  title: The mail server does not answer
  from:
    - Q10.17
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-16:
  kind: case
  title: Another name may not open a message
  from:
    - Q10.18
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: open message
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
```

```yaml
RN-17:
  kind: case
  title: An unread message is marked read
  from:
    - Q10.20
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-18:
  kind: case
  title: A mark the message already has
  from:
    - Q10.21
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-19:
  kind: case
  title: A message is flagged and stays unread
  from:
    - Q10.22
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-20:
  kind: case
  title: A read message is marked unread
  from:
    - Q10.23
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-21:
  kind: case
  title: A message the inbox lacks
  from:
    - Q10.24
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-22:
  kind: case
  title: A message id that is not a number
  from:
    - Q10.25
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-23:
  kind: case
  title: A mark that is not one of the four
  from:
    - Q10.26
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-24:
  kind: case
  title: The mail server refuses the password
  from:
    - Q10.27
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-25:
  kind: case
  title: The mail server does not answer
  from:
    - Q10.28
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-26:
  kind: case
  title: Another name may not mark a message
  from:
    - Q10.29
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: mark message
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
```

```yaml
RN-27:
  kind: case
  title: A message is sent
  from:
    - Q10.31
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-28:
  kind: case
  title: A message to two addresses
  from:
    - Q10.32
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-29:
  kind: case
  title: A message with no subject and no text
  from:
    - Q10.33
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-30:
  kind: case
  title: An address that is no email address
  from:
    - Q10.34
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-31:
  kind: case
  title: No address at all
  from:
    - Q10.35
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-32:
  kind: case
  title: The mail server refuses the password
  from:
    - Q10.36
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-33:
  kind: case
  title: The mail server does not answer
  from:
    - Q10.37
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

```yaml
RN-34:
  kind: case
  title: Another name may not send
  from:
    - Q10.38
  feeds:
    - O-5
  label: decision
  since: CR_0
  value:
    when: send message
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
```

## Q11 · Would you like to add any other information about this problem?

`Q11.1` This statement moves the earlier `web_mail` into the conformance suite, as one change. It
holds what the earlier statement added over three changes: listing the inbox, opening a message,
marking it, sending one, and each event's meaning. Only the exact name `mailbox owner` may use the
service. The service checks the form of a page number and a message id itself. The mail server
answers a change of mark with one of four words, so S5 covers every way it can refuse: no such
message, the password, or no connection. To must start with an email address.

`Q11.2` The domain lists the inbox, opens a message, marks it and sends one.

`Q11.3` Every request, status and record stays as the earlier `web_mail` stated it, so every run case
gives the same outcome.

```yaml
DN-3:
  kind: owner
  title: Who decides this domain?
  from:
    - header
    - Q11.1
  feeds:
    - B-1
  label: decision
  since: CR_0
  value:
    owner: the web_mail_client owner
```
