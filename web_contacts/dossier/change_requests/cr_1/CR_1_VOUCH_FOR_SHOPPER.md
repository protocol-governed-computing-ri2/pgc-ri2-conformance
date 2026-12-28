# CR_1 · Vouch for shopper

## Non-authoritative

> web_shop learns only its own reference for a wallet holder.

## Authoritative

### What the caller does

1. `input.start` · The platform asks, on web_shop's behalf, whether the person who signed in holds a wallet. The request holds the sign-in name.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | The name the person signed in with | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_shop | “Not authorized.” |

### What happens after the checks pass

1. `step.find` · Find the wallet holder whose current email matches the name, ignoring case and repeated spaces. A person at wallet notice pending is not yet a wallet holder.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.vouched` | Shopper vouched for | web_shop's own reference for the person, or nothing for anyone but a wallet holder | Nothing. `event.shopper_vouched_for` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_shop asks about `bachi.peachy@omnibachi.org` | Shopper vouched for |
| `case.only_web_shop` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_wallet asks the same | `rule.permission` |
