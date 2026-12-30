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

### What the caller does

1. `input.start` · The person opens a message. The message page offers each mark the message does not have yet: read or unread, and flagged or unflagged. The person chooses a mark. The request carries the message id and the mark.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `message` | Message id | Plain digits that do not begin with 0, as for opening | Yes | `rule.valid_message_id` | `rule.valid_message_id` |
| `mark` | Mark | Exactly `read`, `unread`, `flagged` or `unflagged` | Yes | `rule.valid_mark` | `rule.valid_mark` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller does not hold the role `mailbox owner`. The service does not reach the mail server | “Not authorized.” |
| `rule.valid_message_id` | The message id is not valid. The service does not reach the mail server | “No such message.” |
| `rule.valid_mark` | The mark is not one of the four | “Choose read, unread, flagged or unflagged.” |

### What happens after the checks pass

1. `step.ask` · The service asks the mail server to set the mark. It waits at most `setting.longest_wait` for the answer. A mark changes only that one mark of that one message. Two requests for the same mark of the same message ask the mail server twice: the first sets the mark, and the second changes nothing.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.marked` | Message marked | “Message marked.” | The one mark. `event.message_marked` is announced |
| `end.no_change` | No change | “No change: the message already has that mark.” | Nothing |
| `end.not_marked` | Not marked | “The mark was not set.” The inbox has no such message, the mail server refuses the app password, or it cannot be reached | Nothing |
| `end.outcome_unknown` | Outcome unknown | “The mail server's answer does not say whether it took the request.” | Unknown |

### Test cases

1. `testing.defaults` · Each case starts independently with the inbox `testing.stand_in` describes, and its caller holds the role `mailbox owner`.
2. `testing.notation` · A rule name expects that refusal and its exact message. Every request adds one entry to the activity trail.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.marks_read` | – | Message `2`, mark `read` | `end.marked`: Bob's message is read. `event.message_marked` is announced |
| `case.already_marked` | – | Message `1`, mark `read` | `end.no_change` |
| `case.flag_stays_unread` | – | Message `2`, mark `flagged` | `end.marked`: Bob's message is flagged, and stays unread |
| `case.marks_unread` | – | Message `1`, mark `unread` | `end.marked`: Ann's message is unread |
| `case.missing_message` | – | Message `7`, mark `read` | `end.not_marked`. The inbox holds two messages |
| `case.id_not_number` | – | Message `two`, mark `read` | `rule.valid_message_id` |
| `case.unknown_mark` | – | Message `1`, mark `starred` | `rule.valid_mark` |
| `case.password_refused` | The mail server refuses the app password | Message `1`, mark `read` | `end.not_marked` |
| `case.no_answer` | The mail server is closed | Message `1`, mark `read` | `end.not_marked` |
| `case.stranger` | – | Name `stranger`, message `1`, mark `read` | `rule.permission`. The trail gains the time and the status |
