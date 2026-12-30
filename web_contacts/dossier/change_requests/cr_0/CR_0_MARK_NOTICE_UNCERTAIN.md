# CR_0 · Mark notice uncertain

## Non-authoritative

> A lost answer leaves the notice uncertain.
>
> ## Problem statement · Mark notice uncertain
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
> 1. `Q4.33` **Uncertain.** When web_mail_client replies that the mail server's answer was lost, the
>    contact moves to notice uncertain. Nobody sends that notice again on their own.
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
> | `Q8.24` Workflow | `DBWF_MARK_NOTICE_UNCERTAIN` |
> | `Q8.30` Event | "notice uncertain" |
> | `Q8.38` Public name | `contacts.mark_notice_uncertain` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.36` Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain |
> | `Q10.46` Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies that the mail server's answer was lost, the contact moves to notice uncertain. Nobody sends that notice again on their own.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.uncertain` | Notice uncertain | Accepted | The contact moves to notice uncertain. `event.notice_uncertain` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.answer_lost` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain |
| `case.administrator_may_not_mark` | Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | `rule.permission` |
