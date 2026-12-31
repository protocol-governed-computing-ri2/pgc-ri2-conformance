# CR_0 · Send message

## Non-authoritative

> The person writes to someone from their own mailbox, in plain text.
>
> ## Problem statement · Send message
>
> The [parent](CR_0_PARENT_WEB_MAIL_CLIENT.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> `Q3.6` None new. The mailbox owner sends a message, under the same check as listing, and Gmail
> delivers it and keeps a copy in the sent folder.
>
> ### Q4 · How does the interaction start and end?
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
> ### Q5 · When are two the same?
>
> `Q5.5` Each request to send is its own message. When the same request arrives twice, the service
> sends two messages.
>
> ### Q6 · What does the service keep, and what must stay private?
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
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.9` When the mail server takes a message, the service announces "message sent" (D-77). The
> announcement carries no address, subject, text or name. Nobody hears it yet; the activity trail
> keeps it. With this change the domain holds every workflow the business intends.
>
> `Q7.13` When the service announces "message sent", the event states the fact it reports in one
> sentence: the person sent a message from their mailbox, through the mail server.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.16` Workflow | `DBWF_SEND_MESSAGE` |
> | `Q8.18` Event | "message sent" |
> | `Q8.19` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.20` Public name | `web_mail_client.send_message` |
>
> ### Q10 · Can you give examples?
>
> `Q10.30` Every example runs against a stand-in mail server on the person's machine, with an empty
> inbox and an empty sent folder.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.31` An empty mailbox | To `friend@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message. "message sent" is announced, and the activity trail gains one entry: the time, S2 and the announcement |
> | `Q10.32` An empty mailbox | To `friend@example.org, other@example.org`, subject `Hello`, text `See you soon.` | S2: "Message sent." The sent folder holds one message, to both |
> | `Q10.33` An empty mailbox | To `friend@example.org`, subject and text left out | S2: "Message sent." A message with no subject and no text |
> | `Q10.34` An empty mailbox | To `nobody`, subject `Hello` | S1: "Enter at least one email address." The service does not reach the mail server |
> | `Q10.35` An empty mailbox | To left out, subject `Hello` | S1: "Enter at least one email address." |
> | `Q10.36` The mail server refuses the app password | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." |
> | `Q10.37` The mail server is closed | To `friend@example.org`, subject `Hello` | S3: "The message was not sent." |
> | `Q10.38` An empty mailbox | A person without the role, to `friend@example.org` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Send message
why: The person writes to someone from their own mailbox, in plain text.

# The mailbox owner may send a message.
Who may · mailbox owner:
  category: Grant
  may:
    who: the mailbox owner
    workflow: send a message
  because: only the mailbox owner sends from the mailbox
  from: [Q4.47, Q4.53]

They give:
  to: {is: a list of addresses, if left out: we refuse, means: "one or more email addresses, separated by commas"}
  subject: {is: text, if left out: nothing, means: the subject}
  text: {is: text, if left out: nothing, means: the message's plain text}

# The mail server is asked to send the message, with the to, the subject and the text.
# "message sent" is announced.
Then, all or nothing:
  category: Action
  asked:
    who: the mail server
    to: send the message
    fields: [to, subject, text]
  announced:
    event: message sent
  from: [Q4.51, Q4.58, Q5.5, Q7.9]

# They see "Message sent."
They see:
  category: Response
  says:
    words: "Message sent."
  from: [Q4.55]

# When the mail server gives "not sent", nothing was done, and they see "The message was not sent."
They see · not sent:
  category: Response
  says:
    who: the mail server
    answer: not sent
    so: nothing was done
    words: "The message was not sent."
  from: [Q4.56]

# When the mail server gives "outcome unknown", nobody knows whether it was done, and they see "The mail server's answer does not say whether it took the request."
They see · outcome unknown:
  category: Response
  says:
    who: the mail server
    answer: outcome unknown
    so: nobody knows whether it was done
    words: "The mail server's answer does not say whether it took the request."
  from: [Q4.57]

# ---- Shared rules that also apply ----
# List of addresses: A list of addresses has an email address at the start.
# With every workflow: The mail server · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.sends:
    title: The person writes to a friend
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {to: friend@example.org, subject: Hello, text: See you soon.}
    leaves: {sent: "1"}
    shows: "Message sent."
    then: message sent
    because: the sent folder holds one message
    from: [Q10.31]
  case.two_addresses:
    title: One message to two addresses
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {to: "friend@example.org, other@example.org", subject: Hello, text: See you soon.}
    leaves: {sent: "1"}
    then: message sent
    because: one message goes to both
    from: [Q10.32]
  case.no_subject_no_text:
    title: A message without a subject and a text
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {to: friend@example.org}
    leaves: {sent: "1"}
    then: message sent
    because: only the address must be there
    from: [Q10.33]
  case.not_an_address:
    title: Words that are no address
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {to: nobody, subject: Hello}
    shows: "Enter at least one email address."
    refused by: List of addresses
    because: the service checks the address before it reaches the mail server
    from: [Q10.34]
  case.no_address:
    title: An address of spaces only
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {to: " ", subject: Hello}
    refused by: List of addresses
    because: spaces are no address
    from: [Q10.35]
  case.password_refused:
    title: The mail server refuses the password
    caller: Bachi Peachy
    as: the mailbox owner
    start: password refused
    request: {to: friend@example.org, subject: Hello}
    answers: {the mail server: not sent}
    refused by: "They see · not sent"
    because: the app password is wrong or gone
    from: [Q10.36]
  case.no_answer:
    title: The mail server cannot be reached
    caller: Bachi Peachy
    as: the mailbox owner
    start: server closed
    request: {to: friend@example.org, subject: Hello}
    answers: {the mail server: not sent}
    refused by: "They see · not sent"
    because: nobody can send through a server that nobody can reach
    from: [Q10.37]
  case.answer_lost:
    title: The mail server's acknowledgement is lost
    caller: Bachi Peachy
    as: the mailbox owner
    start: acknowledgement lost
    request: {to: friend@example.org, subject: Hello}
    answers: {the mail server: outcome unknown}
    refused by: "They see · outcome unknown"
    because: the server may have taken the message, so nobody can tell
    from: [Q4.57]
  case.stranger:
    title: A person without the role
    caller: Gomer Adams
    start: empty mailbox
    request: {to: friend@example.org}
    refused by: no grant
    because: only the mailbox owner sends from the mailbox
    from: [Q10.38]
```
