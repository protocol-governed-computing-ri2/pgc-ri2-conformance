# CR_2_DIFF_WEB_SHOP

identity: `web_shop::DOMAIN_LEDGER_WEB_SHOP` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 2
predecessor: `6349dc2fc6f9d39a7ac8e129eb9ef89509f73941260819b03a2065e39ac10746` · baseline `94cdd9b4b065de7410c09d900102eee2c1ad0a079bbabae29707629ee9bd6267`

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: The shop takes customers' orders, so its owner decides every change to its rules.
  owner: bachipeachy@gmail.com
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: shopkeeper
  kind: role
  identified_by: the sign-in name of a person who holds the role shopkeeper, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
- actor: shopper
  kind: person
  signs_in_through:
    from: web_contacts
    service: shopper
  identified_by: web_contacts' reference for them, which the platform gives in place of their sign-in name. The service reads that reference and never grants it.
- actor: warehouse
  kind: role
  apart_from:
    - shopkeeper
  identified_by: the sign-in name of a person who holds the role warehouse, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: add item
  actors:
    - shopkeeper
  when: actor.role == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper changes the catalog
- operation: add unit
  actors:
    - shopkeeper
  when: actor.role == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper stocks the shelf
- operation: place order
  actors:
    - shopper
  account: true
  when: actor.role == 'shopper'
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only a customer orders, and the order is theirs alone
- operation: pay order
  actors:
    - shopper
  account: true
  when: actor.role == 'shopper'
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a customer pays for their own order
- operation: pick order
  actors:
    - warehouse
  when: actor.role == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse picks
- operation: ship order
  actors:
    - warehouse
  when: actor.role == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse ships by hand, when the shop has not already shipped the order
- operation: cancel order
  actors:
    - shopper
  account: true
  when: actor.role == 'shopper'
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a customer may cancel their own order until they pay
- operation: view unit
  actors:
    - shopkeeper
    - shopper
    - warehouse
  when: actor.role == 'shopkeeper' || actor.role == 'shopper' || actor.role == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: anyone who gives a name may see a unit
- operation: join shop
  actors:
    - shopper
  account: true
  when: actor.role == 'shopper'
  refuses_with: Only a person who holds a wallet may join.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: web_contacts vouches for a wallet holder, and the shop trusts that
- operation: expire order
  actors:
    - shopkeeper
  when: actor.role == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the shopkeeper may free a unit by hand before the hour does
- operation: list orders
  actors:
    - shopkeeper
    - warehouse
  when: actor.role == 'shopkeeper' || actor.role == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: the warehouse finds what to pick, and the shopkeeper sees what sold
- operation: list my orders
  actors:
    - shopper
  account: true
  when: actor.role == 'shopper'
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: a customer sees only their own orders
```
