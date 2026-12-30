# CR_1 · Request wallet notice

## Non-authoritative

> web_wallet's enrollment starts the wallet notice.
>
> ## Problem statement · Request wallet notice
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
> 1. `Q4.3` web_contacts keeps web_wallet's reply in its trail. The reply "user enrolled" starts the
>    wallet notice (Q4.12).
> 2. `Q4.12` **Request the wallet notice.** web_wallet replies "user enrolled" once it opens a person's
>    wallets. That reply moves the contact from KYC accepted to wallet notice pending.
> 3. `Q4.13` In the same commit, web_contacts asks web_mail_client to send the wallet notice. The
>    request holds web_contacts' own reference for the person, and nothing else. web_mail_client
>    chooses the words.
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
> | `Q8.13` Workflow | `DBWF_REQUEST_WALLET_NOTICE` |
> | `Q8.15` Event | "wallet notice requested" |
> | `Q8.17` Public name | `contacts.request_wallet_notice` |
>
> ### Q10 · Can you give examples?
>
> `Q10.13` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.14` Bachi Peachy at KYC accepted | web_wallet replies that it enrolled her | Wallet notice pending; a wallet notice request to web_mail_client |
> | `Q10.15` Bachi Peachy at KYC accepted | Bachi Peachy requests her own wallet notice | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_wallet replies "user enrolled", web_contacts moves the contact the enrollment was about to wallet notice pending, and asks web_mail_client for the wallet notice in the same commit.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_wallet | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.requested` | Wallet notice requested | Accepted | The contact moves to wallet notice pending, and a wallet notice request goes to web_mail_client. `event.wallet_notice_requested` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.user_enrolled` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | web_wallet replies that it enrolled her | Wallet notice pending; a wallet notice request to web_mail_client |
| `case.person_may_not_request` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy requests her own wallet notice | `rule.permission` |
