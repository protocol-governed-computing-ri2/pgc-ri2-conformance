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
statement: A small online shop on one machine, made to test how a process waits. The shopkeeper lists items and puts units of them on the shelf. A shopper orders one unit and pays for it, the warehouse picks it, and the shop ships it as soon as it is picked. An order left unpaid for an hour cancels itself, and its unit goes back on the shelf. Each unit sells once, so its stage is its order's stage. Every customer holds a wallet: the shopkeeper records each customer by a wallet address, and the shop refuses an order from anyone it has not recorded.
leaves_out:
  - Real payment, which a later change takes from the customer's wallet.
  - Asking another member whether a wallet address is real, which a later change adds.
  - Accounts and carts.
  - An order of several units, refunds and returns.
  - Picking before payment.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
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
    customer: the customer's wallet address
  sees: one status
  updates: orders the unit
  messages:
    - Not authorized.
    - The unit is ordered for you.
    - An order needs a recorded customer, who holds a wallet.
    - No unit has this id.
    - The unit is not on the shelf.
- through: a web page
  enters:
    unit: the unit's id
  sees: one status
  updates: pays for the order
  messages:
    - Not authorized.
    - The order is paid.
    - No unit has this id.
    - The order is not awaiting payment.
- through: a web page
  enters:
    unit: the unit's id
  sees: one status
  updates: picks the unit
  messages:
    - Not authorized.
    - The unit is picked.
    - No unit has this id.
    - The order is not paid.
- through: a web page
  enters:
    unit: the unit's id
  sees: one status
  updates: ships the unit
  messages:
    - Not authorized.
    - The order is shipped.
    - No unit has this id.
    - The order is not picked.
- through: a web page
  enters:
    unit: the unit's id
  sees: one status
  updates: puts the unit back on the shelf
  messages:
    - Not authorized.
    - The order is cancelled.
    - No unit has this id.
    - The order is not awaiting payment.
- through: a web page
  enters:
    unit: the unit's id
  sees: the unit's barcode and stage
  updates: nothing
  messages:
    - Not authorized.
    - No unit has this id.
- through: a web page
  enters:
    wallet address: the person's wallet address
  sees: one status
  updates: records a customer
  messages:
    - A customer needs a wallet address.
    - Not authorized.
    - The customer is recorded.
    - This customer is already recorded.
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
  keeps: every request, answered or refused, with no wallet address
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
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: shopkeeper
  identified_by: the name a person signs in with, taken on trust until login arrives
- actor: shopper
  identified_by: the name a person signs in with, taken on trust until login arrives
- actor: warehouse
  identified_by: the name a person signs in with, taken on trust until login arrives
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: add item
  actors:
    - shopkeeper
  when: actor.name == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper changes the catalog
- operation: add unit
  actors:
    - shopkeeper
  when: actor.name == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: only the shopkeeper stocks the shelf
- operation: place order
  actors:
    - shopper
  when: actor.name == 'shopper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a shopper orders, as the customer their wallet address names
- operation: pay order
  actors:
    - shopper
  when: actor.name == 'shopper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a shopper pays for their order
- operation: pick order
  actors:
    - warehouse
  when: actor.name == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse picks
- operation: ship order
  actors:
    - warehouse
  when: actor.name == 'warehouse'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the warehouse ships by hand, when the shop has not already shipped the unit
- operation: cancel order
  actors:
    - shopper
  when: actor.name == 'shopper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: a shopper may cancel an order not yet paid
- operation: view unit
  actors:
    - shopkeeper
    - shopper
    - warehouse
  when: actor.name != ''
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop reads anything
  reason: anyone who gives a name may see where a unit stands
- operation: record customer
  actors:
    - shopkeeper
  when: actor.name == 'shopkeeper'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_shop changes anything
  reason: the shopkeeper decides who may order, until web_contacts does
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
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
    refused, no wallet: refused
    refused, unit not stocked: refused
    refused, unit not on the shelf: refused
    refused: refused
  says:
    order placed: The unit is ordered for you.
    refused, no wallet: An order needs a recorded customer, who holds a wallet.
    refused, unit not stocked: No unit has this id.
    refused, unit not on the shelf: The unit is not on the shelf.
- operation: pay order
  public_name: shop.pay_order
  result_classes:
    order paid: accepted
    refused, unit not stocked: refused
    refused, not awaiting payment: refused
    refused: refused
  says:
    order paid: The order is paid.
    refused, unit not stocked: No unit has this id.
    refused, not awaiting payment: The order is not awaiting payment.
- operation: pick order
  public_name: shop.pick_order
  result_classes:
    order picked: accepted
    refused, unit not stocked: refused
    refused, not paid: refused
    refused: refused
  says:
    order picked: The unit is picked.
    refused, unit not stocked: No unit has this id.
    refused, not paid: The order is not paid.
- operation: ship order
  public_name: shop.ship_order
  result_classes:
    order shipped: accepted
    refused, unit not stocked: refused
    refused, not picked: refused
    refused: refused
  says:
    order shipped: The order is shipped.
    refused, unit not stocked: No unit has this id.
    refused, not picked: The order is not picked.
- operation: cancel order
  public_name: shop.cancel_order
  result_classes:
    order cancelled: accepted
    refused, unit not stocked: refused
    refused, not awaiting payment: refused
    refused: refused
  says:
    order cancelled: The order is cancelled.
    refused, unit not stocked: No unit has this id.
    refused, not awaiting payment: The order is not awaiting payment.
- operation: view unit
  public_name: shop.view_unit
  result_classes:
    unit viewed: accepted
    refused, unit not stocked: refused
    refused: refused
  says:
    refused, unit not stocked: No unit has this id.
- operation: record customer
  public_name: shop.record_customer
  result_classes:
    customer recorded: accepted
    refused, customer known: refused
    refused: refused
  says:
    customer recorded: The customer is recorded.
    refused, customer known: This customer is already recorded.
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: shop
  purpose: the catalog, the units on the shelf with their orders, and the customers
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, design 2a §7.2
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
[]
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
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
  does: change
  thing: unit
  may_change: the unit's stage, from on shelf to ordered, and its customer
  keeps: the unit's barcode and its item
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
    customer:
      type: text
      required: true
      by: wallet address
      means: the customer's wallet address
  outcomes:
    - order placed
    - refused, no wallet
    - refused, unit not stocked
    - refused, unit not on the shelf
    - refused
  finds:
    customer:
      missing: refused, no wallet
    unit:
      missing: refused, unit not stocked
      out_of_state: refused, unit not on the shelf
  affects:
    unit:
      change: ordered
      from: on shelf
      to: ordered
  type: simple
- operation: pay order
  subdomain: shop
  does: change
  thing: unit
  may_change: the unit's stage, from ordered to paid
  keeps: the unit's barcode and its item
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - order paid
    - refused, unit not stocked
    - refused, not awaiting payment
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
      out_of_state: refused, not awaiting payment
  affects:
    unit:
      change: paid
      from: ordered
      to: paid
  type: simple
- operation: pick order
  subdomain: shop
  does: change
  thing: unit
  may_change: the unit's stage, from paid to picked
  keeps: the unit's barcode and its item
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - order picked
    - refused, unit not stocked
    - refused, not paid
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
      out_of_state: refused, not paid
  affects:
    unit:
      change: picked
      from: paid
      to: picked
  type: simple
- operation: ship order
  subdomain: shop
  does: change
  thing: unit
  may_change: the unit's stage, from picked to shipped
  keeps: the unit's barcode and its item
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - order shipped
    - refused, unit not stocked
    - refused, not picked
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
      out_of_state: refused, not picked
  affects:
    unit:
      change: shipped
      from: picked
      to: shipped
  type: simple
- operation: cancel order
  subdomain: shop
  does: change
  thing: unit
  may_change: the unit's stage, from ordered back to on shelf, and its customer, which the cancel erases
  keeps: the unit's barcode and its item
  inputs:
    unit:
      type: text
      required: true
      means: the unit's id
  outcomes:
    - order cancelled
    - refused, unit not stocked
    - refused, not awaiting payment
    - refused
  finds:
    unit:
      missing: refused, unit not stocked
      out_of_state: refused, not awaiting payment
  affects:
    unit:
      change: back on the shelf
      from: ordered
      to: on shelf
      erases:
        - customer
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
    - barcode
    - stage
  type: simple
- operation: record customer
  subdomain: shop
  does: create
  thing: customer
  creates: a customer who may order, known by a wallet address
  inputs:
    wallet address:
      type: text
      required: true
      means: the wallet address web_wallet shows the person
  outcomes:
    - customer recorded
    - refused, customer known
    - refused
  refuses:
    refused, customer known: wallet address
  affects:
    customer:
      change: created
      to: recorded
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
- applies_to: record customer
  holds: wallet_address.matches('[^ ]')
  refuses_with: A customer needs a wallet address.
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBEV` · traces `3a` §8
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
  meaning: A shopper ordered a unit from the shelf, which now waits for payment.
  carries:
    - unit
- operation: pay order
  event: order paid
  meaning: A shopper paid for an ordered unit, which now waits for the warehouse.
  carries:
    - unit
- operation: pick order
  event: order picked
  meaning: The warehouse picked a paid unit, which is ready to ship.
  carries:
    - unit
- operation: ship order
  event: order shipped
  meaning: A picked unit left the shop.
  carries:
    - unit
- operation: cancel order
  event: order cancelled
  meaning: An unpaid order ended, and its unit went back on the shelf.
  carries:
    - unit
- operation: view unit
  event: unit viewed
  meaning: Someone looked at a unit, and nothing changed.
  carries: []
- operation: record customer
  event: customer recorded
  meaning: The shopkeeper recorded a person who holds a wallet, so they may order.
  carries:
    - customer
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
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
  given: the unit of add_unit/case.on_shelf, on the shelf, and the customer of record_customer/case.records
  request:
    unit: @add_unit/case.on_shelf
    customer: 7be2c41d
  then: order placed
  shows:
    message: The unit is ordered for you.
  keeps: the unit, now ordered, and a trail entry
  because: the unit is on the shelf, and the shop knows the customer
- when: place order
  caller: shopper
  given: the unit of place_order/case.orders, ordered
  request:
    unit: @add_unit/case.on_shelf
    customer: 7be2c41d
  then: refused, unit not on the shelf
  shows:
    message: The unit is not on the shelf.
  keeps: only a trail entry
  because: each unit sells once
- when: place order
  caller: shopper
  given: the customer of record_customer/case.records, and no units
  request:
    unit: "99"
    customer: 7be2c41d
  then: refused, unit not stocked
  shows:
    message: No unit has this id.
  keeps: only a trail entry
  because: the shop holds no such unit
- when: pay order
  caller: shopper
  given: the unit of place_order/case.orders, ordered
  request:
    unit: @add_unit/case.on_shelf
  then: order paid
  shows:
    message: The order is paid.
  keeps: the unit, now paid, and a trail entry
  delivers: []
  because: the order awaits payment, and a paid unit waits for the warehouse before it ships
- when: pay order
  caller: shopper
  given: the unit of add_unit/case.on_shelf, on the shelf
  request:
    unit: @add_unit/case.on_shelf
  then: refused, not awaiting payment
  shows:
    message: The order is not awaiting payment.
  keeps: only a trail entry
  because: nobody ordered the unit
- when: pick order
  caller: warehouse
  given: the unit of pay_order/case.pays, paid
  request:
    unit: @add_unit/case.on_shelf
  then: order picked
  shows:
    message: The unit is picked.
  keeps: the unit, now picked, and a trail entry. The shop then ships it
  delivers:
    - order shipped
  because: the order is paid, and a picked unit that is paid for ships at once
- when: pick order
  caller: warehouse
  given: the unit of place_order/case.orders, ordered and unpaid
  request:
    unit: @add_unit/case.on_shelf
  then: refused, not paid
  shows:
    message: The order is not paid.
  keeps: only a trail entry
  because: the warehouse picks only a paid order
- when: ship order
  caller: warehouse
  given: the unit of pick_order/case.picks, which the shop shipped when it was picked
  request:
    unit: @add_unit/case.on_shelf
  then: refused, not picked
  shows:
    message: The order is not picked.
  keeps: only a trail entry
  because: the pick shipped the unit at once, so it is no longer picked
- when: cancel order
  caller: shopper
  given: the unit of place_order/case.orders, ordered
  request:
    unit: @add_unit/case.on_shelf
  then: order cancelled
  shows:
    message: The order is cancelled.
  keeps: the unit, back on the shelf, and a trail entry
  because: the order awaits payment
- when: cancel order
  caller: shopper
  given: the unit of pay_order/case.pays, paid
  request:
    unit: @add_unit/case.on_shelf
  then: refused, not awaiting payment
  shows:
    message: The order is not awaiting payment.
  keeps: only a trail entry
  because: only an unpaid order cancels
- when: view unit
  caller: shopper
  given: the unit of add_unit/case.on_shelf, on the shelf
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
  given: the unit of pay_order/case.pays, paid
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the warehouse picks, and the name is checked first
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
  given: the unit of add_unit/case.on_shelf, on the shelf
  request:
    unit: @add_unit/case.on_shelf
    customer: 7be2c41d
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a shopper orders, and the name is checked first
- when: pay order
  caller: shopkeeper
  given: the unit of place_order/case.orders, ordered
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a shopper pays, and the name is checked first
- when: ship order
  caller: shopper
  given: the unit of pick_order/case.picks, which the shop shipped
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the warehouse ships by hand, and the name is checked first
- when: cancel order
  caller: warehouse
  given: the unit of place_order/case.orders, ordered
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a shopper cancels, and the name is checked first
- when: view unit
  caller: ""
  given: the unit of add_unit/case.on_shelf
  request:
    unit: @add_unit/case.on_shelf
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: a person must give a name, and the name is checked first
- when: record customer
  caller: shopkeeper
  given: an empty shop
  request:
    wallet address: 7be2c41d
  then: customer recorded
  shows:
    message: The customer is recorded.
  keeps: the customer with the wallet address 7be2c41d, and a trail entry
  because: no customer has the wallet address
- when: record customer
  caller: shopkeeper
  given: the customer of record_customer/case.records
  request:
    wallet address: 7be2c41d
  then: refused, customer known
  shows:
    message: This customer is already recorded.
  keeps: only a trail entry
  because: the shop keeps each wallet address once
- when: record customer
  caller: shopkeeper
  given: an empty shop
  request:
    wallet address: ""
  then: refused
  shows:
    message: A customer needs a wallet address.
  keeps: only a trail entry
  because: every customer holds a wallet
- when: record customer
  caller: shopper
  given: an empty shop
  request:
    wallet address: 7be2c41d
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the shopkeeper vouches for each wallet address
- when: place order
  caller: shopper
  given: the unit of add_unit/case.on_shelf, on the shelf, and no customers
  request:
    unit: @add_unit/case.on_shelf
    customer: 0c93aa5f
  then: refused, no wallet
  shows:
    message: An order needs a recorded customer, who holds a wallet.
  keeps: the unit on the shelf, and a trail entry
  because: no customer has the wallet address
- when: place order
  caller: shopper
  given: the unit of cancel_order/case.cancels, back on the shelf
  request:
    unit: @add_unit/case.on_shelf
    customer: 7be2c41d
  then: order placed
  shows:
    message: The unit is ordered for you.
  keeps: the unit, now ordered, and a trail entry
  because: the cancel put the unit back on the shelf
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
```yaml
- operation: ship order
  event: order paid
  inputs:
    - input: unit
      carried: unit
  when:
    carried: unit
    in:
      - picked
  reason: a picked unit that is paid for needs nothing more to ship
- operation: ship order
  event: order picked
  inputs:
    - input: unit
      carried: unit
  when:
    carried: unit
    in:
      - picked
  reason: a picked unit that is paid for needs nothing more to ship
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
```yaml
- operation: cancel order
  record: unit
  state: ordered
  after: 3600
  reason: a unit no shopper pays for goes back on the shelf for the next customer
```

## C. Capabilities

### C-1 · state · What does the domain remember?
`many` · seeds `DPOT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `held_in`, the lifecycle states in which a record holds its unique value, when a state such as cancelled frees it, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, and `normalize`, `lower case trimmed` for a value the platform stores and compares in that form; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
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
      - ordered
      - paid
      - picked
      - shipped
    initial:
      - on shelf
    final:
      - shipped
    transitions:
      - to: on shelf
        by: add unit
      - from: on shelf
        to: ordered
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
        to: on shelf
        by: cancel order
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
    customer:
      type: reference
      of: customer
      role: attribute
      required: false
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - add unit
    - place order
    - pay order
    - pick order
    - ship order
    - cancel order
- state: customer
  lifecycle:
    states:
      - recorded
    initial:
      - recorded
    final:
      - recorded
    transitions:
      - to: recorded
        by: record customer
  subdomain: shop
  identity: an identifier the service assigns when the shopkeeper records the customer; it never changes
  fields:
    wallet address:
      type: text
      role: attribute
      required: true
      unique_within: the service
      refuses_with: This customer is already recorded.
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - record customer
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`, `when_it_fails`
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPLT` · traces `6c` §5 (its stores), `3a` §6.2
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
  leaves_out: every wallet address
  reviewed_by: support staff
  removed_by: nobody; the trail keeps every entry
  atomic_with:
    - add item
    - add unit
    - record customer
    - place order
    - pay order
    - pick order
    - ship order
    - cancel order
    - view unit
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
`many` · seeds `DBSC`, `DPCN` · traces `2a` §7.4
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
[]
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
  means: the units on shelf, which a shopper may order
- term: order
  means: a customer's claim on one unit, from ordering it until it ships or is cancelled. Its stage is the unit's stage
- term: stage
  means: where a unit stands: on shelf, ordered, paid, picked or shipped
- term: shopkeeper
  means: the person who lists items and adds units: one who signs in as shopkeeper
- term: customer
  means: a shopper the shopkeeper recorded, who holds a wallet. As an input, their wallet address
- term: warehouse
  means: the person who picks and ships: one who signs in as warehouse
- term: activity trail
  means: the list of every request, admitted or refused, in order
- term: debug log
  means: the platform's timestamped log of each run's start and end
- term: wallet address
  means: the address of a wallet, which web_wallet shows the person who holds it
- term: shopper
  means: the person who orders, pays and cancels: one who signs in as shopper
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
