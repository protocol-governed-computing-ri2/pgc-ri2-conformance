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

### Rules

```yaml
workflow: Request wallet notice
why: web_wallet's enrollment starts the wallet notice.

# It starts when the answer to the service enroll from web_wallet is "user enrolled".
On its own · user enrolled:
  category: Trigger
  starts when:
    service: the service enroll from web_wallet
    answer: user enrolled
  because: the person's wallets are open, so we tell them
  from: [Q4.3, Q4.12]

They give:
  contact: {is: a contact, if left out: we refuse}

# The contact must be at "KYC accepted".
We check · KYC accepted:
  category: Guard
  must be at:
    record: contact
    stages: [KYC accepted]
  otherwise: "A late reply changes nothing."
  from: [Q4.12]

# The contact moves to "wallet notice pending".
# "wallet notice requested" is announced, with the contact.
# A wallet notice from web_mail_client is asked for, with the reference.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: wallet notice pending
  announced:
    event: wallet notice requested
    fields: [contact]
  asked:
    service: a wallet notice from web_mail_client
    fields: [reference]
  from: [Q4.12, Q4.13, Q6.9, Q8.15]

# ---- Shared rules that also apply ----
# Reference: A reference stands for one contact. Each other domain gets its own, and only we can tell which contact it names.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.user_enrolled:
    title: web_wallet's enrollment requests the wallet notice
    caller: web_wallet
    start: KYC accepted
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: wallet notice requested
    keeps: {stage: wallet notice pending}
    because: web_wallet opened the person's wallets
    from: [Q10.14]
  case.person_may_not_request:
    title: Only web_wallet requests the wallet notice
    caller: Bachi Peachy
    start: KYC accepted
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: only web_wallet's reply starts the wallet notice
    from: [Q10.15]
```
