# CR_0 · Open message

## Non-authoritative

> The person reads one message without changing it: an unread message stays unread.
>
> ## Problem statement · Open message
>
> The [parent](CR_0_PARENT_WEB_MAIL_CLIENT.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> `Q3.4` None new. The mailbox owner opens a message, under the same check as listing, and Gmail
> answers.
>
> ### Q4 · How does the interaction start and end?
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
> ### Q5 · When are two the same?
>
> `Q5.3` Opening a message compares nothing with what came before. When the same request arrives twice,
> the service asks the mail server twice, and shows what it answers each time.
>
> ### Q6 · What does the service keep, and what must stay private?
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
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.7` When the mail server shows a message, the service announces "message opened" (D-77). The
> announcement carries no message id, content or name. Nobody hears it yet; the activity trail keeps
> it.
>
> `Q7.11` When the service announces "message opened", the event states the fact it reports in one
> sentence: the person opened one message at the mail server.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.6` Workflow | `DBWF_OPEN_MESSAGE` |
> | `Q8.8` Event | "message opened" |
> | `Q8.9` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.10` Public name | `web_mail_client.open_message` |
>
> ### Q10 · Can you give examples?
>
> `Q10.11` Every example runs against a stand-in mail server on the person's machine, with the inbox
> above: Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with
> an attachment.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.12` The inbox above | Message `2` | S2. Bob's "The report", from Bob, to owner@example.org, dated Tue 3 Mar 2026 09:30, with the text "Attached." and an attachment. It stays unread. "message opened" is announced, and the activity trail gains one entry: the time, S2 and the announcement |
> | `Q10.13` The inbox above | Message `7` | S1: "No such message." The inbox holds two messages |
> | `Q10.14` The inbox above | Message `two` | S1: "No such message." A message id is a whole number from 1, checked before the service reaches the mail server |
> | `Q10.15` The inbox above | Message `01` | S1: "No such message." A message id does not begin with 0 |
> | `Q10.16` The mail server refuses the app password | Message `1` | S3: "The mailbox refused the password." |
> | `Q10.17` The mail server is closed | Message `1` | S4: "The mail server did not answer." |
> | `Q10.18` The inbox above | A person without the role, message `1` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Open message
why: "The person reads one message without changing it: an unread message stays unread."

# The mailbox owner may open a message.
Who may · mailbox owner:
  category: Grant
  may:
    who: the mailbox owner
    workflow: open a message
  because: only the mailbox owner reads the mailbox
  from: [Q4.20, Q4.24]

They give:
  message: {is: a message id, if left out: we refuse, means: the message's id in the inbox}

# The mail server is asked to open the message, with the message.
# "message opened" is announced.
Then, all or nothing:
  category: Action
  asked:
    who: the mail server
    to: open the message
    fields: [message]
  announced:
    event: message opened
  from: [Q4.22, Q4.29, Q7.7]

# They see the whole message.
They see:
  category: Response
  sees:
    card: whole message
  from: [Q4.26]

# When the mail server gives "no such message", nothing was done, and they see "No such message."
They see · no such message:
  category: Response
  says:
    who: the mail server
    answer: no such message
    so: nothing was done
    words: "No such message."
  from: [Q4.25]

# When the mail server gives "password refused", nothing was done, and they see "The mailbox refused the password."
They see · password refused:
  category: Response
  says:
    who: the mail server
    answer: password refused
    so: nothing was done
    words: "The mailbox refused the password."
  from: [Q4.27]

# When the mail server gives "no answer", nobody answered, and they see "The mail server did not answer."
They see · no answer:
  category: Response
  says:
    who: the mail server
    answer: no answer
    so: nobody answered
    words: "The mail server did not answer."
  from: [Q4.28]

# ---- Shared rules that also apply ----
# Message id: A message id has only digits and no 0 at the start.
# Whole message: The whole message shows: message id, from, to, subject, date, text, has text, read, flagged, attachment.
# With every workflow: The mail server · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.opens:
    title: The person opens Bob's message
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "2"}
    learns: {from: Bob <bob@example.org>, to: owner@example.org, subject: The report, text: Attached., attachment: "yes", read: "no"}
    then: message opened
    because: opening changes no mark, so the message stays unread
    from: [Q10.12]
  case.missing_message:
    title: A message that the inbox lacks
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "7"}
    answers: {the mail server: no such message}
    refused by: "They see · no such message"
    because: the inbox holds two messages
    from: [Q10.13]
  case.id_not_number:
    title: A message id that is no number
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: two}
    shows: "No such message."
    refused by: Message id
    because: the service checks the id before it reaches the mail server
    from: [Q10.14]
  case.id_leading_zero:
    title: A message id that begins with 0
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "01"}
    refused by: Message id
    because: a message id does not begin with 0
    from: [Q10.15]
  case.password_refused:
    title: The mail server refuses the password
    caller: Bachi Peachy
    as: the mailbox owner
    start: password refused
    request: {message: "1"}
    answers: {the mail server: password refused}
    refused by: "They see · password refused"
    because: the app password is wrong or gone
    from: [Q10.16]
  case.no_answer:
    title: The mail server cannot be reached
    caller: Bachi Peachy
    as: the mailbox owner
    start: server closed
    request: {message: "1"}
    answers: {the mail server: no answer}
    refused by: "They see · no answer"
    because: nobody can open what nobody can reach
    from: [Q10.17]
  case.stranger:
    title: A person without the role
    caller: Gomer Adams
    start: two messages
    request: {message: "1"}
    refused by: no grant
    because: only the mailbox owner reads the mailbox
    from: [Q10.18]
```
