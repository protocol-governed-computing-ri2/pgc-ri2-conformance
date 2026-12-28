# CR_0 · Send message

## Non-authoritative

> The person writes to someone from their own mailbox, in plain text.

## Authoritative

### What the caller does

1. `input.start` · The inbox page offers a form to send a message: to, subject and text. The person fills in the form and sends it. The request carries the addresses, the subject and the text.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `to` | To | It starts with an email address, after any spaces. Several addresses are separated by commas | Yes | `rule.has_address` | `rule.has_address` |
| `subject` | Subject | Any text | No | No subject | No subject |
| `text` | Text | Any plain text | No | No text | No text |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller does not hold the role `mailbox owner`. The service does not reach the mail server | “Not authorized.” |
| `rule.has_address` | To does not start with an email address. The service does not reach the mail server | “Enter at least one email address.” |

### What happens after the checks pass

1. `step.send` · The service asks the mail server to send the message, in plain text, from the Gmail address in the secrets file, under the name the secrets file holds. It waits at most `setting.longest_wait` for the answer. A sent message lands in the mailbox's sent folder, and the inbox stays as it was. Each request to send is its own message: when the same request arrives twice, the service sends two messages.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.sent` | Message sent | “Message sent.” | The sent folder gains the message. `event.message_sent` is announced |
| `end.not_sent` | Not sent | “The message was not sent.” The mail server refuses the app password, or it cannot be reached | Nothing |
| `end.outcome_unknown` | Outcome unknown | “The mail server's answer does not say whether it took the request.” | Unknown |

### Test cases

1. `testing.defaults` · Each case starts independently with an empty inbox and an empty sent folder, and its caller holds the role `mailbox owner`.
2. `testing.notation` · A dash (`–`) omits an entry. A rule name expects that refusal and its exact message. Every request adds one entry to the activity trail.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.sends` | – | To `friend@example.org`, subject `Hello`, text `See you soon.` | `end.sent`: the sent folder holds one message. `event.message_sent` is announced |
| `case.two_addresses` | – | To `friend@example.org, other@example.org`, subject `Hello`, text `See you soon.` | `end.sent`: the sent folder holds one message, to both |
| `case.no_subject_no_text` | – | To `friend@example.org`, subject –, text – | `end.sent`: a message with no subject and no text |
| `case.not_an_address` | – | To `nobody`, subject `Hello` | `rule.has_address` |
| `case.no_address` | – | To –, subject `Hello` | `rule.has_address` |
| `case.password_refused` | The mail server refuses the app password | To `friend@example.org`, subject `Hello` | `end.not_sent` |
| `case.no_answer` | The mail server is closed | To `friend@example.org`, subject `Hello` | `end.not_sent` |
| `case.stranger` | – | Name `stranger`, to `friend@example.org` | `rule.permission`. The trail gains the time and the status |
