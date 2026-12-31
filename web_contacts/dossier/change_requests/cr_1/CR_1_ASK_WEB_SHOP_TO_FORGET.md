# CR_1 · Ask web_shop to forget

## Non-authoritative

> web_shop keeps a record under web_contacts' reference for the person, so it must forget them too.
>
> ## Problem statement · Ask web_shop to forget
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
workflow: Ask web_shop to forget
why: web_shop keeps a record under our reference for the person, so it must forget them too.

# The contacts administrator may ask web_shop to forget.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: ask web_shop to forget
  because: the administrator answers for a missing reply, and may ask again
  from: [Q3.5, Q4.28]

# It starts when "contact forgotten" is announced.
On its own · contact forgotten:
  category: Trigger
  starts when:
    event: contact forgotten
  because: web_shop keeps a record under our reference for the person, so it must forget them too
  from: [Q4.18, Q7.5]

They give:
  contact: {is: a contact, if left out: we refuse, means: the contact id of a forgotten contact}
  member: {is: text, if left out: web_shop, means: "the member to ask, web_shop when it is left out"}

# The member must be web_shop.
We check · member:
  category: Guard
  must be:
    entry: member
    value: web_shop
  otherwise: "This operation asks only web_shop."

# The contact must be at "forgotten".
We check · forgotten:
  category: Guard
  must be at:
    record: contact
    stages: [forgotten]
  otherwise: "No forgotten contact has this id."
  from: [Q4.18]

# A new forget request is saved, at "asked", with the contact and the member.
# "web_shop asked" is announced, with the forget request.
# The service forget from web_shop is asked for, with the reference.
Then, all or nothing:
  category: Action
  saved:
    record: forget request
    stage: asked
    fields: [contact, member]
  announced:
    event: web_shop asked
    fields: [forget request]
  asked:
    service: the service forget from web_shop
    fields: [reference]
  from: [Q4.18, Q4.26, Q6.2, Q6.10, Q8.25]

# They see "web_shop is asked to forget this person."
They see:
  category: Response
  says:
    words: "web_shop is asked to forget this person."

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
  case.asks_again:
    title: The administrator asks web_shop again
    caller: Bhash Ganti
    as: the contacts administrator
    start: forgotten
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: web_shop asked
    keeps: {stage: asked, member: web_shop}
    because: the administrator answers for a missing reply, and may ask again
    from: [Q4.28]
  case.still_registered:
    title: web_shop is not asked about a registered person
    caller: Bhash Ganti
    as: the contacts administrator
    start: registered
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: We check · forgotten
    because: web_contacts asks a member to forget only a person it forgot itself
    from: [Q4.18]
  case.other_member:
    title: The workflow asks only web_shop
    caller: Bhash Ganti
    as: the contacts administrator
    start: forgotten
    request: {contact: the contact of register_contact/case.wants_wallet, member: web_wallet}
    refused by: We check · member
    because: each member has a workflow of its own
  case.person_may_not_ask:
    title: A person may not ask web_shop to forget somebody
    caller: Bachi Peachy
    start: forgotten
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: only the contacts administrator asks by hand
    from: [Q4.28]
```
