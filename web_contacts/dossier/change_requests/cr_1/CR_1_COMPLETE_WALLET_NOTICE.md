# CR_1 · Complete wallet notice

## Non-authoritative

> A sent wallet notice makes a wallet holder.
>
> ## Problem statement · Complete wallet notice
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
> 1. `Q4.15` **Complete the wallet notice.** web_mail_client's reply "notice sent" moves the contact
>    from wallet notice pending to wallet holder. Every other reply leaves the contact at wallet
>    notice pending, and the administrator sees that stage in the list.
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
> | `Q8.14` Workflow | `DBWF_COMPLETE_WALLET_NOTICE` |
> | `Q8.16` Event | "wallet notice sent" |
> | `Q8.18` Public name | `contacts.complete_wallet_notice` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.16` Bachi Peachy at wallet notice pending | web_mail_client replies that the notice was sent | Wallet holder |
> | `Q10.17` Bachi Peachy at wallet notice pending | Bachi Peachy completes her own wallet notice | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_mail_client replies "notice sent" to the wallet notice, web_contacts moves the contact to wallet holder.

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
| `end.sent` | Wallet notice sent | Accepted | The contact moves to wallet holder. `event.wallet_notice_sent` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.notice_sent` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | web_mail_client replies that the notice was sent | Wallet holder |
| `case.person_may_not_complete` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | Bachi Peachy completes her own wallet notice | `rule.permission` |
