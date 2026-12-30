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

### What the caller does

1. `input.start` · A shopper joins with one click, and enters nothing. The shop keeps web_contacts' reference for them, and they may then order.

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a shopper web_contacts vouches for: the shopkeeper, the warehouse, or a person with no wallet | “Only a person who holds a wallet may join.” |

### What happens after the checks pass

1. `step.keep` · The shop keeps the contact reference on a new customer, and announces `event.shop_joined`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.joined` | Shop joined | “Welcome to the shop. You may now order.” | A new customer at joined |
| `end.already_joined` | Refused, already joined | “You have already joined the shop.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.joins` | An empty shop | A wallet holder joins | `end.joined` |
| `case.joins_once` | The customer of `join_shop/case.joins` | The same person joins again | `end.already_joined` |
| `case.no_wallet` | An empty shop | A person with no wallet joins | `rule.permission` |
| `case.shopkeeper_may_not` | An empty shop | The shopkeeper joins | `rule.permission` |
| `case.second_person` | An empty shop | Another wallet holder joins | `end.joined` |
