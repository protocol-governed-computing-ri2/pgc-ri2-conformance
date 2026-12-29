# CR_0_FULL_DOMAIN_LEDGER_WEB_SHOP

identity: `web_shop::DOMAIN_LEDGER_WEB_SHOP` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 0

## P. Problem

### Front office: the end user's view

### P-1 · domain · Is this a new domain or a change to an existing one, and what is it called?
`value` · seeds the domain profile · traces `6c` §10, DP-6
fields: `change`, either `new` or `existing`; `name`, suggested for a new domain
```yaml
change: new
name: web_shop
```

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: A small online shop on one machine, made to test how a process waits. The shopkeeper lists items and puts units of them on the shelf. A shopper orders one unit and pays for it, the warehouse picks it, and the shop ships it as soon as it is picked. An order left unpaid for an hour cancels itself, and its unit may be ordered again. Each unit sells once. Only a person who holds a wallet shops: web_contacts vouches for them when they sign in, under its own reference, and the shop never learns who they are. A person joins the shop once, and then pays for, cancels and sees only their own orders.
leaves_out:
  - Real payment, which a later change takes from the customer's wallet.
  - A list of the units for sale.
  - Accounts and carts.
  - An order of several units, refunds and returns.
  - Picking before payment.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `through`, such as a web page; `enters`; `sees`; `updates`; `messages`
```yaml
- through: a web page
  enters:
    title: the item's title
    price: the item's price
  sees: one status
  updates: lists an item
  messages:
    - An item needs a title.
    - A price is a whole number of pence, such as 2400.
    - Not authorized.
    - The item is listed.
    - This item is already in the catalog.
- through: a web page
  enters:
    item: the item's id
    barcode: the unit's barcode
  sees: one status
  updates: puts a unit on the shelf
  messages:
    - A unit needs a barcode.
    - Not authorized.
    - The unit is on the shelf.
    - No item of the catalog has this id.
    - A unit already has this barcode.
- through: a web page
  enters:
    unit: the unit's id
  sees: one status
  updates: orders the unit
  messages:
    - Only a customer may do this. Join the shop first.
    - The unit is ordered for you.
    - No unit has this id.
    - This unit is already ordered.
- through: a web page
  enters:
    order: the order's id
  sees: one status
  updates: pays for the order
  messages:
    - Only a customer may do this. Join the shop first.
    - The order is paid.
    - You have no such order.
    - The order is not awaiting payment.
- through: a web page
  enters:
    order: the order's id
  sees: one status
  updates: picks the order
  messages:
    - Not authorized.
    - The order is picked.
    - No order has this id.
    - The order is not paid.
- through: a web page
  enters:
    order: the order's id
  sees: one status
  updates: ships the order
  messages:
    - Not authorized.
    - The order is shipped.
    - No order has this id.
    - The order is not picked.
- through: a web page
  enters:
    order: the order's id
  sees: one status
  updates: cancels the order, so the unit may be ordered again
  messages:
    - Only a customer may do this. Join the shop first.
    - The order is cancelled.
    - You have no such order.
    - The order is not awaiting payment.
- through: a web page
  enters:
    unit: the unit's id
  sees: the unit's item and barcode
  updates: nothing
  messages:
    - Not authorized.
    - No unit has this id.
- through: a web page
  enters: {}
  sees: one status
  updates: makes the person a customer
  messages:
    - Only a person who holds a wallet may join.
    - Welcome to the shop. You may now order.
    - You have already joined the shop.
- through: a web page
  enters:
    order: the order's id
  sees: one status
  updates: cancels the order, so the unit may be ordered again
  messages:
    - Not authorized.
    - The order is expired.
    - No order has this id.
    - The order is not awaiting payment.
- through: a web page
  enters:
    stage: a stage, or nothing for every order
  sees: each order with its id, unit and stage, and never its customer
  updates: nothing
  messages:
    - Not authorized.
- through: a web page
  enters:
    stage: a stage, or nothing for every order
  sees: their own orders, each with its id, unit and stage
  updates: nothing
  messages:
    - Only a customer may do this. Join the shop first.
- through: a request from web_contacts
  enters:
    customer: web_contacts' own reference for the person
  sees: the outcome, and nothing else
  updates: erases the customer's contact reference
  messages:
    - Not authorized.
    - The shop holds nothing that names this person.
```

### Back office: the support staff's view

### P-4 · platform_support · What do support staff need from the platform to run the domain?
`many` · seeds requests to the platform lanes · traces `3e`, `industry`
fields: `need`, such as a console log for troubleshooting; `for`; `kept`
```yaml
- need: the platform's debug log: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome and result class. The log holds no inputs, results or caller names
  for: troubleshooting
  kept: as long as the platform's debug log keeps it
```

### P-5 · application_support · What does the domain keep or do for support staff that the end user never sees?
`many` · seeds `DBCS` · traces `6c` §5 (its stores), §6
fields: `need`, `keeps`, `reviewed_by`, `removed_by`
```yaml
- need: the activity trail
  keeps: every request, answered or refused, with no contact reference
  reviewed_by: support staff
  removed_by: nobody; the trail keeps every entry
```

## B. Boundary

### B-1 · owner · Who decides this ledger?
`value` · seeds the domain profile · traces `6c` §3
fields: `owner`
```yaml
owner: the web_shop domain owner
```

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: The shop takes customers' orders, so its owner decides every change to its rules.
  owner: owner@omnibachi.org
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC`, `DEID` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (another member of the federation, which never calls by command); `identified_by`, the method by which the platform knows them, one of `a mailed link`, `a member's key`, `a sign-in through a member` or `a declared name`; `signs_in_through`, for a sign-in through a member, that member and its service, `from` and `service`, so the domain sees the caller only under the reference that service gives; `proves`, the facts about the caller that the method proves, among `controls the address`, `holds the key` and `one principal per person`, or `[]` for a declared name; `lasts`, how long one identification lasts, and what ends it; `trusts`, what the method takes on trust: `covers`, `looked_at`, what the owner looked at before they decided to trust it, and `look_again`, when to look again
```yaml
- actor: shopkeeper
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when an order moves money
- actor: shopper
  kind: person
  signs_in_through:
    from: web_contacts
    service: shopper
  identified_by: a sign-in through a member
  proves:
    - controls the address
  lasts: one request. The platform asks web_contacts each time
  trusts:
    covers: web_contacts names the right person
    looked_at: web_contacts proves an address with a mailed link, and one contact holds each address
    look_again: when web_contacts changes how it knows people
- actor: warehouse
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when an order moves money
- actor: web_contacts
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
```

### B-5 · authorization · Who may start each operation, and what must the platform know about them?
`many` · seeds `DPCN`, `DBWF` · traces `2e`, `6c` §5
fields: `operation`; `actors`, each person and role that may command the operation, and each member whose request or reply starts it (O-6); `needs`, for an operation a person or a role may command, the facts about the caller that the platform must have proved, in the words of B-4's `proves`; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state operation checks (`3f` §4); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: add item
  actors:
    - shopkeeper
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper changes the catalog
- operation: add unit
  actors:
    - shopkeeper
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper stocks the shelf
- operation: place order
  actors:
    - shopper
  needs:
    - controls the address
  account: true
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only a customer orders, and the order is theirs alone
- operation: pay order
  actors:
    - shopper
  needs:
    - controls the address
  account: true
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a customer pays for their own order
- operation: pick order
  actors:
    - warehouse
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse picks
- operation: ship order
  actors:
    - warehouse
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse ships by hand, when the shop has not already shipped the order
- operation: cancel order
  actors:
    - shopper
  needs:
    - controls the address
  account: true
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a customer may cancel their own order until they pay
- operation: view unit
  actors:
    - shopkeeper
    - shopper
    - warehouse
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: the shopkeeper, the warehouse and every shopper web_contacts vouches for may see a unit
- operation: join shop
  actors:
    - shopper
  needs:
    - controls the address
  account: true
  refuses_with: Only a person who holds a wallet may join.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: web_contacts vouches for a wallet holder, and the shop trusts that
- operation: expire order
  actors:
    - shopkeeper
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the shopkeeper may free a unit by hand before the hour does
- operation: list orders
  actors:
    - shopkeeper
    - warehouse
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: the warehouse finds what to pick, and the shopkeeper sees what sold
- operation: list my orders
  actors:
    - shopper
  needs:
    - controls the address
  account: true
  refuses_with: Only a customer may do this. Join the shop first.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: a customer sees only their own orders
- operation: forget customer
  actors:
    - web_contacts
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only web_contacts forgets a person, when it forgets the contact
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `operation`, `public_name`, `result_classes`, each outcome with its result class; `says`, for an outcome a rule or the authorization does not refuse, the sentence a person sees (P-3); `adds`, for such an outcome, the words its sentence gains when a condition in CEL over the inputs holds, each with `when` and `words`
```yaml
- operation: add item
  public_name: shop.add_item
  result_classes:
    item added: accepted
    refused, title in use: refused
    refused: refused
  says:
    item added: The item is listed.
    refused, title in use: This item is already in the catalog.
- operation: add unit
  public_name: shop.add_unit
  result_classes:
    unit added: accepted
    refused, item not listed: refused
    refused, barcode in use: refused
    refused: refused
  says:
    unit added: The unit is on the shelf.
    refused, item not listed: No item of the catalog has this id.
    refused, barcode in use: A unit already has this barcode.
- operation: place order
  public_name: shop.place_order
  result_classes:
    order placed: accepted
    refused, unit not stocked: refused
    refused, unit already ordered: refused
    refused: refused
  says:
    order placed: The unit is ordered for you.
    refused, unit not stocked: No unit has this id.
    refused, unit already ordered: This unit is already ordered.
- operation: pay order
  public_name: shop.pay_order
  result_classes:
    order paid: accepted
    refused, order unknown: refused
    refused, not awaiting payment: refused
    refused: refused
  says:
    order paid: The order is paid.
    refused, order unknown: You have no such order.
    refused, not awaiting payment: The order is not awaiting payment.
- operation: pick order
  public_name: shop.pick_order
  result_classes:
    order picked: accepted
    refused, order unknown: refused
    refused, not paid: refused
    refused: refused
  says:
    order picked: The order is picked.
    refused, order unknown: No order has this id.
    refused, not paid: The order is not paid.
- operation: ship order
  public_name: shop.ship_order
  result_classes:
    order shipped: accepted
    refused, order unknown: refused
    refused, not picked: refused
    refused: refused
  says:
    order shipped: The order is shipped.
    refused, order unknown: No order has this id.
    refused, not picked: The order is not picked.
- operation: cancel order
  public_name: shop.cancel_order
  result_classes:
    order cancelled: accepted
    refused, order unknown: refused
    refused, not awaiting payment: refused
    refused: refused
  says:
    order cancelled: The order is cancelled.
    refused, order unknown: You have no such order.
    refused, not awaiting payment: The order is not awaiting payment.
- operation: view unit
  public_name: shop.view_unit
  result_classes:
    unit viewed: accepted
    refused, unit not stocked: refused
    refused: refused
  says:
    refused, unit not stocked: No unit has this id.
- operation: join shop
  public_name: shop.join_shop
  result_classes:
    shop joined: accepted
    refused, already joined: refused
    refused: refused
  says:
    shop joined: Welcome to the shop. You may now order.
    refused, already joined: You have already joined the shop.
- operation: expire order
  public_name: shop.expire_order
  result_classes:
    order expired: accepted
    refused, order unknown: refused
    refused, not awaiting payment: refused
    refused: refused
  says:
    order expired: The order is expired.
    refused, order unknown: No order has this id.
    refused, not awaiting payment: The order is not awaiting payment.
- operation: list orders
  public_name: shop.list_orders
  result_classes:
    orders listed: accepted
    refused: refused
- operation: list my orders
  public_name: shop.my_orders
  result_classes:
    my orders listed: accepted
    refused: refused
- operation: forget customer
  public_name: shop.forget
  result_classes:
    settled: accepted
    refused: refused
  says:
    settled: The shop holds nothing that names this person.
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: shop
  purpose: the catalog, the units on the shelf with their orders, and the customers
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, `2g` §6
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: web
  reason: The web federation lets web_shop ask web_contacts whether a signed-in person holds a wallet.
```

### B-9 · separation · Which acts does the domain keep apart, so nobody decides too much alone?
`many` · seeds `DPCN` · traces `2e`, `industry` (separation of duties)
fields: `roles`, two or more roles that one principal never holds together; or `operations`, each operation that a role may command and that changes a record about a person, with `own_record`, either `refused` or `allowed`, whether the role's holder may act there on a record about themselves; `refuses_with`, for `refused`, what the holder reads; `reason`, why the domain keeps the acts apart, or lets one person do both. Construction refuses the domain while such an operation has no answer
```yaml
- roles:
    - shopkeeper
    - warehouse
  reason: nobody both lists a unit and hands it out
- operations:
    - pick order
    - ship order
    - expire order
  own_record: allowed
  reason: each step follows what the customer already did, and moves no money
```

### B-10 · disclosure · Who may learn each protected value, and why?
`many` · seeds `DPCN` · traces `2e`, `industry` (data protection)
fields: `classes`, one or more classes that protect a C-1 field, or `operation` with `outcome`, an outcome that reveals that a protected value is already in use; `to`, the B-4 actor who may learn it; `about`, either `themselves` or `anyone`, whose values the actor may learn; `reason`, why the actor needs it. Construction refuses the domain while an operation shows a protected value to an actor without one, and while a disclosure opens a value that no operation shows
```yaml
- operation: join shop
  outcome: refused, already joined
  to: shopper
  about: themselves
  reason: the shopper learns that they can order at once
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field the record takes from one of the operation's inputs or, in a change to one record, from another field of that record when no input has its name, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: add item
  subdomain: shop
  does: create
  thing: item
  creates: an item of the catalog, with its title and price
  inputs:
    title:
      type: text
      required: true
      means: the item's title, as the catalog shows it
    price:
      type: text
      required: true
      means: the item's price, in pence, such as 2400 for £24
  outcomes:
    - item added
    - refused, title in use
    - refused
  refuses:
    refused, title in use: title
  affects:
    item:
      change: created
      to: listed
  type: simple
- operation: add unit
  subdomain: shop
  does: create
  thing: unit
  creates: a unit of a listed item, on the shelf, with its barcode
  inputs:
    item:
      type: text
      required: true
      means: the item's id
    barcode:
      type: text
      required: true
      means: the unit's barcode
  outcomes:
    - unit added
    - refused, item not listed
    - refused, barcode in use
    - refused
  finds:
    item:
      missing: refused, item not listed
  refuses:
    refused, barcode in use: barcode
  affects:
    unit:
      change: created
      to: on shelf
  type: simple
- operation: place order
  subdomain: shop
  does: create
  thing: order
  creates: an order at ordered, for one unit, owned by the customer who places it
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - order placed
    - refused, unit not stocked
    - refused, unit already ordered
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
  refuses:
    refused, unit already ordered: unit
  affects:
    order:
      change: created
      to: ordered
  type: simple
- operation: pay order
  subdomain: shop
  does: change
  thing: order
  may_change: the order's stage, from ordered to paid
  keeps: the order's unit and its customer
  inputs:
    order:
      type: text
      required: true
      means: the order's id
  outcomes:
    - order paid
    - refused, order unknown
    - refused, not awaiting payment
    - refused
  finds:
    order:
      missing: refused, order unknown
      out_of_state: refused, not awaiting payment
  affects:
    order:
      change: paid
      from: ordered
      to: paid
  type: simple
- operation: pick order
  subdomain: shop
  does: change
  thing: order
  may_change: the order's stage, from paid to picked
  keeps: the order's unit and its customer
  inputs:
    order:
      type: text
      required: true
      means: the order's id
  outcomes:
    - order picked
    - refused, order unknown
    - refused, not paid
    - refused
  finds:
    order:
      missing: refused, order unknown
      out_of_state: refused, not paid
  affects:
    order:
      change: picked
      from: paid
      to: picked
  type: simple
- operation: ship order
  subdomain: shop
  does: change
  thing: order
  may_change: the order's stage, from picked to shipped
  keeps: the order's unit and its customer
  inputs:
    order:
      type: text
      required: true
      means: the order's id
  outcomes:
    - order shipped
    - refused, order unknown
    - refused, not picked
    - refused
  finds:
    order:
      missing: refused, order unknown
      out_of_state: refused, not picked
  affects:
    order:
      change: shipped
      from: picked
      to: shipped
  type: simple
- operation: cancel order
  subdomain: shop
  does: change
  thing: order
  may_change: the order's stage
  keeps: the order, its customer and its unit; the unit may be ordered again
  inputs:
    order:
      type: text
      required: true
      means: the order's id
  outcomes:
    - order cancelled
    - refused, order unknown
    - refused, not awaiting payment
    - refused
  finds:
    order:
      missing: refused, order unknown
      out_of_state: refused, not awaiting payment
  affects:
    order:
      change: cancelled
      from: ordered
      to: cancelled
  type: simple
- operation: view unit
  subdomain: shop
  does: read
  thing: unit
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - unit viewed
    - refused, unit not stocked
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
  visible:
    - item
    - barcode
  type: simple
- operation: join shop
  subdomain: shop
  does: create
  thing: customer
  creates: a customer, known only by web_contacts' reference for the person
  inputs: {}
  outcomes:
    - shop joined
    - refused, already joined
    - refused
  refuses:
    refused, already joined: contact reference
  affects:
    customer:
      change: created
      to: joined
  type: simple
- operation: expire order
  subdomain: shop
  does: change
  thing: order
  may_change: the order's stage
  keeps: the order, its customer and its unit; the unit may be ordered again
  inputs:
    order:
      type: text
      required: true
      means: the order's id
  outcomes:
    - order expired
    - refused, order unknown
    - refused, not awaiting payment
    - refused
  finds:
    order:
      missing: refused, order unknown
      out_of_state: refused, not awaiting payment
  affects:
    order:
      change: cancelled
      from: ordered
      to: cancelled
  type: simple
- operation: list orders
  subdomain: shop
  does: query
  thing: order
  inputs:
    stage:
      type: text
      required: false
      when_empty: ""
      means: the stage to list, or nothing for every order
  outcomes:
    - orders listed
    - refused
  filters:
    match:
      stage: stage
    same_when: exactly
    states:
      - ordered
      - paid
      - picked
      - shipped
    when_none_given: lists every record
  visible:
    - unit
    - stage
  at_most: 100
  type: simple
- operation: list my orders
  subdomain: shop
  does: query
  thing: order
  inputs:
    stage:
      type: text
      required: false
      when_empty: ""
      means: the stage to list, or nothing for every order
  outcomes:
    - my orders listed
    - refused
  filters:
    match:
      stage: stage
    same_when: exactly
    states:
      - ordered
      - paid
      - picked
      - shipped
    when_none_given: lists every record
  visible:
    - unit
    - stage
  at_most: 100
  type: simple
- operation: forget customer
  subdomain: shop
  does: change
  thing: customer
  may_change: the customer's stage, and its contact reference, which it erases
  keeps: the customer's id, which their orders name
  inputs:
    customer:
      type: text
      required: true
      by: contact reference
      means: web_contacts' own reference for the person
  outcomes:
    - settled
    - refused
  finds:
    customer:
      missing: settled
      out_of_state: settled
  affects:
    customer:
      change: forgotten
      from: joined
      to: forgotten
      erases:
        - contact reference
  type: simple
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
- applies_to: add item
  holds: title.matches('[^ ]')
  refuses_with: An item needs a title.
- applies_to: add item
  holds: price.matches('^[1-9][0-9]*$')
  refuses_with: A price is a whole number of pence, such as 2400.
- applies_to: add unit
  holds: barcode.matches('[^ ]')
  refuses_with: A unit needs a barcode.
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBWF` · traces `3a` §8
fields: `operation`; `event`, named once in the domain; `carries`, the C-1 states the operation affects whose identifiers the event carries; `meaning`, one sentence for the fact the event reports; `subject`, the carried state the fact is about, when the event carries more than one; `fields`, for each carried state, the fields the event carries with it; `published`, `yes` when other members of a federation may subscribe to the event
```yaml
- operation: add item
  event: item added
  meaning: The shopkeeper listed an item in the catalog.
  carries:
    - item
- operation: add unit
  event: unit added
  meaning: The shopkeeper put a unit of an item on the shelf.
  carries:
    - unit
- operation: place order
  event: order placed
  meaning: A customer ordered a unit, and the order waits for payment.
  carries:
    - order
- operation: pay order
  event: order paid
  meaning: A customer paid for their order, which now waits for the warehouse.
  carries:
    - order
- operation: pick order
  event: order picked
  meaning: The warehouse picked a paid order, which is ready to ship.
  carries:
    - order
- operation: ship order
  event: order shipped
  meaning: A picked order left the shop.
  carries:
    - order
- operation: cancel order
  event: order cancelled
  meaning: A customer ended their unpaid order, and its unit may be ordered again.
  carries:
    - order
- operation: view unit
  event: unit viewed
  meaning: Someone looked at a unit, and nothing changed.
  carries: []
- operation: join shop
  event: shop joined
  meaning: A wallet holder became a customer, and may order.
  carries:
    - customer
- operation: expire order
  event: order expired
  meaning: An unpaid order ended, and its unit may be ordered again.
  carries:
    - order
- operation: list orders
  event: orders listed
  meaning: The shopkeeper or the warehouse looked at the orders, and nothing changed.
  carries: []
- operation: list my orders
  event: my orders listed
  meaning: A customer looked at their own orders, and nothing changed.
  carries: []
- operation: forget customer
  event: settled
  meaning: The shop holds nothing that names this customer any more.
  carries:
    - customer
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `known_as`, when `caller` names a role and the domain's people sign in through another member, the reference that member gives for the caller; `signed_in_as`, the address this person signed in with, when it is not the actor's `sample_name`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: add item
  caller: shopkeeper
  given: an empty shop
  request:
    title: Teapot
    price: "2400"
  then: item added
  shows:
    message: The item is listed.
  keeps: the Teapot at 2400 pence, and a trail entry
  because: no item has the title, and the price is a whole number of pence
- when: add item
  caller: shopkeeper
  given: an empty shop
  request:
    title: ""
    price: "2400"
  then: refused
  shows:
    message: An item needs a title.
  keeps: only a trail entry
  because: the title is checked before the catalog
- when: add item
  caller: shopkeeper
  given: an empty shop
  request:
    title: Teapot
    price: cheap
  then: refused
  shows:
    message: A price is a whole number of pence, such as 2400.
  keeps: only a trail entry
  because: a price is a whole number of pence
- when: add item
  caller: shopkeeper
  given: the Teapot of add_item/case.lists
  request:
    title: Teapot
    price: "3000"
  then: refused, title in use
  shows:
    message: This item is already in the catalog.
  keeps: only a trail entry
  because: no two items share a title
- when: add unit
  caller: shopkeeper
  given: the Teapot of add_item/case.lists
  request:
    item: @add_item/case.lists
    barcode: T-001
  then: unit added
  shows:
    message: The unit is on the shelf.
  keeps: unit T-001 on the shelf, a unit of the Teapot, and a trail entry
  because: the item is listed, and no unit has the barcode
- when: add unit
  caller: shopkeeper
  given: an empty shop
  request:
    item: "99"
    barcode: T-009
  then: refused, item not listed
  shows:
    message: No item of the catalog has this id.
  keeps: only a trail entry
  because: a unit is a unit of a listed item
- when: add unit
  caller: shopkeeper
  given: the unit of add_unit/case.on_shelf
  request:
    item: @add_item/case.lists
    barcode: T-001
  then: refused, barcode in use
  shows:
    message: A unit already has this barcode.
  keeps: only a trail entry
  because: no two units share a barcode
- when: add unit
  caller: shopkeeper
  given: the Teapot of add_item/case.lists
  request:
    item: @add_item/case.lists
    barcode: ""
  then: refused
  shows:
    message: A unit needs a barcode.
  keeps: only a trail entry
  because: the barcode is checked before the catalog
- when: place order
  caller: shopper
  given: the unit of add_unit/case.on_shelf, and the customer of join_shop/case.joins
  request:
    unit: @add_unit/case.on_shelf
  then: order placed
  shows:
    message: The unit is ordered for you.
  keeps: an order at ordered, owned by the customer, and a trail entry
  because: nobody has ordered the unit
- when: place order
  caller: 7a90c2ee
  given: the order of place_order/case.orders, and a second customer
  request:
    unit: @add_unit/case.on_shelf
  then: refused, unit already ordered
  shows:
    message: This unit is already ordered.
  keeps: only a trail entry
  because: an order for the unit exists
- when: place order
  caller: shopper
  given: the customer of join_shop/case.joins, and no units
  request:
    unit: "99"
  then: refused, unit not stocked
  shows:
    message: No unit has this id.
  keeps: only a trail entry
  because: the shop holds no such unit
- when: pay order
  caller: shopper
  given: the order of place_order/case.orders, ordered
  request:
    order: @place_order/case.orders
  then: order paid
  shows:
    message: The order is paid.
  keeps: the order, now paid, and a trail entry
  delivers: []
  because: the order awaits payment, and a paid order waits for the warehouse
- when: pay order
  caller: shopper
  given: the order of pay_order/case.pays, paid
  request:
    order: @place_order/case.orders
  then: refused, not awaiting payment
  shows:
    message: The order is not awaiting payment.
  keeps: only a trail entry
  because: the order is already paid
- when: pick order
  caller: warehouse
  given: the order of pay_order/case.pays, paid
  request:
    order: @place_order/case.orders
  then: order picked
  shows:
    message: The order is picked.
  keeps: the order, now picked, and a trail entry. The shop then ships it
  delivers:
    - order shipped
  because: a picked order that is paid for ships at once
- when: pick order
  caller: warehouse
  given: the order of place_order/case.orders, ordered and unpaid
  request:
    order: @place_order/case.orders
  then: refused, not paid
  shows:
    message: The order is not paid.
  keeps: only a trail entry
  because: the warehouse picks only a paid order
- when: ship order
  caller: warehouse
  given: the order of pick_order/case.picks, which the shop shipped
  request:
    order: @place_order/case.orders
  then: refused, not picked
  shows:
    message: The order is not picked.
  keeps: only a trail entry
  because: the pick shipped the order at once
- when: cancel order
  caller: shopper
  given: the order of place_order/case.orders, ordered
  request:
    order: @place_order/case.orders
  then: order cancelled
  shows:
    message: The order is cancelled.
  keeps: the order at cancelled, and a trail entry
  because: the order awaits payment
- when: cancel order
  caller: shopper
  given: the order of pay_order/case.pays, paid
  request:
    order: @place_order/case.orders
  then: refused, not awaiting payment
  shows:
    message: The order is not awaiting payment.
  keeps: only a trail entry
  because: only an unpaid order cancels
- when: view unit
  caller: shopper
  given: the unit of add_unit/case.on_shelf
  request:
    unit: @add_unit/case.on_shelf
  then: unit viewed
  keeps: only a trail entry
  because: anyone who gives a name may see a unit
- when: view unit
  caller: shopper
  given: an empty shop
  request:
    unit: "99"
  then: refused, unit not stocked
  shows:
    message: No unit has this id.
  keeps: only a trail entry
  because: the shop holds no such unit
- when: add item
  caller: shopper
  given: an empty shop
  request:
    title: Teapot
    price: "2400"
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the shopkeeper changes the catalog, and the name is checked first
- when: pick order
  caller: shopper
  given: the order of pay_order/case.pays, paid
  request:
    order: @place_order/case.orders
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the warehouse picks
- when: add unit
  caller: shopper
  given: the Teapot of add_item/case.lists
  request:
    item: @add_item/case.lists
    barcode: T-002
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the shopkeeper stocks the shelf, and the name is checked first
- when: place order
  caller: warehouse
  given: the unit of add_unit/case.on_shelf
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: only a customer orders
- when: ship order
  caller: shopper
  given: the order of pick_order/case.picks, which the shop shipped
  request:
    order: @place_order/case.orders
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the warehouse ships by hand
- when: view unit
  caller: ""
  given: the unit of add_unit/case.on_shelf
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts gives the shop no reference for them, so the shop knows nobody
- when: place order
  caller: shopper
  given: the unit of cancel_order/case.cancels, whose order was cancelled
  request:
    unit: @add_unit/case.on_shelf
  then: order placed
  shows:
    message: The unit is ordered for you.
  keeps: a new order, and a trail entry
  because: the cancelled order gave up its unit
- when: join shop
  caller: shopper
  given: an empty shop
  request: {}
  then: shop joined
  shows:
    message: Welcome to the shop. You may now order.
  keeps: a customer with web_contacts' reference, and a trail entry
  because: web_contacts vouches for the person
- when: join shop
  caller: shopper
  given: the customer of join_shop/case.joins
  request: {}
  then: refused, already joined
  shows:
    message: You have already joined the shop.
  keeps: only a trail entry
  because: the shop keeps each person once
- when: join shop
  caller: ""
  given: an empty shop
  request: {}
  then: refused
  shows:
    message: Only a person who holds a wallet may join.
  keeps: only a trail entry
  because: web_contacts gives no reference for a person with no wallet
- when: join shop
  caller: shopkeeper
  given: an empty shop
  request: {}
  then: refused
  shows:
    message: Only a person who holds a wallet may join.
  keeps: only a trail entry
  because: the shopkeeper runs the shop
- when: place order
  caller: shopper
  given: the unit of add_unit/case.on_shelf, and no customers
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: the person has not joined the shop
- when: join shop
  caller: 7a90c2ee
  given: an empty shop
  request: {}
  then: shop joined
  shows:
    message: Welcome to the shop. You may now order.
  keeps: a customer with web_contacts' reference, and a trail entry
  because: web_contacts vouches for the person
- when: pay order
  caller: 7a90c2ee
  given: the order of place_order/case.orders, and a second customer
  request:
    order: @place_order/case.orders
  then: refused, order unknown
  shows:
    message: You have no such order.
  keeps: only a trail entry
  because: a customer reaches only their own orders
- when: cancel order
  caller: 7a90c2ee
  given: the order of place_order/case.orders, and a second customer
  request:
    order: @place_order/case.orders
  then: refused, order unknown
  shows:
    message: You have no such order.
  keeps: only a trail entry
  because: a customer reaches only their own orders
- when: cancel order
  caller: 7a90c2ee
  given: the order of place_order/case.orders
  request:
    order: @place_order/case.orders
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: the person has not joined the shop
- when: pay order
  caller: 7a90c2ee
  given: the order of place_order/case.orders
  request:
    order: @place_order/case.orders
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: the person has not joined the shop
- when: expire order
  caller: shopkeeper
  given: the order of place_order/case.orders, ordered
  request:
    order: @place_order/case.orders
  then: order expired
  shows:
    message: The order is expired.
  keeps: the order at cancelled, and a trail entry
  because: the order awaits payment
- when: expire order
  caller: shopper
  given: the order of place_order/case.orders, ordered
  request:
    order: @place_order/case.orders
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: time or the shopkeeper expires an order
- when: list orders
  caller: warehouse
  given: the order of pay_order/case.pays, paid
  request:
    stage: paid
  then: orders listed
  keeps: only a trail entry
  because: the warehouse finds what to pick
- when: list orders
  caller: shopper
  given: the order of place_order/case.orders
  request:
    stage: ""
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: a customer sees only their own orders
- when: list my orders
  caller: shopper
  given: the order of place_order/case.orders
  request:
    stage: ""
  then: my orders listed
  keeps: only a trail entry
  because: the customer owns the order
- when: list my orders
  caller: 7a90c2ee
  given: the order of place_order/case.orders
  request:
    stage: ""
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: the person has not joined the shop
- when: forget customer
  caller: web_contacts
  given: the customer of join_shop/case.joins
  request:
    customer: d4b81f37
  then: settled
  shows:
    message: The shop holds nothing that names this person.
  keeps: the customer at forgotten, without its reference, and a trail entry
  because: web_contacts forgot the person
- when: forget customer
  caller: web_contacts
  given: an empty shop
  request:
    customer: 7a90c2ee
  then: settled
  shows:
    message: The shop holds nothing that names this person.
  keeps: only a trail entry
  finds_nothing: yes
  because: the shop holds nothing that names them
- when: forget customer
  caller: shopkeeper
  given: the customer of join_shop/case.joins
  request:
    customer: d4b81f37
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts asks the shop to forget
- when: place order
  caller: shopper
  given: a unit on the shelf, and the customer of join_shop/case.joins forgotten
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Only a customer may do this. Join the shop first.
  keeps: only a trail entry
  because: no customer holds the reference any more
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `by`, for another member's event, the operation there that announces it; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`, and `otherwise`, for each other state the arrival can find the record in: the states `in`, the `answer`, `a later path starts it` or `it no longer matters`, and the `reason`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: ship order
  event: order paid
  inputs:
    - input: order
      carried: order
  when:
    carried: order
    in:
      - picked
    otherwise:
      - in:
          - paid
        answer: a later path starts it
        reason: the warehouse has yet to pick the order, and its pick ships it
      - in:
          - shipped
        answer: it no longer matters
        reason: the order has already shipped
  reason: a picked order that is paid for needs nothing more to ship
- operation: ship order
  event: order picked
  inputs:
    - input: order
      carried: order
  when:
    carried: order
    in:
      - picked
    otherwise:
      - in:
          - shipped
        answer: it no longer matters
        reason: the order has already shipped
  reason: a picked order that is paid for needs nothing more to ship
- operation: forget customer
  request: forget
  from: web_contacts
  inputs:
    - input: customer
      field: reference
  reason: web_contacts forgot the person, and web_shop trusts that decision
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: expire order
  record: order
  state: ordered
  after: 3600
  reason: a unit no shopper pays for goes back on the shelf for the next customer
```

## C. Capabilities

### C-1 · state · What does the domain remember?
`many` · seeds `DPRT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `held_in`, the lifecycle states in which a record holds its unique value, when a state such as cancelled frees it, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, `normalize`, `lower case trimmed` for a value the platform stores and compares in that form, `names_principal`, `true` for a field that holds the name or the reference the domain knows a person by, `awaits_proof`, `true` for a field that holds a name a person asked for and has not proved yet, which a B-5 `guard` may compare with the caller and which decides nothing else, and `protected`, the classes that protect the field, in the domain's own words, for a value that reaches a person or a member only by a disclosure B-10 states; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: item
  lifecycle:
    states:
      - listed
    initial:
      - listed
    final:
      - listed
    transitions:
      - to: listed
        by: add item
  subdomain: shop
  identity: an identifier the service assigns when the item is listed; it never changes
  fields:
    title:
      type: text
      role: attribute
      required: true
      unique_within: the service
      refuses_with: This item is already in the catalog.
    price:
      type: text
      role: attribute
      required: true
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - add item
- state: unit
  lifecycle:
    states:
      - on shelf
    initial:
      - on shelf
    final:
      - on shelf
    transitions:
      - to: on shelf
        by: add unit
  subdomain: shop
  identity: an identifier the service assigns when the unit goes on the shelf; it never changes
  fields:
    barcode:
      type: text
      role: attribute
      required: true
      unique_within: the service
      refuses_with: A unit already has this barcode.
    item:
      type: reference
      of: item
      role: attribute
      required: true
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - add unit
- state: customer
  lifecycle:
    states:
      - joined
      - forgotten
    initial:
      - joined
    final:
      - forgotten
    transitions:
      - to: joined
        by: join shop
      - from: joined
        to: forgotten
        by: forget customer
  subdomain: shop
  identity: an identifier the service assigns when the person joins; it never changes
  fields:
    contact reference:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: You have already joined the shop.
      names_principal: true
      protected:
        - person link
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - join shop
    - forget customer
- state: order
  lifecycle:
    states:
      - ordered
      - paid
      - picked
      - shipped
      - cancelled
    initial:
      - ordered
    final:
      - shipped
      - cancelled
    transitions:
      - to: ordered
        by: place order
      - from: ordered
        to: paid
        by: pay order
      - from: paid
        to: picked
        by: pick order
      - from: picked
        to: shipped
        by: ship order
      - from: ordered
        to: cancelled
        by: cancel order
      - from: ordered
        to: cancelled
        by: expire order
  subdomain: shop
  identity: an identifier the service assigns when the customer orders; it never changes
  object_owner: customer
  fields:
    customer:
      type: reference
      of: customer
      role: attribute
      required: true
    unit:
      type: reference
      of: unit
      role: attribute
      required: true
      unique_within: the service
      held_in:
        - ordered
        - paid
        - picked
        - shipped
      refuses_with: This unit is already ordered.
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - place order
    - pay order
    - pick order
    - ship order
    - cancel order
    - expire order
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`; `when_it_fails` and `when_unknown`, each with the `outcome` the operation then ends with and what it `shows`: the first when nothing was written, the second when nobody can say whether it was
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPRL` · traces `6c` §5 (its stores), `3a` §6.2
fields: `link`; `from` and `to`, each a state C-1 declares; `cardinality`, one of one to one, one to many or many to many; `when_from_goes` and `when_to_goes`, each one of ends the link, removes the other or refuses; `subdomain`, the B-7 subdomain that owns it
```yaml
[]
```

### C-5 · request_record · What does the domain record about every request, answered or refused?
`many` · seeds `DBCS`, and requests to the platform lanes · traces `3e`, `6c` §5 (its stores), SM-7a
fields: `record`, `holds`, `leaves_out`, `reviewed_by`, `removed_by`; `atomic_with`, the operations whose entry commits with their change; `platform_records`, the requests the platform refuses before the domain runs
```yaml
- record: the activity trail
  holds: every request, admitted or refused. Each entry holds who asked, the operation, its position and time, the request identity, the ids of the records it changed, and the outcome.
  leaves_out: every contact reference
  reviewed_by: support staff
  removed_by: nobody; the trail keeps every entry
  atomic_with:
    - add item
    - add unit
    - join shop
    - place order
    - pay order
    - pick order
    - ship order
    - cancel order
    - expire order
    - view unit
    - list orders
    - list my orders
  platform_records: the requests that the platform refuses before web_shop runs. The platform keeps them under its own evidence rules.
```

### C-6 · outside · Which outside system does an operation reach, and what does it ask there?
`many` · seeds `DBCS`, `DBCC` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `operation`; `reaches`, an outside system the platform offers, such as a mail server; `asks`, what the operation asks of it, one of list, open, mark or send; `answers`, each answer the system gives and the operation outcome it ends with; `gives`, each output of the answer, with its `type` and what it `means`
```yaml
[]
```

## M. Asked by the machine

### C-7 · serves · Which requests does the domain serve for other members?
`many` · seeds `DBSC`, `DPCN` · traces `2g` §7.3
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
- service: forget
  takes:
    reference:
      type: text
  replies:
    settled:
      gives: {}
    refused:
      gives: {}
  delivery: queued
  reply_within: 3600
  rule: web_shop acts once on each forget request, and its reply never tells whether the person was a customer
  reason: web_contacts forgets the person, and web_shop follows so no record links an order to them
```

### M-1 · binding · Where does a capability run, or keep its state?
`many` · seeds `DERB` · traces `3d`
fields: `capability`, `place`. Answer only when the machine asks. `[]` means it has not asked.
```yaml
[]
```

## T. Terms

### T-1 · terms · What does each term the domain uses mean?
`many` · seeds the names in every kind · traces `industry`
fields: `term`, `means`. The worker adds a term when the designer first uses it, and the designer confirms its meaning.
```yaml
- term: catalog
  means: every item the shop lists
- term: item
  means: a thing the shop sells, listed in the catalog with its title and price
- term: title
  means: the name of an item, as the catalog shows it. No two items share one
- term: price
  means: what an item costs, as a whole number of pence, such as 2400 for £24
- term: unit
  means: one physical piece of an item, which sells once
- term: barcode
  means: the label that names one unit. No two units share one
- term: shelf
  means: the units the shop holds
- term: order
  means: a customer's claim on one unit. As an input, its id
- term: stage
  means: where an order stands: ordered, paid, picked or shipped
- term: shopkeeper
  means: the person who lists items and adds units: one who holds the role shopkeeper
- term: customer
  means: a shopper who joined the shop
- term: warehouse
  means: the person who picks and ships: one who holds the role warehouse
- term: activity trail
  means: the list of every request, admitted or refused, in order
- term: debug log
  means: the platform's timestamped log of each run's start and end
- term: shopper
  means: a person who signed in, and for whom web_contacts vouches because they hold a wallet
- term: contact reference
  means: web_contacts' own reference for a person, which it gives web_shop alone
```

## X. Open and parked

### X-1 · open · Which questions wait on someone?
`many` · seeds nothing, and refuses what it blocks · traces `industry`
fields: `asks`, `waits_on`, `blocks`, `undecided`. `undecided` lists the options still undecided when a `many` answer chooses only some of them
```yaml
[]
```

### X-2 · parked · What did the designer say that belongs to a later question?
`many` · seeds nothing · traces `industry`
fields: `said`, the designer's own words; `for`, the question it waits for. The worker tells the designer when it parks an item, and brings it back when that question comes up.
```yaml
[]
```

### X-3 · unplaced · What did the designer say that no question can hold?
`many` · seeds nothing, and keeps the ledger incomplete · traces `industry`
fields: `said`, the designer's own words; `nearest`, the closest question; `why`, why it fits none. The template steward resolves each item: it moves to an existing question, the template changes to ask it, or the designer closes it with a reason.
```yaml
[]
```
