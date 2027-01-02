# CR_1 · List contacts

## Non-authoritative

> The list shows the KYC and wallet stages.
>
> ## Problem statement · List contacts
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
> None of its own.
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List contacts

# They see the contact card of each contact, at any stage but "forgotten", narrowed by the stage they give, the oldest first.
They see:
  category: Response
  sees:
    card: contact card
    of each: contact
    any stage but: [forgotten]
    narrowed by: [stage]
    order: the oldest first
  from: [Q4.4, Q4.8, Q4.17]

# ---- Shared rules that also apply ----
# Registration email never changes: We must never change a contact's registration email.
# Contact card: The contact card shows: first name, middle name, last name, current email, waiting email, registration email, web wallet, stage.
# Longest list: A list must never show more than 100 contacts.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.forgotten_not_listed:
    title: The list leaves out a forgotten person
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, register_contact/case.wallet_left_out, forget_contact/case.notice_waits]
    request: {}
    then: contacts listed
    learns: [the contact of register_contact/case.wallet_left_out]
    because: nobody looks for a person who is forgotten
```
