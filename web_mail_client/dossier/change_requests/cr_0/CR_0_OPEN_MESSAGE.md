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

### What the caller does

1. `input.start` · The person lists the inbox, which links each message by its message id, and chooses a message. The request carries the message id.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `message` | Message id | Plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, ` 1 ` and `01` are not valid | Yes | `rule.valid_message_id` | `rule.valid_message_id` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller does not hold the role `mailbox owner`. The service does not reach the mail server | “Not authorized.” |
| `rule.valid_message_id` | The message id is not valid. The service does not reach the mail server | “No such message.” |

### What happens after the checks pass

1. `step.ask` · The service asks the mail server for the message. It waits at most `setting.longest_wait` for the answer. Opening a message changes no mark at Gmail. When the same request arrives twice, the service asks the mail server twice, and shows what it answers each time.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.opened` | Message opened | Its sender, recipients, subject, date and plain text, and its read, flagged and attachment marks. A message with no plain text says so | Nothing. `event.message_opened` is announced |
| `end.no_such_message` | No such message | “No such message.” The inbox has no such message | Nothing |
| `end.password_refused` | The mailbox refused the password | “The mailbox refused the password.” | Nothing |
| `end.no_answer` | The mail server did not answer | “The mail server did not answer.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently with the inbox `testing.stand_in` describes, and its caller holds the role `mailbox owner`.
2. `testing.notation` · A rule name expects that refusal and its exact message. Every request adds one entry to the activity trail.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.stays_unread` | – | Message `2` | `end.opened`: Bob's “The report”, from Bob, to owner@example.org, dated Tue 3 Mar 2026 09:30, with the text “Attached.” and an attachment. It stays unread. `event.message_opened` is announced |
| `case.missing_message` | – | Message `7` | `end.no_such_message`. The inbox holds two messages |
| `case.id_not_number` | – | Message `two` | `rule.valid_message_id` |
| `case.id_leading_zero` | – | Message `01` | `rule.valid_message_id` |
| `case.password_refused` | The mail server refuses the app password | Message `1` | `end.password_refused` |
| `case.no_answer` | The mail server is closed | Message `1` | `end.no_answer` |
| `case.stranger` | – | Name `stranger`, message `1` | `rule.permission`. The trail gains the time and the status |
