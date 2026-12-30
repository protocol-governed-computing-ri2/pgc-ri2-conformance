# CR_1 · Give address

## Non-authoritative

> The wallet notice gets its address the same way.
>
> ## Problem statement · Give address
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.14` web_mail_client asks web_contacts for the address at send time, as it does for the
>    registration notice. web_contacts gives it for a contact at awaiting notice or wallet notice
>    pending.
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
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.18` Bachi Peachy at wallet notice pending | web_mail_client asks for her address | Address given |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `step.wallet_notice` · This amends CR_0's give address: web_contacts gives the address for a contact awaiting its notice or at wallet notice pending.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wallet_notice_pending` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | web_mail_client asks for her address | Her current email |
