# CR_0 · Open message

## Non-authoritative

> The person reads one message without changing it: an unread message stays unread.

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
