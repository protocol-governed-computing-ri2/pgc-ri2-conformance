# CR_1 · Forget contact

## Non-authoritative

> A forget now reaches every member that keeps a record about the person.
>
> ## Problem statement · Forget contact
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
> `Q4.25` **What forget leaves.** Forget erases the contact's names, every email address, the KYC
> grounds and the wallet address. The addresses are free again. The contact keeps its id, its web
> wallet choice and the stage forgotten, which takes the place of deleted, and none of them names
> the person. The person reads "The contact is forgotten."
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.15` web_mail_client keeps no record about a person, so web_contacts asks it nothing.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.16` Forget | Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them | Erase some fields |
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
> | `Q10.4` Bachi Peachy at KYC accepted | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.10` Bachi Peachy at KYC rejected | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.20` Bachi Peachy a wallet holder | Bachi Peachy asks to be forgotten | Contact forgotten; a forget request to web_wallet, and one to web_shop |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `step.every_stage` · This amends CR_0's forget: it forgets a contact at every stage but forgotten, the four new stages too.

### What happens after the checks pass

1. `step.erase` · This amends CR_0's `step.delete`: web_contacts erases the contact as `policy.forget_frees` says, moves it to forgotten and announces `event.contact_forgotten`. The requests to the members start from that event, each in a run of its own.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | Contact forgotten | “The contact is forgotten.” | The contact moves to forgotten without any personal detail. web_contacts then asks web_wallet and web_shop to forget the person |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.kyc_rejected` | Bachi Peachy at KYC rejected as in `reject_kyc/case.administrator_rejects` | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.person_forgets` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | Bachi Peachy asks to be forgotten | `end.forgotten`; one forget request to each member |
| `case.administrator_forgets` | Gomer registered and completed as in `complete_registration/case.gomer_notice_sent` | The administrator forgets Gomer | `end.forgotten` |
| `case.notice_waits` | Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.notice_failed` | Bachi Peachy's notice failed as in `fail_notice/case.notice_not_sent` | The administrator forgets her | `end.forgotten` |
| `case.notice_uncertain` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | The administrator forgets her | `end.forgotten` |
| `case.changed_email` | Bachi Peachy registered, completed, then changed their email to `bachi.peachy+new@omnibachi.org` as in `confirm_contact_email/case.confirms` | The administrator forgets her | `end.forgotten` |
