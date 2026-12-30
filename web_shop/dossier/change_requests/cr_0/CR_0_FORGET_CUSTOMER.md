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

### What the caller does

1. `input.start` · When web_contacts forgets a person, it asks web_shop to forget them. The request holds web_contacts' own reference for the person, and nothing else. web_shop trusts that decision.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `customer` | Contact reference | Text, compared exactly with the customer's contact reference | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_contacts asks | “Not authorized.” |

### What happens after the checks pass

1. `step.erase` · The shop finds the customer who holds the reference, erases it, moves the customer to forgotten, and announces `event.settled`.
2. `step.orders_stay` · The customer's orders stay on record, each with its unit and its stage. Nobody can name their customer. An unpaid order still expires after `setting.payment_wait`.
3. `step.reply` · The reply says settled, whether or not the person was a customer. A repeated request says settled too.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.settled` | Settled | “The shop holds nothing that names this person.” | The customer, when there is one, moves to forgotten without its contact reference |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.forgets` | The customer of `join_shop/case.joins` | web_contacts asks the shop to forget `d4b81f37` | `end.settled` |
| `case.never_joined` | An empty shop | web_contacts asks the shop to forget `7a90c2ee` | `end.settled`; nothing changes |
| `case.shopkeeper_may_not` | The customer of `join_shop/case.joins` | The shopkeeper asks to forget `d4b81f37` | `rule.permission` |
| `case.forgotten_may_not_order` | A unit on the shelf, and the customer of `case.forgets`, forgotten | The person orders the unit | `place_order/rule.permission` |
