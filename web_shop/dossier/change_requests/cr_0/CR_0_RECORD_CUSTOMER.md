# CR_0 · Record customer

## Non-authoritative

> A person reads a wallet address from their own wallets at web_wallet, and gives it to the shopkeeper.

## Authoritative

### What the caller does

1. `input.start` · The shopkeeper records a person who may order, by the wallet address the person gives. The shop keeps each wallet address once.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `wallet_address` | Wallet address | Text with a character other than a space | Yes | `rule.has_wallet_address` | `rule.has_wallet_address` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the shopkeeper asks | “Not authorized.” |
| `rule.has_wallet_address` | The wallet address is empty | “A customer needs a wallet address.” |
| `rule.already_recorded` | A customer has the wallet address, as `policy.same_record` says | “This customer is already recorded.” |

### What happens after the checks pass

1. `step.record` · The shop records the customer, and announces `event.customer_recorded`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.recorded` | Customer recorded | “The customer is recorded.” | A new customer |

### Test cases

1. `testing.defaults` · Each case starts independently from the shop that `testing.shop` describes, with the records its setup names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.records` | An empty shop | The shopkeeper records the customer who holds `7be2c41d` | `end.recorded` |
| `case.already_recorded` | The customer `7be2c41d` recorded | The shopkeeper records `7be2c41d` again | `rule.already_recorded` |
| `case.needs_wallet_address` | An empty shop | The shopkeeper records a customer with no wallet address | `rule.has_wallet_address` |
| `case.shopper_may_not` | An empty shop | A shopper records themselves | `rule.permission` |
