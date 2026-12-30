# CR_0 · Retry notice

## Non-authoritative

> The administrator retries a failed notice.
>
> ## Problem statement · Retry notice
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.34` **Retry.** The contacts administrator retries a failed notice. The contact moves back to
>    awaiting notice, and web_contacts asks for a new notice.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> None of its own.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.25` Workflow | `DBWF_RETRY_NOTICE` |
> | `Q8.31` Event | "notice retried" |
> | `Q8.39` Public name | `contacts.retry_notice` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.37` Bachi Peachy's notice failed | The administrator retries it | Awaiting notice again; a new notice request |
> | `Q10.38` Bachi Peachy's notice failed | Bachi Peachy retries it | Refused: "Not authorized." |
> | `Q10.39` Bachi Peachy registered, awaiting notice | The administrator retries the notice | Refused: "Only a failed notice is retried." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator retries a failed notice. The contact moves back to awaiting notice, and web_contacts asks web_mail_client for a new notice.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.retried` | Notice retried | “The notice is on its way again.” | The contact moves to awaiting notice, and a new notice request goes out. `event.notice_retried` is announced |
| `end.not_failed` | Refused, notice not failed | “Only a failed notice is retried.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_retries` | Bachi Peachy's notice failed as in `fail_notice/case.notice_not_sent` | The administrator retries it | Awaiting notice again; a new notice request |
| `case.person_may_not_retry` | Bachi Peachy's notice failed as in `fail_notice/case.notice_not_sent` | Bachi Peachy retries it | `rule.permission` |
| `case.pending_not_retried` | Bachi Peachy registered, awaiting notice | The administrator retries the notice | `end.not_failed` |
