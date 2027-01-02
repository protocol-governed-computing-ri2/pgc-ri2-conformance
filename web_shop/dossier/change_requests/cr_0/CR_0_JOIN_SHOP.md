# CR_0 · Join the shop

## Non-authoritative

> A wallet holder joins once, with one click.
>
> ## Problem statement · Join the shop
>
> The [parent](CR_0_PARENT_WEB_SHOP.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.41` **Join the shop.** A wallet holder joins once, with one click. The shop keeps
>    web_contacts' reference for them, and they may then order.
> 2. `Q4.42` A person nobody vouches for cannot join: "Only a person who holds a wallet may join." A
>    person who joined before hears "You have already joined the shop."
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
> | `Q10.37` An empty shop | A wallet holder joins | Welcome to the shop. You may now order. |
> | `Q10.38` The customer of Q10.37 | The same person joins again | Refused: "You have already joined the shop." |
> | `Q10.39` An empty shop | A person with no wallet joins | Refused: "Only a person who holds a wallet may join." |
> | `Q10.40` An empty shop | The shopkeeper joins | Refused: "Only a person who holds a wallet may join." |
> | `Q10.46` An empty shop | Another wallet holder joins | Welcome to the shop. You may now order. |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Join the shop
why: A wallet holder joins once, with one click.

# A shopper may join the shop only when they signed in with its contact reference.
Who may · shopper:
  category: Grant
  may:
    who: a shopper
    workflow: join the shop
    signed in with: contact reference
  otherwise: "Only a person who holds a wallet may join."
  because: web_contacts vouches for a wallet holder, and the shop trusts that
  from: [Q2.5, Q3.5, Q4.41, Q4.42]

# A shopper may learn that another customer holds the same contact reference.
Who may learn · shopper:
  category: Grant
  may learn:
    who: a shopper
    another: customer
    same: contact reference
  because: the shopper learns that they can order at once
  from: [Q4.42]

# A new customer is saved, at "joined", with the contact reference.
# "shop joined" is announced, with the customer.
Then, all or nothing:
  category: Action
  saved:
    record: customer
    stage: joined
    fields: [contact reference]
  announced:
    event: shop joined
    fields: [customer]
  from: [Q4.41, Q7.1, Q8.5]

# They see "Welcome to the shop. You may now order."
They see:
  category: Response
  says:
    words: "Welcome to the shop. You may now order."
  from: [Q10.37]

# ---- Shared rules that also apply ----
# One customer for each person: Two customers must never hold the same contact reference.
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.joins:
    title: A wallet holder joins the shop
    caller: Bachi Peachy
    known as: d4b81f37
    start: an empty shop
    request: {}
    then: shop joined
    keeps: {contact reference: d4b81f37, stage: joined}
    shows: Welcome to the shop. You may now order.
    because: web_contacts vouches for them
    from: [Q10.37]
  case.twice:
    title: Nobody joins twice
    caller: Bachi Peachy
    known as: d4b81f37
    start: one customer
    request: {}
    refused by: One customer for each person
    shows: You have already joined the shop.
    because: they may order at once
    from: [Q10.38]
  case.no_wallet:
    title: A person with no wallet cannot join
    caller: nobody
    start: an empty shop
    request: {}
    refused by: no grant
    shows: Only a person who holds a wallet may join.
    because: nobody vouches for them
    from: [Q10.39]
  case.shopkeeper_refused:
    title: The shopkeeper joins as themselves, and never in the role
    caller: Isha Adams
    as: the shopkeeper
    start: an empty shop
    request: {}
    refused by: no grant
    shows: Only a person who holds a wallet may join.
    because: a role holds no wallet
    from: [Q10.40]
  case.second_person:
    title: Another wallet holder joins too
    caller: Bachi
    known as: 7a90c2ee
    start: one customer
    request: {}
    then: shop joined
    keeps: {contact reference: 7a90c2ee, stage: joined}
    shows: Welcome to the shop. You may now order.
    because: no customer has this reference
    from: [Q10.46]
```
