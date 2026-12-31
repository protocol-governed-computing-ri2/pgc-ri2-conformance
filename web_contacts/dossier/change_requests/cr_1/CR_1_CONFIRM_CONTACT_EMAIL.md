# CR_1 · Confirm contact email

## Non-authoritative

> CR_0 lets a person confirm a new address while their contact stands at registered. In CR_1 a contact can move on
> while the address waits.
>
> ## Problem statement · Confirm contact email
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
> None of its own.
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
> | `Q10.32` Bachi Peachy asked for a new address, and the administrator then accepted her KYC | Bachi Peachy, signed in with the new address, confirms it | Refused: "You cannot change your email at this stage." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Confirm contact email

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# One contact for each address: Two contacts must never hold the same current email or registration email.
# Registration email never changes: We must never change a contact's registration email.
# Address is proved first: A person must prove a contact's current email or registration email before we keep it.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.after_kyc:
    title: No address changes once KYC is decided
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits, accept_kyc/case.administrator_accepts]
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: We check · registered
    because: the contact no longer stands at registered, so the current email stays
    from: [Q10.32]
```
