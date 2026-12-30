# CR_0 · List inbox

## Non-authoritative

> The person sees what has arrived, newest first, and finds the message to open or mark.
>
> ## Problem statement · List inbox
>
> The [parent](CR_0_PARENT_WEB_MAIL_CLIENT.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.2` The person opens the inbox page. It shows a page field.
> 2. `Q4.3` The person signs in, gives a page if they like, and asks for the inbox.
> 3. `Q4.4` The service checks who asks first, then the page, before it reaches the mail server.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.5` Page | No | The page is 1. An entry of spaces only counts as left out | Once spaces at either end are removed, it is plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, `1.5` and `01` are not valid |
>
> 4. `Q4.6` The service asks the mail server for the page: 50 messages, newest first. It waits at
>    most 30 seconds for the answer.
> 5. `Q4.7` The service shows one status. The check of who asks comes first, then the page, then the
>    mail server's answer.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.8` S0 | The caller does not hold the role `mailbox owner` | "Not authorized." |
>    | `Q4.9` S1 | The page is not valid, or the inbox has no such page | "No such page." |
>    | `Q4.10` S2 | The mail server lists the page | The page's messages, newest first, each with its sender, subject, date, and its unread, flagged and attachment marks; and whether older messages exist. An empty inbox is listed as empty |
>    | `Q4.11` S3 | The mail server refuses the app password | "The mailbox refused the password." |
>    | `Q4.12` S4 | The mail server cannot be reached, or does not answer within 30 seconds | "The mail server did not answer." |
>
> 6. `Q4.13` The interaction ends when the service shows the status. Listing changes no mark at Gmail.
>
> `Q4.14` The service keeps the page as a whole number, after it removes the spaces at either end:
> ` 2 ` is page 2.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.16` Messages to a page | 50 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.10` Page | Up to 50 messages of the inbox, newest first. Pages count from 1 | Message |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` When the mail server lists a page, the service announces "inbox listed" (D-77). The
> announcement carries no message, page or name. Nobody hears it yet; the activity trail keeps it.
>
> `Q7.10` When the service announces "inbox listed", the event states the fact it reports in one
> sentence: the person read one page of their inbox at the mail server, and nothing changed.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_LIST_INBOX` |
> | `Q8.3` Event | "inbox listed" |
> | `Q8.5` Public name | `web_mail_client.list_inbox` |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` Every example runs against a stand-in mail server on the person's machine, so none needs the
> network. The inbox below holds two messages: Ann's "Lunch on Friday", dated Mon 2 Mar 2026 10:00,
> read; and Bob's "The report", dated Tue 3 Mar 2026 09:30, unread, with an attachment.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.2` The inbox above | Page left out | S2. Bob's "The report" first, unread, with an attachment; then Ann's "Lunch on Friday", read. No older messages. "inbox listed" is announced, and the activity trail gains one entry: the time, S2 and the announcement. No mark changes |
> | `Q10.3` An empty inbox | Page left out | S2. The inbox is empty |
> | `Q10.4` The inbox above | Page `2` | S1: "No such page." The mail server has one page only |
> | `Q10.5` An empty inbox | Page `two` | S1: "No such page." A page is a whole number from 1 |
> | `Q10.6` An empty inbox | Page `0` | S1: "No such page." |
> | `Q10.7` The inbox above | Page ` 1 ` | S2, as for page left out: spaces at either end are removed |
> | `Q10.8` The mail server refuses the app password | Page left out | S3: "The mailbox refused the password." |
> | `Q10.9` The mail server is closed | Page left out | S4: "The mail server did not answer." |
> | `Q10.10` The inbox above | A person without the role, page left out | S0: "Not authorized." The service does not reach the mail server. The activity trail gains one entry: the time and S0 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The mailbox owner signs in, opens the inbox page and asks for the inbox. They may give a page.
2. `input.prepare` · The service removes the spaces at either end of the page and keeps it as a whole number: ` 2 ` is page 2. An entry of spaces only counts as left out.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `page` | Page | Plain digits that do not begin with 0: `1`, `2`, `12`. `0`, `two`, `-1`, `1.5` and `01` are not valid | No | Page 1 | Page 1 |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller does not hold the role `mailbox owner`. The service does not reach the mail server | “Not authorized.” |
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

1. `testing.defaults` · Each case starts independently with the inbox `testing.stand_in` describes, and its caller holds the role `mailbox owner`.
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
