# CR_0 · Mark message

## Non-authoritative

> The person keeps track of their mail by marking a message read, unread, flagged or unflagged.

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
