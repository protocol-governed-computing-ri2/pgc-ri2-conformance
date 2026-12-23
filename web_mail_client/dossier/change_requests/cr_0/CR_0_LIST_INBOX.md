# CR_0 · List inbox

## Non-authoritative

> The person sees what has arrived, newest first, and finds the message to open or mark.

## Authoritative

### What the caller does

1. `input.start` · The person opens the inbox page. It shows a name field and a page field. The person types their name and, if they like, a page, and asks for the inbox.
2. `input.prepare` · The service removes the spaces at either end of the page and keeps it as a whole number: ` 2 ` is page 2. An entry of spaces only counts as left out.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `page` | Page | Plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, `1.5` and `01` are not valid | No | Page 1 | Page 1 |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The name is not exactly `mailbox owner`. The service does not reach the mail server | “Not authorized.” |
| `rule.valid_page` | The page is not valid | “No such page.” |

### What happens after the checks pass

1. `step.ask` · The service asks the mail server for the page: `setting.page_size` messages, newest first. It waits at most `setting.longest_wait` for the answer. Listing changes no mark at Gmail.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Inbox listed | The page's messages, newest first, each with its sender, subject, date, and its unread, flagged and attachment marks; and whether older messages exist. An empty inbox is listed as empty | Nothing. `event.inbox_listed` is announced |
| `end.no_such_page` | No such page | “No such page.” The inbox has no such page | Nothing |
| `end.password_refused` | The mailbox refused the password | “The mailbox refused the password.” | Nothing |
| `end.no_answer` | The mail server did not answer | “The mail server did not answer.” The mail server cannot be reached, or does not answer within `setting.longest_wait` | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently with the inbox `testing.stand_in` describes, under the name `mailbox owner`.
2. `testing.notation` · Quoted text keeps its spaces. A rule name expects that refusal and its exact message. Every request adds one entry to the activity trail.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.newest_first` | – | Page left out | `end.listed`: Bob's “The report” first, unread, with an attachment; then Ann's “Lunch on Friday”, read. No older messages. `event.inbox_listed` is announced, and the trail gains the time, the status and the announcement. No mark changes |
| `case.empty_inbox` | An empty inbox | Page left out | `end.listed`: the inbox is empty |
| `case.page_past_end` | – | Page `2` | `end.no_such_page`. The mail server has one page only |
| `case.page_not_number` | An empty inbox | Page `two` | `rule.valid_page` |
| `case.page_zero` | An empty inbox | Page `0` | `rule.valid_page` |
| `case.page_with_spaces` | – | Page `" 1 "` | `end.listed`, as for page left out |
| `case.password_refused` | The mail server refuses the app password | Page left out | `end.password_refused` |
| `case.no_answer` | The mail server is closed | Page left out | `end.no_answer` |
| `case.stranger` | – | Name `stranger`, page left out | `rule.permission`. The trail gains the time and the status |
