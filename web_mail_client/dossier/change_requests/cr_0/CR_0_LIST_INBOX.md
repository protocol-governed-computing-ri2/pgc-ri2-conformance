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

### Rules

```yaml
workflow: List inbox
why: The person sees what has arrived, newest first, and finds the message to open or mark.

# The mailbox owner may list the inbox.
Who may · mailbox owner:
  category: Grant
  may:
    who: the mailbox owner
    workflow: list the inbox
  because: only the mailbox owner reads the mailbox
  from: [Q4.4, Q4.8]

They give:
  page: {is: a page, if left out: "1", means: which page of the inbox to show}

# The mail server is asked to list the inbox, with the page.
# "inbox listed" is announced.
Then, all or nothing:
  category: Action
  asked:
    who: the mail server
    to: list the inbox
    fields: [page]
  announced:
    event: inbox listed
  from: [Q4.6, Q4.13, Q7.1]

# They see the message line of each message, the newest first, and whether older ones exist.
They see:
  category: Response
  sees:
    card: message line
    of each: message
    order: the newest first
    and whether: older ones exist
  from: [Q4.10]

# When the mail server gives "no such page", nothing was done, and they see "No such page."
They see · no such page:
  category: Response
  says:
    who: the mail server
    answer: no such page
    so: nothing was done
    words: "No such page."
  from: [Q4.9]

# When the mail server gives "password refused", nothing was done, and they see "The mailbox refused the password."
They see · password refused:
  category: Response
  says:
    who: the mail server
    answer: password refused
    so: nothing was done
    words: "The mailbox refused the password."
  from: [Q4.11]

# When the mail server gives "no answer", nobody answered, and they see "The mail server did not answer."
They see · no answer:
  category: Response
  says:
    who: the mail server
    answer: no answer
    so: nobody answered
    words: "The mail server did not answer."
  from: [Q4.12]

# ---- Shared rules that also apply ----
# Page: A page has only digits and no 0 at the start between any spaces.
# Message line: The message line shows: message id, from, subject, date, read, flagged, attachment.
# Messages to a page: A list must never show more than 50 messages.
# Nothing of a message in an announcement: An announcement must never carry a message's message id, from, to, subject, date or text.
# With every workflow: The mail server · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.newest_first:
    title: The newest message stands first
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {}
    learns: [{message id: "2", from: Bob <bob@example.org>, read: "no", attachment: "yes"}, {message id: "1", subject: Lunch on Friday, read: "yes"}]
    then: inbox listed
    because: no mark changes, and no older messages exist
    from: [Q10.2]
  case.empty_inbox:
    title: An empty inbox is listed as empty
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {}
    learns: []
    then: inbox listed
    because: an empty inbox still has a first page
    from: [Q10.3]
  case.page_past_end:
    title: A page past the end
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {page: "2"}
    answers: {the mail server: no such page}
    refused by: "They see · no such page"
    because: two messages fit on one page
    from: [Q10.4]
  case.page_not_number:
    title: A page that is no number
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {page: two}
    shows: "No such page."
    refused by: Page
    because: a page is a whole number from 1
    from: [Q10.5]
  case.page_zero:
    title: Page 0
    caller: Bachi Peachy
    as: the mailbox owner
    start: empty mailbox
    request: {page: "0"}
    refused by: Page
    because: pages count from 1
    from: [Q10.6]
  case.page_with_spaces:
    title: A page with spaces around it
    caller: Bachi Peachy
    as: the mailbox owner
    start: two messages
    request: {page: " 1 "}
    learns: [{message id: "2"}, {message id: "1"}]
    then: inbox listed
    because: spaces at either end do not count
    from: [Q10.7]
  case.password_refused:
    title: The mail server refuses the password
    caller: Bachi Peachy
    as: the mailbox owner
    start: password refused
    request: {}
    answers: {the mail server: password refused}
    refused by: "They see · password refused"
    because: the app password is wrong or gone
    from: [Q10.8]
  case.no_answer:
    title: The mail server cannot be reached
    caller: Bachi Peachy
    as: the mailbox owner
    start: server closed
    request: {}
    answers: {the mail server: no answer}
    refused by: "They see · no answer"
    because: nobody can list what nobody can reach
    from: [Q10.9]
  case.stranger:
    title: A person without the role
    caller: Gomer Adams
    start: two messages
    request: {}
    shows: "Not authorized."
    refused by: no grant
    because: only the mailbox owner reads the mailbox
    from: [Q10.10]
```
