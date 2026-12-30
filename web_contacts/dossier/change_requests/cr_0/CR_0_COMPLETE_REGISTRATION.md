# CR_0 · Complete registration

## Non-authoritative

> A sent notice completes the registration.
>
> ## Problem statement · Complete registration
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
> 1. `Q4.31` **Complete.** When web_mail_client replies that the notice was sent, the contact moves to
>    registered, and web_contacts announces "registration completed".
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
> | `Q8.22` Workflow | `DBWF_COMPLETE_REGISTRATION` |
> | `Q8.28` Event | "registration completed" |
> | `Q8.36` Public name | `contacts.complete_registration` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.31` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
> | `Q10.32` Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
> | `Q10.33` Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies that the notice was sent, web_contacts completes the registration of the contact the request was about.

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
| `end.completed` | Registration completed | Accepted | The contact moves to registered. `event.registration_completed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_sent` | Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
| `case.gomer_notice_sent` | Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered |
| `case.person_may_not_complete` | Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | `rule.permission` |
