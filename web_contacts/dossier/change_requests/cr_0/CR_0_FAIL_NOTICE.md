# CR_0 · Fail notice

## Non-authoritative

> A notice that was not sent fails.
>
> ## Problem statement · Fail notice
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
> 1. `Q4.32` **Fail.** When web_mail_client replies not sent, no address or refused, or no reply comes
>    within the notice deadline (Q4.42), the contact moves to notice failed.
>
> `Q4.41` **Values.**
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.42` Notice deadline | 900 seconds after registration or a retry |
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
> | `Q8.23` Workflow | `DBWF_FAIL_NOTICE` |
> | `Q8.29` Event | "notice failed" |
> | `Q8.37` Public name | `contacts.fail_notice` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.34` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed |
> | `Q10.35` Bachi Peachy registered, awaiting notice | The administrator fails the notice | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies not sent, no address or refused, or no reply comes within `setting.notice_deadline`, the contact moves to notice failed.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client or the notice deadline | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.failed` | Notice failed | Accepted | The contact moves to notice failed. `event.notice_failed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_not_sent` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed |
| `case.administrator_may_not_fail` | Bachi Peachy registered, awaiting notice | The administrator fails the notice | `rule.permission` |
