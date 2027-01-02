# CR_0 · Forget a customer

## Non-authoritative

> When web_contacts forgets a person, no shop record names them any more.
>
> ## Problem statement · Forget a customer
>
> The [parent](CR_0_PARENT_WEB_SHOP.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.9` web_contacts, the contacts service, `DBAC_WEB_CONTACTS` | Asks the shop to forget a person web_contacts forgot | Learn whether the person was a customer |
>
> ### Q4 · How does the interaction start and end?
>
> `Q4.52` **Forget a customer.** When web_contacts forgets a person, it asks web_shop to forget
> them. The request holds web_contacts' own reference for the person, and nothing else. The shop
> erases the customer's contact reference, and forgotten is final. A person who returns joins again
> under a new reference.
>
> `Q4.53` The customer's orders stay on record, each with its unit and its stage. Nobody can name
> their customer. An unpaid order still expires.
>
> `Q4.54` The reply says settled, whether or not the person was a customer: "The shop holds nothing
> that names this person." A repeated request says settled too. The shop refuses anyone but
> web_contacts with "Not authorized."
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
> | `Q8.6` Workflow | `DBWF_FORGET_CUSTOMER`, with the public name `shop.forget` |
> | `Q8.7` Event | "settled" |
> | `Q8.8` Actor | `DBAC_WEB_CONTACTS` |
> | `Q8.9` Service | `forget`, which web_shop serves |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.68` The customer of Q10.37 | web_contacts asks the shop to forget `d4b81f37` | Settled |
> | `Q10.69` An empty shop | web_contacts asks the shop to forget `7a90c2ee` | Settled; nothing changes |
> | `Q10.70` The customer of Q10.37 | The shopkeeper asks to forget `d4b81f37` | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Forget a customer
why: When web_contacts forgets a person, no shop record names them any more.

# It starts when web_contacts asks for "forget", giving the contact reference, and we answer within 1 hour, while the asker goes on.
On its own · web_contacts asks:
  category: Trigger
  starts when:
    member: web_contacts
    request: forget
    fields: [contact reference]
    answer within: 1 hour
    the asker: goes on
  because: web_contacts forgot the person, and we trust that decision
  from: [Q3.9, Q4.52]

They give:
  customer:
    is: a customer
    by: contact reference
    if left out: we refuse
    means: web_contacts' own reference for the person

# The customer moves to "forgotten".
# The customer's contact reference is erased.
# "settled" is announced, with the customer.
Then, all or nothing:
  category: Action
  moves:
    record: customer
    stage: forgotten
  erased:
    record: customer
    fields: [contact reference]
  announced:
    event: settled
    fields: [customer]
  from: [Q4.52, Q8.7]

# They see "The shop holds nothing that names this person."
They see:
  category: Response
  says:
    words: "The shop holds nothing that names this person."
  from: [Q4.54]

# When we keep no such customer, they see "The shop holds nothing that names this person."
They see · unknown reference:
  category: Response
  says:
    no such: customer
    words: "The shop holds nothing that names this person."
  examples:
    7a90c2ee, who never joined: the same answer, and nothing changes
  from: [Q4.54, Q10.69]

# ---- Shared rules that also apply ----
# No reference in an announcement: An announcement must never carry a customer's contact reference.
# Nobody sees a contact reference: Nobody may see a customer's contact reference.
# With every workflow: No record is deleted · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.forgets:
    title: web_contacts forgets a person, and so does the shop
    caller: web_contacts
    start: one customer
    request: {customer: d4b81f37}
    then: settled
    keeps: {contact reference: nothing, stage: forgotten}
    shows: The shop holds nothing that names this person.
    because: nobody can tell any more who the customer was
    from: [Q10.68]
  case.forgets_after_an_order:
    title: A forgotten customer's orders stay on record
    caller: web_contacts
    start: ordered
    request: {customer: d4b81f37}
    then: settled
    keeps: {contact reference: nothing, stage: forgotten}
    shows: The shop holds nothing that names this person.
    because: the order names a customer whom nobody can name
    from: [Q4.53]
  case.not_a_customer:
    title: A person who never joined gets the same answer
    caller: web_contacts
    start: an empty shop
    request: {customer: 7a90c2ee}
    then: settled
    shows: The shop holds nothing that names this person.
    because: the answer never tells whether the person was a customer
    from: [Q10.69]
  case.asked_again:
    title: A second request gets the same answer
    caller: web_contacts
    start: forgotten
    request: {customer: d4b81f37}
    then: settled
    shows: The shop holds nothing that names this person.
    because: nothing here names the person any more
    from: [Q4.54]
  case.shopkeeper_refused:
    title: The shopkeeper forgets nobody
    caller: Isha Adams
    as: the shopkeeper
    start: one customer
    request: {customer: d4b81f37}
    refused by: no grant
    shows: Not authorized.
    because: only web_contacts asks the shop to forget
    from: [Q10.70]
```
