# CR_1 · Verify person

## Non-authoritative

> A KYC decision keeps the person registered for other members.
>
> ## Problem statement · Verify person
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
> | `Q10.5` Bachi Peachy at KYC accepted | A member verifies `bachi.peachy@omnibachi.org` | Registered |
> | `Q10.9` Bachi Peachy at KYC rejected | A member verifies `bachi.peachy@omnibachi.org` | Registered |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Verify person

# The answer is whether the contact is at "registered", "KYC accepted", "KYC rejected", "wallet notice pending" or "wallet holder".
They see · registered:
  category: Response
  answers:
    value: >-
      whether the contact is at "registered", "KYC accepted", "KYC rejected", "wallet notice pending" or "wallet
      holder"
  examples:
    an address that nobody registered: "no"
    a contact whose notice waits, failed or is uncertain: "no"
    a contact whose KYC was rejected: "yes"
  from: [Q4.4, Q4.8, Q4.17]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.kyc_accepted:
    title: A member verifies a person at KYC accepted
    caller: web_fun
    start: KYC accepted
    request: {contact: bachi.peachy@omnibachi.org}
    then: person verified
    learns: "yes"
    because: KYC accepted counts as registered
    from: [Q10.5]
  case.kyc_rejected:
    title: A member verifies a person at KYC rejected
    caller: web_fun
    start: KYC rejected
    request: {contact: bachi.peachy@omnibachi.org}
    then: person verified
    learns: "yes"
    because: KYC rejected counts as registered
    from: [Q10.9]
```
