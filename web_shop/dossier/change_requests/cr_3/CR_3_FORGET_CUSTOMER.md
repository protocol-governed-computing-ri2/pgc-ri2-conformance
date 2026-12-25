# CR_3 · Forget a customer

## Non-authoritative

> When web_contacts forgets a person, no shop record names them any more.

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

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.forgets` | The customer of `join_shop/case.joins` | web_contacts asks the shop to forget `d4b81f37` | `end.settled` |
| `case.never_joined` | An empty shop | web_contacts asks the shop to forget `7a90c2ee` | `end.settled`; nothing changes |
| `case.shopkeeper_may_not` | The customer of `join_shop/case.joins` | The shopkeeper asks to forget `d4b81f37` | `rule.permission` |
| `case.forgotten_may_not_order` | A unit on the shelf, and the customer of `case.forgets`, forgotten | The person orders the unit | `place_order/rule.permission` |
