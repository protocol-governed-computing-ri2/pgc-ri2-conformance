# CR_1 · Join the shop

## Non-authoritative

> A wallet holder joins once, with one click.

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

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.joins` | An empty shop | A wallet holder joins | `end.joined` |
| `case.joins_once` | The customer of `join_shop/case.joins` | The same person joins again | `end.already_joined` |
| `case.no_wallet` | An empty shop | A person with no wallet joins | `rule.permission` |
| `case.shopkeeper_may_not` | An empty shop | The shopkeeper joins | `rule.permission` |
| `case.second_person` | An empty shop | Another wallet holder joins | `end.joined` |
