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

### Rules

```yaml
workflow: Complete wallet notice
why: A sent wallet notice makes a wallet holder.

# It starts when the answer to a wallet notice from web_mail_client is "notice sent".
On its own · notice sent:
  category: Trigger
  starts when:
    service: a wallet notice from web_mail_client
    answer: notice sent
  because: the person knows that their wallets are open once the notice reaches them
  from: [Q4.15]

They give:
  contact: {is: a contact, if left out: we refuse}

# The contact must be at "wallet notice pending".
We check · wallet notice pending:
  category: Guard
  must be at:
    record: contact
    stages: [wallet notice pending]
  otherwise: "A late reply changes nothing."
  from: [Q4.15]

# The contact moves to "wallet holder".
# "wallet notice sent" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: wallet holder
  announced:
    event: wallet notice sent
    fields: [contact]
  from: [Q4.15, Q8.16]

# ---- Shared rules that also apply ----
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.notice_sent:
    title: A sent wallet notice makes a wallet holder
    caller: web_mail_client
    start: wallet notice pending
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: wallet notice sent
    keeps: {stage: wallet holder}
    because: the wallet notice reached the person
    from: [Q10.16]
  case.person_may_not_complete:
    title: Only web_mail_client completes the wallet notice
    caller: Bachi Peachy
    start: wallet notice pending
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: only the wallet notice's reply completes it
    from: [Q10.17]
```
