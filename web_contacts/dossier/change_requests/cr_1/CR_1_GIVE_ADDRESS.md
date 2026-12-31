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

### Rules

```yaml
workflow: Give address

# The contact must be at "awaiting notice" or "wallet notice pending".
We check · pending notice:
  category: Guard
  must be at:
    record: contact
    stages: [awaiting notice, wallet notice pending]
  otherwise: "notice not pending"
  examples:
    a contact whom we forgot while the notice waited: refused
  from: [Q4.14]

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
  case.forgotten_person:
    title: No address for a forgotten person
    caller: web_mail_client
    after: [register_contact/case.wants_wallet, forget_contact/case.notice_waits]
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: We check · pending notice
    because: the contact is forgotten, so no notice is pending for it
    from: [Q4.14]
  case.wallet_notice_pending:
    title: web_mail_client gets the address for a wallet notice
    caller: web_mail_client
    start: wallet notice pending
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: address given
    learns: bachi.peachy@omnibachi.org
    because: the contact's wallet notice is pending
    from: [Q10.18]
```
