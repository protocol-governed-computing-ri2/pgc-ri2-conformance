# CR_0 · Mark message

## Non-authoritative

> The person keeps track of their mail by marking a message read, unread, flagged or unflagged.
>
> ## Problem statement · Mark message
>
> The [parent](CR_0_PARENT_WEB_MAIL_CLIENT.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> `Q3.5` None new. The mailbox owner marks a message, under the same check as listing, and Gmail
> keeps the mark.
>
> ### Q4 · How does the interaction start and end?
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
> ### Q5 · When are two the same?
>
> `Q5.4` Two requests for the same mark of the same message ask the mail server twice. The first sets
> the mark, and the second changes nothing: S4.
>
> ### Q6 · What does the service keep, and what must stay private?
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
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.8` When the mail server sets a mark, the service announces "message marked" (D-77). The
> announcement carries no message id, mark or name. Nobody hears it yet; the activity trail keeps it.
>
> `Q7.12` When the service announces "message marked", the event states the fact it reports in one
> sentence: the person changed the read or flagged mark of one message at the mail server.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.11` Workflow | `DBWF_MARK_MESSAGE` |
> | `Q8.13` Event | "message marked" |
> | `Q8.14` Actor | `DBAC_MAILBOX_OWNER` |
> | `Q8.15` Public name | `web_mail_client.mark_message` |
>
> ### Q10 · Can you give examples?
>
> `Q10.19` Every example runs against a stand-in mail server on the person's machine, with the inbox
> above: Ann's "Lunch on Friday", message 1, read; and Bob's "The report", message 2, unread, with
> an attachment.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.20` The inbox above | Message `2`, mark `read` | S3: "Message marked." Bob's message is read. "message marked" is announced, and the activity trail gains one entry: the time, S3 and the announcement |
> | `Q10.21` The inbox above | Message `1`, mark `read` | S4: "No change: the message already has that mark." |
> | `Q10.22` The inbox above | Message `2`, mark `flagged` | S3: "Message marked." Bob's message is flagged, and stays unread |
> | `Q10.23` The inbox above | Message `1`, mark `unread` | S3: "Message marked." Ann's message is unread |
> | `Q10.24` The inbox above | Message `7`, mark `read` | S5: "The mark was not set." The inbox holds two messages |
> | `Q10.25` The inbox above | Message `two`, mark `read` | S1: "No such message." The service does not reach the mail server |
> | `Q10.26` The inbox above | Message `1`, mark `starred` | S2: "Choose read, unread, flagged or unflagged." |
> | `Q10.27` The mail server refuses the app password | Message `1`, mark `read` | S5: "The mark was not set." |
> | `Q10.28` The mail server is closed | Message `1`, mark `read` | S5: "The mark was not set." |
> | `Q10.29` The inbox above | A person without the role, message `1`, mark `read` | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Mark message
why: The person keeps track of their mail by marking a message read, unread, flagged or unflagged.

# The mailbox owner may mark a message.
Who may · mailbox owner:
  category: Grant
  may:
    who: the mailbox owner
    workflow: mark a message
  because: only the mailbox owner changes the mailbox
  from: [Q4.32, Q4.37]

They give:
  message: {is: a message id, if left out: we refuse, means: the message's id in the inbox}
  mark: {is: a mark, if left out: we refuse, means: "read, unread, flagged or unflagged"}

# The mail server is asked to set the mark, with the message and the mark.
# "message marked" is announced.
Then, all or nothing:
  category: Action
  asked:
    who: the mail server
    to: set the mark
    fields: [message, mark]
  announced:
    event: message marked
  from: [Q4.35, Q4.44, Q5.4, Q7.8]

# They see "Message marked."
They see:
  category: Response
  says:
    words: "Message marked."
  from: [Q4.40]

# When the mail server gives "no change", nothing had to change, and they see "No change: the message already has that mark."
They see · no change:
  category: Response
  says:
    who: the mail server
    answer: no change
    so: nothing had to change
    words: "No change: the message already has that mark."
  from: [Q4.41, Q5.4]

# When the mail server gives "not marked", nothing was done, and they see "The mark was not set."
They see · not marked:
  category: Response
  says:
    who: the mail server
    answer: not marked
    so: nothing was done
    words: "The mark was not set."
  from: [Q4.42]

# When the mail server gives "outcome unknown", nobody knows whether it was done, and they see "The mail server's answer does not say whether it took the request."
They see · outcome unknown:
  category: Response
  says:
    who: the mail server
    answer: outcome unknown
    so: nobody knows whether it was done
    words: "The mail server's answer does not say whether it took the request."
  from: [Q4.43]

# ---- Shared rules that also apply ----
# Message id: A message id has only digits and no 0 at the start.
# Mark: A mark is one of: read, unread, flagged, unflagged.
# With every workflow: The mail server · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.marks_read:
    title: The person marks Bob's message read
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "2", mark: read}
    leaves: {2: {read: "yes"}}
    shows: "Message marked."
    then: message marked
    because: one mark of one message changes
    from: [Q10.20]
  case.already_marked:
    title: The message has the mark already
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "1", mark: read}
    answers: {the mail server: no change}
    shows: "No change: the message already has that mark."
    then: no change
    because: the first request set the mark, and the second changes nothing
    from: [Q10.21]
  case.flag_stays_unread:
    title: A flag leaves the message unread
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "2", mark: flagged}
    leaves: {2: {flagged: "yes"}}
    then: message marked
    because: a mark changes only that one mark
    from: [Q10.22]
  case.marks_unread:
    title: The person marks Ann's message unread
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "1", mark: unread}
    leaves: {1: {read: "no"}}
    then: message marked
    because: a read message can become unread again
    from: [Q10.23]
  case.missing_message:
    title: A message that the inbox lacks
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "7", mark: read}
    answers: {the mail server: not marked}
    refused by: "They see · not marked"
    because: the inbox holds two messages
    from: [Q10.24]
  case.id_not_number:
    title: A message id that is no number
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: two, mark: read}
    refused by: Message id
    because: the service checks the id before it reaches the mail server
    from: [Q10.25]
  case.unknown_mark:
    title: A mark that is none of the four
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {message: "1", mark: starred}
    shows: "Choose read, unread, flagged or unflagged."
    refused by: Mark
    because: only four marks exist
    from: [Q10.26]
  case.password_refused:
    title: The mail server refuses the password
    caller: Bachi Peachy
    as: the mailbox owner
    start: password refused
    request: {message: "1", mark: read}
    answers: {the mail server: not marked}
    refused by: "They see · not marked"
    because: the app password is wrong or gone
    from: [Q10.27]
  case.no_answer:
    title: The mail server cannot be reached
    caller: Bachi Peachy
    as: the mailbox owner
    start: server closed
    request: {message: "1", mark: read}
    answers: {the mail server: not marked}
    refused by: "They see · not marked"
    because: nobody can mark what nobody can reach
    from: [Q10.28]
  case.stranger:
    title: A person without the role
    caller: Gomer Adams
    start: two messages
    request: {message: "1", mark: read}
    refused by: no grant
    because: only the mailbox owner changes the mailbox
    from: [Q10.29]
```
