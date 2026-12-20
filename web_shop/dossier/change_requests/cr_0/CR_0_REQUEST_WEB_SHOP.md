# CR_0 Problem Statement · `web_shop`

> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_shop` | `CR_0`: the shop, its customers, its orders, and the wait for payment. A customer holds a wallet | `DBWF_ADD_ITEM`, `DBWF_ADD_UNIT`, `DBWF_RECORD_CUSTOMER`, `DBWF_PLACE_ORDER`, `DBWF_PAY_ORDER`, `DBWF_PICK_ORDER`, `DBWF_SHIP_ORDER`, `DBWF_CANCEL_ORDER`, `DBWF_VIEW_UNIT` | The worker, as the owner's proxy | Owner |

---

## Q1 · What is the domain name?

`Q1.1` `web_shop`

```yaml
DN-1:
  kind: domain
  title: "What is the domain, and is it new?"
  from: [Q1.1]
  feeds: [P-1]
  label: decision
  since: CR_0
  value:
    change: new
    name: web_shop

DN-3:
  kind: owner
  title: "Who decides this domain?"
  from: [header]
  feeds: [B-1]
  label: decision
  since: CR_0
  value:
    owner: the web_shop domain owner
```

## Q2 · What is the domain for?

`Q2.1` A small online shop on one machine, made to test how a process waits. The shopkeeper lists
items in the catalog and puts units of them on the shelf. A shopper orders one unit and pays for
it. The warehouse then picks it, and the shop ships it as soon as it is picked.

`Q2.5` Every customer holds a wallet. The shopkeeper records each customer by a wallet address, which
web_wallet shows the person, and the shop takes an order only from a customer it has recorded.

`Q2.2` An order waits for its payment. An order left unpaid for an hour cancels itself, and its unit
goes back on the shelf for the next customer.

`Q2.3` Each unit sells once, so a unit's stage is its order's stage. Payment is a pretence: the shop
moves no money out of any wallet. It keeps no accounts and no carts, and an order is one unit.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q2.1, Q2.2, Q2.3, Q2.5, Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.7, Q9.8, Q11.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      A small online shop on one machine, made to test how a process waits. The shopkeeper lists items
      and puts units of them on the shelf. A shopper orders one unit and pays for it, the warehouse
      picks it, and the shop ships it as soon as it is picked. An order left unpaid for an hour cancels
      itself, and its unit goes back on the shelf. Each unit sells once, so its stage is its order's
      stage. Every customer holds a wallet: the shopkeeper records each customer by a wallet address,
      and the shop refuses an order from anyone it has not recorded.
    leaves_out:
      - Real payment, which a later change takes from the customer's wallet.
      - Asking another member whether a wallet address is real, which a later change adds.
      - Accounts and carts.
      - An order of several units, refunds and returns.
      - Picking before payment.
```

`Q2.4` web_shop claims authority of its own. It takes customers' orders, so its owner, not the
platform's domains authority, decides every change to its rules. It reads no other domain.

`Q2.6` No federation may compose web_shop in CR_0. It joins the conformance federation with the change
that signs a customer in through web_contacts.

```yaml
DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.4]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    authority:
      basis: "The shop takes customers' orders, so its owner decides every change to its rules."

DN-5:
  kind: depends_on
  title: "Which other domains does it read?"
  from: [Q2.4]
  feeds: [B-3]
  label: decision
  since: CR_0
  value: []

DN-8:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.6]
  feeds: [B-8]
  label: decision
  since: CR_0
  value: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Who may shop, and does the shop take money? | Q2.3, Q2.5 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` Shopkeeper, `DBAC_SHOPKEEPER` | Lists items in the catalog, puts units on the shelf, and records customers | Order, pay or pick |
| `Q3.2` Shopper, `DBAC_SHOPPER` | Orders a unit under their wallet address, pays for it, cancels an unpaid order, and views a unit | Change the catalog, record a customer, or pick |
| `Q3.3` Warehouse, `DBAC_WAREHOUSE` | Picks a paid order, and may ship a picked order by hand | Pay for an order |
| `Q3.4` Support staff | Read the activity trail and the platform's debug log | Change a unit or an order |

```yaml
AC-1:
  kind: actor
  title: "The shopkeeper"
  from: [Q3.1]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: shopkeeper
    sample_name: shopkeeper
    identified_by: the name a person signs in with, taken on trust until login arrives

AC-2:
  kind: actor
  title: "The shopper"
  from: [Q3.2]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: shopper
    sample_name: shopper
    identified_by: the name a person signs in with, taken on trust until login arrives

AC-3:
  kind: actor
  title: "The warehouse"
  from: [Q3.3]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: warehouse
    sample_name: warehouse
    identified_by: the name a person signs in with, taken on trust until login arrives
```

## Q4 · How does each interaction start and end?

`Q4.1` Each person opens the shop's page, signs in by name, chooses an operation, fills its fields
and sends it. The shop checks the name first, then the fields, then the records the
request names. It shows one status, and the interaction ends.

`Q4.2` **Add an item.** The shopkeeper gives the item's title and price.

| Field | Required? | When left out | Valid when |
| --- | --- | --- | --- |
| `Q4.3` Title | Yes | Refused | It holds a character other than a space, and no item of the catalog has it |
| `Q4.4` Price | Yes | Refused | A whole number of pence, such as `2400` for £24 |

| When | The person is told |
| --- | --- |
| `Q4.5` The name is not one the operation allows | "Not authorized." |
| `Q4.6` The title is empty | "An item needs a title." |
| `Q4.7` The price is not a whole number of pence | "A price is a whole number of pence, such as 2400." |
| `Q4.8` An item of the catalog has the title | "This item is already in the catalog." |
| `Q4.9` The item is listed | "The item is listed." |

```yaml
WF-1:
  kind: workflow
  title: "Add an item"
  from: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: add item
    subdomain: shop
    does: create
    thing: item
    creates: an item of the catalog, with its title and price
    inputs:
      title: {type: text, required: true, means: "the item's title, as the catalog shows it"}
      price: {type: text, required: true, means: "the item's price, in pence, such as 2400 for £24"}
    outcomes: [item added, "refused, title in use", refused]
    refuses:
      refused, title in use: title
    affects:
      item: {change: created, to: listed}
    authorization:
      actors: [shopkeeper]
      when: "actor.name == 'shopkeeper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: only the shopkeeper changes the catalog
    public:
      public_name: shop.add_item
      result_classes:
        item added: accepted
        refused, title in use: refused
        refused: refused
      says:
        item added: The item is listed.
        refused, title in use: This item is already in the catalog.
    interface:
      through: a web page
      enters:
        title: the item's title
        price: the item's price
      sees: one status
      updates: lists an item
    type: simple
    trigger: {intent: add item}
    announces: [EV-1]
    saved_together: [item, the activity trail entry]
    sisters: []

RU-1:
  kind: rule
  title: "An item has a title"
  from: [Q4.3, Q4.6]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: add item
    holds: "title.matches('[^ ]')"
    refuses_with: An item needs a title.

RU-2:
  kind: rule
  title: "A price is a whole number of pence"
  from: [Q4.4, Q4.7]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: add item
    holds: "price.matches('^[1-9][0-9]*$')"
    refuses_with: A price is a whole number of pence, such as 2400.
```

`Q4.10` **Add a unit.** The shopkeeper puts one unit of a listed item on the shelf, with its barcode.

| Field | Required? | When left out | Valid when |
| --- | --- | --- | --- |
| `Q4.11` Item | Yes | Refused | The id of an item of the catalog |
| `Q4.12` Barcode | Yes | Refused | It holds a character other than a space, and no unit has it |

| When | The person is told |
| --- | --- |
| `Q4.13` The barcode is empty | "A unit needs a barcode." |
| `Q4.14` No item has the id | "No item of the catalog has this id." |
| `Q4.15` A unit has the barcode | "A unit already has this barcode." |
| `Q4.16` The unit is on the shelf | "The unit is on the shelf." |

```yaml
WF-2:
  kind: workflow
  title: "Add a unit"
  from: [Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: add unit
    subdomain: shop
    does: create
    thing: unit
    creates: a unit of a listed item, on the shelf, with its barcode
    inputs:
      item: {type: text, required: true, means: the item's id}
      barcode: {type: text, required: true, means: the unit's barcode}
    outcomes: [unit added, "refused, item not listed", "refused, barcode in use", refused]
    finds:
      item:
        missing: "refused, item not listed"
    refuses:
      refused, barcode in use: barcode
    affects:
      unit: {change: created, to: on shelf}
    authorization:
      actors: [shopkeeper]
      when: "actor.name == 'shopkeeper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: only the shopkeeper stocks the shelf
    public:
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
    interface:
      through: a web page
      enters:
        item: the item's id
        barcode: the unit's barcode
      sees: one status
      updates: puts a unit on the shelf
    type: simple
    trigger: {intent: add unit}
    announces: [EV-2]
    saved_together: [unit, the activity trail entry]
    sisters: []

RU-3:
  kind: rule
  title: "A unit has a barcode"
  from: [Q4.12, Q4.13]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: add unit
    holds: "barcode.matches('[^ ]')"
    refuses_with: A unit needs a barcode.
```

`Q4.33` **Record a customer.** The shopkeeper records a person who may order. The person reads a wallet
address from their own wallets at web_wallet and gives it to the shopkeeper. The shop keeps each
wallet address once.

| Field | Required? | When left out | Valid when |
| --- | --- | --- | --- |
| `Q4.34` Wallet address | Yes | Refused | It holds a character other than a space, and no customer has it |

| When | The person is told |
| --- | --- |
| `Q4.35` The wallet address is empty | "A customer needs a wallet address." |
| `Q4.36` A customer has the wallet address | "This customer is already recorded." |
| `Q4.37` The customer is recorded | "The customer is recorded." |

```yaml
WF-9:
  kind: workflow
  title: "Record a customer"
  from: [Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: record customer
    subdomain: shop
    does: create
    thing: customer
    creates: a customer who may order, known by a wallet address
    inputs:
      wallet address: {type: text, required: true, means: the wallet address web_wallet shows the person}
    outcomes: [customer recorded, "refused, customer known", refused]
    refuses:
      refused, customer known: wallet address
    affects:
      customer: {change: created, to: recorded}
    authorization:
      actors: [shopkeeper]
      when: "actor.name == 'shopkeeper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the shopkeeper decides who may order, until web_contacts does
    public:
      public_name: shop.record_customer
      result_classes:
        customer recorded: accepted
        refused, customer known: refused
        refused: refused
      says:
        customer recorded: The customer is recorded.
        refused, customer known: This customer is already recorded.
    interface:
      through: a web page
      enters:
        wallet address: the person's wallet address
      sees: one status
      updates: records a customer
    type: simple
    trigger: {intent: record customer}
    announces: [EV-9]
    saved_together: [customer, the activity trail entry]
    sisters: []

RU-4:
  kind: rule
  title: "A customer has a wallet address"
  from: [Q4.34, Q4.35]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: record customer
    holds: "wallet_address.matches('[^ ]')"
    refuses_with: A customer needs a wallet address.
```

`Q4.17` **Order a unit, pay, pick, ship and cancel.** Each of these names one unit by its id. The
shopper orders a unit on the shelf under their wallet address, and pays for an ordered unit. The warehouse picks a paid unit.
The shop ships a picked unit at once, and the warehouse may also ship one by hand. The shopper may
cancel an order not yet paid, and the unit goes back on the shelf.

| Field | Required? | When left out | Valid when |
| --- | --- | --- | --- |
| `Q4.18` Unit | Yes | Refused | The id of a unit the shop holds |
| `Q4.38` Customer, for an order only | Yes | Refused | The wallet address of a customer the shop recorded |

| When | The person is told |
| --- | --- |
| `Q4.19` No unit has the id | "No unit has this id." |
| `Q4.39` No customer has the wallet address | "An order needs a recorded customer, who holds a wallet." |
| `Q4.20` An order asks for a unit that is not on the shelf | "The unit is not on the shelf." |
| `Q4.21` The unit is ordered | "The unit is ordered for you." |
| `Q4.22` A payment or a cancel names a unit that is not ordered and unpaid | "The order is not awaiting payment." |
| `Q4.23` The order is paid | "The order is paid." |
| `Q4.24` A pick names a unit that is not paid | "The order is not paid." |
| `Q4.25` The unit is picked | "The unit is picked." |
| `Q4.26` A ship names a unit that is not picked | "The order is not picked." |
| `Q4.27` The unit is shipped | "The order is shipped." |
| `Q4.28` The order is cancelled, and the unit is back on the shelf | "The order is cancelled." |

```yaml
WF-3:
  kind: workflow
  title: "Place an order"
  from: [Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: place order
    subdomain: shop
    does: change
    thing: unit
    may_change: the unit's stage, from on shelf to ordered, and its customer
    keeps: the unit's barcode and its item
    inputs:
      unit: {type: text, required: true, means: the unit's id}
      customer: {type: text, required: true, by: wallet address, means: the customer's wallet address}
    outcomes: [order placed, "refused, no wallet", "refused, unit not stocked", "refused, unit not on the shelf", refused]
    finds:
      customer:
        missing: "refused, no wallet"
      unit:
        missing: "refused, unit not stocked"
        out_of_state: "refused, unit not on the shelf"
    affects:
      unit: {change: ordered, from: on shelf, to: ordered}
    authorization:
      actors: [shopper]
      when: "actor.name == 'shopper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: a shopper orders, as the customer their wallet address names
    public:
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
    interface:
      through: a web page
      enters:
        unit: the unit's id
        customer: the customer's wallet address
      sees: one status
      updates: orders the unit
    type: simple
    trigger: {intent: place order}
    announces: [EV-3]
    saved_together: [unit, the activity trail entry]
    sisters: []

WF-4:
  kind: workflow
  title: "Pay for an order"
  from: [Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: pay order
    subdomain: shop
    does: change
    thing: unit
    may_change: the unit's stage, from ordered to paid
    keeps: the unit's barcode and its item
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [order paid, "refused, unit not stocked", "refused, not awaiting payment", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
        out_of_state: "refused, not awaiting payment"
    affects:
      unit: {change: paid, from: ordered, to: paid}
    authorization:
      actors: [shopper]
      when: "actor.name == 'shopper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: a shopper pays for their order
    public:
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
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: one status
      updates: pays for the order
    type: simple
    trigger: {intent: pay order}
    announces: [EV-4]
    saved_together: [unit, the activity trail entry]
    sisters: []

WF-5:
  kind: workflow
  title: "Pick an order"
  from: [Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: pick order
    subdomain: shop
    does: change
    thing: unit
    may_change: the unit's stage, from paid to picked
    keeps: the unit's barcode and its item
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [order picked, "refused, unit not stocked", "refused, not paid", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
        out_of_state: "refused, not paid"
    affects:
      unit: {change: picked, from: paid, to: picked}
    authorization:
      actors: [warehouse]
      when: "actor.name == 'warehouse'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the warehouse picks
    public:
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
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: one status
      updates: picks the unit
    type: simple
    trigger: {intent: pick order}
    announces: [EV-5]
    saved_together: [unit, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Ship an order"
  from: [Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: ship order
    subdomain: shop
    does: change
    thing: unit
    may_change: the unit's stage, from picked to shipped
    keeps: the unit's barcode and its item
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [order shipped, "refused, unit not stocked", "refused, not picked", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
        out_of_state: "refused, not picked"
    affects:
      unit: {change: shipped, from: picked, to: shipped}
    authorization:
      actors: [warehouse]
      when: "actor.name == 'warehouse'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the warehouse ships by hand, when the shop has not already shipped the unit
    public:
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
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: one status
      updates: ships the unit
    type: simple
    trigger: {intent: ship order}
    announces: [EV-6]
    saved_together: [unit, the activity trail entry]
    sisters: []

WF-7:
  kind: workflow
  title: "Cancel an order"
  from: [Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: cancel order
    subdomain: shop
    does: change
    thing: unit
    may_change: the unit's stage, from ordered back to on shelf, and its customer, which the cancel erases
    keeps: the unit's barcode and its item
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [order cancelled, "refused, unit not stocked", "refused, not awaiting payment", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
        out_of_state: "refused, not awaiting payment"
    affects:
      unit: {change: back on the shelf, from: ordered, to: on shelf, erases: [customer]}
    authorization:
      actors: [shopper]
      when: "actor.name == 'shopper'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: a shopper may cancel an order not yet paid
    public:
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
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: one status
      updates: puts the unit back on the shelf
    type: simple
    trigger: {intent: cancel order}
    announces: [EV-7]
    saved_together: [unit, the activity trail entry]
    sisters: []
```

`Q4.29` **View a unit.** Anyone who gives a name sees a unit's barcode and its stage.

| When | The person is told |
| --- | --- |
| `Q4.30` The unit is shown | Its barcode and its stage |

```yaml
WF-8:
  kind: workflow
  title: "View a unit"
  from: [Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: view unit
    subdomain: shop
    does: read
    thing: unit
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [unit viewed, "refused, unit not stocked", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
    visible: [barcode, stage]
    authorization:
      actors: [shopkeeper, shopper, warehouse]
      when: "actor.name != ''"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop reads anything
      reason: anyone who gives a name may see where a unit stands
    public:
      public_name: shop.view_unit
      result_classes:
        unit viewed: accepted
        refused, unit not stocked: refused
        refused: refused
      says:
        refused, unit not stocked: No unit has this id.
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: the unit's barcode and stage
      updates: nothing
    type: simple
    trigger: {intent: view unit}
    announces: [EV-8]
    saved_together: [the activity trail entry]
    sisters: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does each operation start, what does it check, and what is the person told? | Q4.1 to Q4.39 |

`Q4.31` **Values.** The business may change this value without changing the rules above.

| Value | Current setting |
| --- | --- |
| `Q4.32` How long an order waits for payment | 1 hour, 3,600 seconds |

```yaml
VL-1:
  kind: values
  title: "Settings"
  from: [Q4.31, Q4.32]
  feeds: []
  label: decision
  since: CR_0
  value:
    how long an order waits for payment: 3600 seconds
```

## Q5 · When are two the same?

`Q5.1` Two items are the same when their titles are the same. Two units are the same when their
barcodes are the same, and two customers when their wallet addresses are. Each comparison ignores
letter case and the spaces at either end.

`Q5.2` The names `shopkeeper`, `shopper` and `warehouse` match only exactly.

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | When are two items, units or customers the same? | Q5.1, Q5.2 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **The catalog.** Each item keeps its title and its price.

`Q6.2` **The shelf.** Each unit keeps its barcode, the item it is a unit of, its stage, and the
customer who ordered it. The stages are on shelf, ordered, paid, picked and shipped. A unit starts on
the shelf with no customer, and a shipped unit stays shipped. A cancelled order puts its unit back on
the shelf and erases its customer.

`Q6.21` **The customers.** Each customer keeps a wallet address, and nothing else about the person.

```yaml
SD-1:
  kind: subdomain
  title: "Shop"
  from: [Q6.1, Q6.2, Q6.21]
  feeds: [B-7]
  label: decision
  since: CR_0
  value:
    subdomain: shop
    purpose: the catalog, the units on the shelf with their orders, and the customers

RC-1:
  kind: record
  title: "An item of the catalog"
  from: [Q6.1, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: item
    subdomain: shop
    identity: an identifier the service assigns when the item is listed; it never changes
    fields:
      title: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: This item is already in the catalog.}
      price: {type: text, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [add item]

LC-1:
  kind: lifecycle
  title: "An item's stages"
  from: [Q6.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: item
    lifecycle:
      states: [listed]
      initial: [listed]
      final: [listed]
      transitions:
        - {to: listed, by: add item}

RC-2:
  kind: record
  title: "A unit on the shelf"
  from: [Q6.2, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: unit
    subdomain: shop
    identity: an identifier the service assigns when the unit goes on the shelf; it never changes
    fields:
      barcode: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: A unit already has this barcode.}
      item: {type: reference, of: item, role: attribute, required: true}
      customer: {type: reference, of: customer, role: attribute, required: false}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [add unit, place order, pay order, pick order, ship order, cancel order]

LC-2:
  kind: lifecycle
  title: "A unit's stages, which are its order's"
  from: [Q6.2, Q4.17]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: unit
    lifecycle:
      states: [on shelf, ordered, paid, picked, shipped]
      initial: [on shelf]
      final: [shipped]
      transitions:
        - {to: on shelf, by: add unit}
        - {from: on shelf, to: ordered, by: place order}
        - {from: ordered, to: paid, by: pay order}
        - {from: paid, to: picked, by: pick order}
        - {from: picked, to: shipped, by: ship order}
        - {from: ordered, to: on shelf, by: cancel order}

RC-3:
  kind: record
  title: "A customer"
  from: [Q6.21, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: customer
    subdomain: shop
    identity: an identifier the service assigns when the shopkeeper records the customer; it never changes
    fields:
      wallet address: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: This customer is already recorded.}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [record customer]

LC-3:
  kind: lifecycle
  title: "A customer's stages"
  from: [Q6.21]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: customer
    lifecycle:
      states: [recorded]
      initial: [recorded]
      final: [recorded]
      transitions:
        - {to: recorded, by: record customer}
```

`Q6.3` **The activity trail.** The shop keeps an activity trail, as every domain does. Each request,
admitted or refused, adds one entry: who asked, the operation, its position and time, the request
identity, the ids of the records it changed, and the outcome. Support staff review it, and nobody changes or
removes an entry.

`Q6.4` **The debug log.** The platform keeps a debug log for troubleshooting: a line with a timestamp
when each run starts, naming the public operation, and one when it ends, with its outcome. It holds
no inputs, results or names.

`Q6.5` **What stays private.** The shop keeps no name and no email address. A wallet address names a
customer, and only web_wallet can tell whose it is. No event and no result shows one, and viewing a
unit never shows who ordered it.

```yaml
RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.3, Q6.5]
  feeds: [C-5]
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: >-
        every request, admitted or refused. Each entry holds who asked, the operation, its position
        and time, the request identity, the ids of the records it changed, and the outcome.
      leaves_out: every wallet address
      reviewed_by: support staff
      removed_by: nobody; the trail keeps every entry
      atomic_with: [add item, add unit, record customer, place order, pay order, pick order, ship order, cancel order, view unit]
      platform_records: the requests that the platform refuses before web_shop runs. The platform keeps them under its own evidence rules.

DN-6:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q6.5, Q6.21]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: none; web_shop keeps no name and no email address
    pseudonymous: [wallet address]
    never_in: [an announcement, the activity trail, the view of a unit]
    staff_see: the shopkeeper sees the wallet address a person gives them

DN-10:
  kind: application_support
  title: "What does the domain keep for support staff?"
  from: [Q6.3]
  feeds: [P-5]
  label: decision
  since: CR_0
  value:
    - need: the activity trail
      keeps: every request, answered or refused, with no wallet address
      reviewed_by: support staff
      removed_by: nobody; the trail keeps every entry

DN-9:
  kind: platform_support
  title: "What do support staff need from the platform?"
  from: [Q6.4, Q3.4]
  feeds: [P-4]
  label: decision
  since: CR_0
  value:
    - need: >-
        the platform's debug log: a line with a timestamp when each run starts, naming the public
        operation, and one when it ends, with its outcome and result class. The log holds no inputs,
        results or caller names
      for: troubleshooting
      kept: as long as the platform's debug log keeps it
```

`Q6.6` **Terms.**

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.7` Catalog | Every item the shop lists | Shelf |
| `Q6.8` Item | A thing the shop sells, listed in the catalog with its title and price | Unit |
| `Q6.9` Title | The name of an item, as the catalog shows it. No two items share one | Barcode |
| `Q6.10` Price | What an item costs, as a whole number of pence, such as `2400` for £24 | Payment |
| `Q6.11` Unit | One physical piece of an item, which sells once | Item |
| `Q6.12` Barcode | The label that names one unit. No two units share one | Title |
| `Q6.13` Shelf | The units on shelf, which a shopper may order | Catalog |
| `Q6.14` Order | A customer's claim on one unit, from ordering it until it ships or is cancelled. Its stage is the unit's stage | Unit |
| `Q6.15` Stage | Where a unit stands: on shelf, ordered, paid, picked or shipped | Status |
| `Q6.16` Shopkeeper | The person who lists items and adds units: one who signs in as `shopkeeper` | Customer |
| `Q6.17` Customer | A shopper the shopkeeper recorded, who holds a wallet. As an input, their wallet address | Shopper |
| `Q6.23` Shopper | The person who orders, pays and cancels: one who signs in as `shopper`. The shop takes an order only for a customer | Customer |
| `Q6.22` Wallet address | The address of a wallet, which web_wallet shows the person who holds it | Barcode |
| `Q6.18` Warehouse | The person who picks and ships: one who signs in as `warehouse` | Shopkeeper |
| `Q6.19` Activity trail | The list of every request, admitted or refused, in order | Debug log |
| `Q6.20` Debug log | The platform's timestamped log of each run's start and end | Activity trail |

```yaml
TM-1:
  kind: term
  title: "Catalog"
  from: [Q6.7]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: catalog
    means: "every item the shop lists"

TM-2:
  kind: term
  title: "Item"
  from: [Q6.8]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: item
    means: "a thing the shop sells, listed in the catalog with its title and price"

TM-3:
  kind: term
  title: "Title"
  from: [Q6.9]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: title
    means: "the name of an item, as the catalog shows it. No two items share one"

TM-4:
  kind: term
  title: "Price"
  from: [Q6.10]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: price
    means: "what an item costs, as a whole number of pence, such as 2400 for £24"

TM-5:
  kind: term
  title: "Unit"
  from: [Q6.11]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: unit
    means: "one physical piece of an item, which sells once"

TM-6:
  kind: term
  title: "Barcode"
  from: [Q6.12]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: barcode
    means: "the label that names one unit. No two units share one"

TM-7:
  kind: term
  title: "Shelf"
  from: [Q6.13]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: shelf
    means: "the units on shelf, which a shopper may order"

TM-8:
  kind: term
  title: "Order"
  from: [Q6.14]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: order
    means: "a customer's claim on one unit, from ordering it until it ships or is cancelled. Its stage is the unit's stage"

TM-9:
  kind: term
  title: "Stage"
  from: [Q6.15]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: stage
    means: "where a unit stands: on shelf, ordered, paid, picked or shipped"

TM-10:
  kind: term
  title: "Shopkeeper"
  from: [Q6.16]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: shopkeeper
    means: "the person who lists items and adds units: one who signs in as shopkeeper"

TM-11:
  kind: term
  title: "Customer"
  from: [Q6.17]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: customer
    means: "a shopper the shopkeeper recorded, who holds a wallet. As an input, their wallet address"

TM-12:
  kind: term
  title: "Warehouse"
  from: [Q6.18]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: warehouse
    means: "the person who picks and ships: one who signs in as warehouse"

TM-13:
  kind: term
  title: "Activity trail"
  from: [Q6.19]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: activity trail
    means: "the list of every request, admitted or refused, in order"

TM-15:
  kind: term
  title: "Wallet address"
  from: [Q6.22]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: wallet address
    means: "the address of a wallet, which web_wallet shows the person who holds it"

TM-16:
  kind: term
  title: "Shopper"
  from: [Q6.23]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: shopper
    means: "the person who orders, pays and cancels: one who signs in as shopper"

TM-14:
  kind: term
  title: "Debug log"
  from: [Q6.20]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: debug log
    means: "the platform's timestamped log of each run's start and end"
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | What does the shop keep about a unit and a customer, and what stays private? | Q6.1 to Q6.5, Q6.21 |
| C6.2 | Which words could a reader take two ways? | Q6.6 to Q6.20, Q6.22, Q6.23 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each operation announces one event when it succeeds. Each event carries the record it is
about, and no name.

`Q7.2` The events of an order carry its unit, so every event of one order meets the others in the
order they happened.

`Q7.3` **Shipping waits for the pick.** When an order is paid or picked, the shop looks at its unit.
It ships the unit at once when the unit stands picked. A paid unit waits for the warehouse, so the
shop takes no step on its payment.

`Q7.4` **An unpaid order waits an hour.** When a unit has stood ordered for an hour, the shop
cancels the order, and the unit goes back on the shelf. An order paid in time never cancels. A
customer who orders the unit again starts a new hour.

```yaml
EV-1:
  kind: event
  title: "An item is listed"
  from: [Q7.1]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: add item
    event: item added
    meaning: "The shopkeeper listed an item in the catalog."
    carries: [item]
    heard_by: []

EV-2:
  kind: event
  title: "A unit is on the shelf"
  from: [Q7.1]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: add unit
    event: unit added
    meaning: "The shopkeeper put a unit of an item on the shelf."
    carries: [unit]
    heard_by: []

EV-3:
  kind: event
  title: "An order is placed"
  from: [Q7.1, Q7.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: place order
    event: order placed
    meaning: "A shopper ordered a unit from the shelf, which now waits for payment."
    carries: [unit]
    heard_by: []

EV-4:
  kind: event
  title: "An order is paid"
  from: [Q7.1, Q7.2, Q7.3]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: pay order
    event: order paid
    meaning: "A shopper paid for an ordered unit, which now waits for the warehouse."
    carries: [unit]
    heard_by: [WF-6]

EV-5:
  kind: event
  title: "An order is picked"
  from: [Q7.1, Q7.2, Q7.3]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: pick order
    event: order picked
    meaning: "The warehouse picked a paid unit, which is ready to ship."
    carries: [unit]
    heard_by: [WF-6]

EV-6:
  kind: event
  title: "An order is shipped"
  from: [Q7.1, Q7.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order shipped
    meaning: "A picked unit left the shop."
    carries: [unit]
    heard_by: []

EV-7:
  kind: event
  title: "An order is cancelled"
  from: [Q7.1, Q7.2, Q7.4]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: cancel order
    event: order cancelled
    meaning: "An unpaid order ended, and its unit went back on the shelf."
    carries: [unit]
    heard_by: []

EV-8:
  kind: event
  title: "A unit is viewed"
  from: [Q7.1]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: view unit
    event: unit viewed
    meaning: "Someone looked at a unit, and nothing changed."
    carries: []
    heard_by: []

EV-9:
  kind: event
  title: "A customer is recorded"
  from: [Q7.1]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: record customer
    event: customer recorded
    meaning: "The shopkeeper recorded a person who holds a wallet, so they may order."
    carries: [customer]
    heard_by: []

LS-1:
  kind: listener
  title: "A payment ships the unit only once it is picked"
  from: [Q7.2, Q7.3]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order paid
    inputs:
      - {input: unit, carried: unit}
    when: {carried: unit, in: [picked]}
    reason: a picked unit that is paid for needs nothing more to ship

LS-2:
  kind: listener
  title: "A pick ships the unit"
  from: [Q7.2, Q7.3]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order picked
    inputs:
      - {input: unit, carried: unit}
    when: {carried: unit, in: [picked]}
    reason: a picked unit that is paid for needs nothing more to ship

DL-1:
  kind: deadline
  title: "An unpaid order cancels itself after an hour"
  from: [Q7.4, Q4.31]
  feeds: [O-7]
  label: decision
  since: CR_0
  value:
    operation: cancel order
    record: unit
    state: ordered
    after: 3600
    reason: a unit no shopper pays for goes back on the shelf for the next customer
```

| Change | Workflow | Plan |
| --- | --- | --- |
| `Q7.5` `CR_0` | The shop, its customers, its orders and the wait for payment | This change |
| `Q7.8` Next | A customer signs in through web_contacts, which vouches for wallet holders alone | The shop then finds the customer itself |
| `Q7.6` Later | Picking before payment | Shipping then waits for both, in either order |
| `Q7.7` Later | Orders of several units, refunds and returns | Intended, not committed |

```yaml
DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.5, Q7.6, Q7.7, Q7.8]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [add item, add unit, record customer, place order, pay order, pick order, ship order, cancel order, view unit]
      plan: the shop, its customers, its orders and the wait for payment
    - change: later
      workflow: [sign a customer in through web_contacts, pay from a wallet, pick before payment, order several units, refund an order]
      plan: the link to the other members first, and the rest as a slice needs it
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | What starts on its own, and when? | Q7.2 to Q7.4 |

## Q8 · What does the business call each workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflows | `DBWF_ADD_ITEM`, `DBWF_ADD_UNIT`, `DBWF_RECORD_CUSTOMER`, `DBWF_PLACE_ORDER`, `DBWF_PAY_ORDER`, `DBWF_PICK_ORDER`, `DBWF_SHIP_ORDER`, `DBWF_CANCEL_ORDER`, `DBWF_VIEW_UNIT`, with public names `shop.<operation>` of the same words |
| `Q8.2` Events | `DBEV_ITEM_ADDED`, `DBEV_UNIT_ADDED`, `DBEV_CUSTOMER_RECORDED`, `DBEV_ORDER_PLACED`, `DBEV_ORDER_PAID`, `DBEV_ORDER_PICKED`, `DBEV_ORDER_SHIPPED`, `DBEV_ORDER_CANCELLED`, `DBEV_UNIT_VIEWED` |
| `Q8.3` Actors | `DBAC_SHOPKEEPER`, `DBAC_SHOPPER`, `DBAC_WAREHOUSE` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call each workflow, event and actor? | Q8.1 to Q8.3 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_0`:**

- `Q9.2` Real payment. A later change takes it from the customer's wallet, once wallets hold money.
- `Q9.7` Asking web_wallet or web_contacts whether a wallet address is real. Until the change that links
  the shop to them, the shopkeeper vouches for it.
- `Q9.8` Accounts and carts.
- `Q9.3` An order of several units, refunds and returns.
- `Q9.4` Picking before payment.
- `Q9.5` Prices that change, and stock counted as a number.

`Q9.6` **Not decided yet:** nothing.

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_0 leave out? | Q9.1 to Q9.8 |

## Q10 · Can you give examples?

`Q10.1` The examples start from an empty shop. A Teapot priced 2400 pence is the item, and `T-001` is its
first unit. The customer holds the wallet `7be2c41d`, and nobody the shop knows holds `0c93aa5f`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` An empty shop | The shopkeeper adds the Teapot at `2400` | The item is listed | This change |
| `Q10.3` An empty shop | The shopkeeper adds an item with an empty title | Refused: "An item needs a title." | This change |
| `Q10.4` An empty shop | The shopkeeper adds the Teapot at `cheap` | Refused: "A price is a whole number of pence, such as 2400." | This change |
| `Q10.5` The Teapot of Q10.2 | The shopkeeper adds the Teapot again | Refused: "This item is already in the catalog." | This change |
| `Q10.6` The Teapot of Q10.2 | The shopkeeper adds unit `T-001` of the Teapot | The unit is on the shelf | This change |
| `Q10.7` An empty shop | The shopkeeper adds a unit of item `99` | Refused: "No item of the catalog has this id." | This change |
| `Q10.8` The unit of Q10.6 | The shopkeeper adds another unit `T-001` | Refused: "A unit already has this barcode." | This change |
| `Q10.9` The Teapot of Q10.2 | The shopkeeper adds a unit with an empty barcode | Refused: "A unit needs a barcode." | This change |
| `Q10.10` The unit of Q10.6, on the shelf, and the customer of Q10.30 | The shopper orders it under `7be2c41d` | The unit is ordered | This change |
| `Q10.11` The unit of Q10.10, ordered | The shopper orders it again | Refused: "The unit is not on the shelf." | This change |
| `Q10.12` The customer of Q10.30 | The shopper orders unit `99` | Refused: "No unit has this id." | This change |
| `Q10.13` The unit of Q10.10, ordered | The shopper pays | The order is paid. The shop takes no step, since the unit is not picked | This change |
| `Q10.14` The unit of Q10.6, on the shelf | The shopper pays | Refused: "The order is not awaiting payment." | This change |
| `Q10.15` The unit of Q10.13, paid | The warehouse picks it | The unit is picked. The shop then ships it | This change |
| `Q10.16` The unit of Q10.10, ordered and unpaid | The warehouse picks it | Refused: "The order is not paid." | This change |
| `Q10.17` The unit of Q10.15, which the shop shipped | The warehouse ships it by hand | Refused: "The order is not picked." | This change |
| `Q10.18` The unit of Q10.10, ordered | The shopper cancels | The unit is back on the shelf | This change |
| `Q10.19` The unit of Q10.13, paid | The shopper cancels | Refused: "The order is not awaiting payment." | This change |
| `Q10.20` The unit of Q10.6 | The shopper views it | Its barcode and stage | This change |
| `Q10.21` An empty shop | The shopper views unit `99` | Refused: "No unit has this id." | This change |
| `Q10.22` An empty shop | The shopper adds the Teapot | Refused: "Not authorized." | This change |
| `Q10.23` The unit of Q10.13, paid | The shopper picks it | Refused: "Not authorized." | This change |
| `Q10.24` The Teapot of Q10.2 | The shopper adds a unit of it | Refused: "Not authorized." | This change |
| `Q10.25` The unit of Q10.6, on the shelf | The warehouse orders it | Refused: "Not authorized." | This change |
| `Q10.26` The unit of Q10.10, ordered | The shopkeeper pays for it | Refused: "Not authorized." | This change |
| `Q10.27` The unit of Q10.15, which the shop shipped | The shopper ships it | Refused: "Not authorized." | This change |
| `Q10.28` The unit of Q10.10, ordered | The warehouse cancels it | Refused: "Not authorized." | This change |
| `Q10.29` The unit of Q10.6 | A person who gives no name views it | Refused: "Not authorized." | This change |
| `Q10.30` An empty shop | The shopkeeper records the customer who holds `7be2c41d` | The customer is recorded | This change |
| `Q10.31` The customer of Q10.30 | The shopkeeper records `7be2c41d` again | Refused: "This customer is already recorded." | This change |
| `Q10.32` An empty shop | The shopkeeper records a customer with no wallet address | Refused: "A customer needs a wallet address." | This change |
| `Q10.33` An empty shop | A shopper records themselves | Refused: "Not authorized." | This change |
| `Q10.34` The unit of Q10.6, on the shelf | A shopper orders it under `0c93aa5f` | Refused: "An order needs a recorded customer, who holds a wallet." | This change |
| `Q10.35` The order of Q10.18, cancelled | The shopper orders the unit again | The unit is ordered | This change |

```yaml
RN-1:
  kind: case
  title: "The shopkeeper lists an item"
  from: [Q10.1, Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add item
    caller: shopkeeper
    given: an empty shop
    request: {title: Teapot, price: "2400"}
    then: item added
    shows: {message: The item is listed.}
    keeps: the Teapot at 2400 pence, and a trail entry
    because: no item has the title, and the price is a whole number of pence

RN-2:
  kind: case
  title: "An item needs a title"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add item
    caller: shopkeeper
    given: an empty shop
    request: {title: "", price: "2400"}
    then: refused
    shows: {message: An item needs a title.}
    keeps: only a trail entry
    because: the title is checked before the catalog

RN-3:
  kind: case
  title: "A price is a whole number of pence"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add item
    caller: shopkeeper
    given: an empty shop
    request: {title: Teapot, price: cheap}
    then: refused
    shows: {message: "A price is a whole number of pence, such as 2400."}
    keeps: only a trail entry
    because: a price is a whole number of pence

RN-4:
  kind: case
  title: "A title the catalog holds"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add item
    caller: shopkeeper
    after: [RN-1]
    given: the Teapot of RN-1
    request: {title: Teapot, price: "3000"}
    then: refused, title in use
    shows: {message: This item is already in the catalog.}
    keeps: only a trail entry
    because: no two items share a title

RN-5:
  kind: case
  title: "The shopkeeper puts a unit on the shelf"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add unit
    caller: shopkeeper
    after: [RN-1]
    given: the Teapot of RN-1
    request: {item: "@RN-1", barcode: T-001}
    then: unit added
    shows: {message: The unit is on the shelf.}
    keeps: unit T-001 on the shelf, a unit of the Teapot, and a trail entry
    because: the item is listed, and no unit has the barcode

RN-6:
  kind: case
  title: "A unit of an item the catalog lacks"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add unit
    caller: shopkeeper
    given: an empty shop
    request: {item: "99", barcode: T-009}
    then: refused, item not listed
    shows: {message: No item of the catalog has this id.}
    keeps: only a trail entry
    because: a unit is a unit of a listed item

RN-7:
  kind: case
  title: "A barcode a unit has"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add unit
    caller: shopkeeper
    after: [RN-1, RN-5]
    given: the unit of RN-5
    request: {item: "@RN-1", barcode: T-001}
    then: refused, barcode in use
    shows: {message: A unit already has this barcode.}
    keeps: only a trail entry
    because: no two units share a barcode

RN-8:
  kind: case
  title: "A unit needs a barcode"
  from: [Q10.9]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add unit
    caller: shopkeeper
    after: [RN-1]
    given: the Teapot of RN-1
    request: {item: "@RN-1", barcode: ""}
    then: refused
    shows: {message: A unit needs a barcode.}
    keeps: only a trail entry
    because: the barcode is checked before the catalog

RN-9:
  kind: case
  title: "A shopper orders a unit"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5, RN-29]
    given: the unit of RN-5, on the shelf, and the customer of RN-29
    request: {unit: "@RN-5", customer: 7be2c41d}
    then: order placed
    shows: {message: The unit is ordered for you.}
    keeps: the unit, now ordered, and a trail entry
    because: the unit is on the shelf, and the shop knows the customer

RN-10:
  kind: case
  title: "A unit already ordered"
  from: [Q10.11]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered
    request: {unit: "@RN-5", customer: 7be2c41d}
    then: refused, unit not on the shelf
    shows: {message: The unit is not on the shelf.}
    keeps: only a trail entry
    because: each unit sells once

RN-11:
  kind: case
  title: "A unit the shop lacks"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-29]
    given: the customer of RN-29, and no units
    request: {unit: "99", customer: 7be2c41d}
    then: refused, unit not stocked
    shows: {message: No unit has this id.}
    keeps: only a trail entry
    because: the shop holds no such unit

RN-12:
  kind: case
  title: "A shopper pays"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered
    request: {unit: "@RN-5"}
    then: order paid
    shows: {message: The order is paid.}
    keeps: the unit, now paid, and a trail entry
    delivers: []
    because: the order awaits payment, and a paid unit waits for the warehouse before it ships

RN-13:
  kind: case
  title: "A payment for a unit on the shelf"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: shopper
    after: [RN-1, RN-5]
    given: the unit of RN-5, on the shelf
    request: {unit: "@RN-5"}
    then: refused, not awaiting payment
    shows: {message: The order is not awaiting payment.}
    keeps: only a trail entry
    because: nobody ordered the unit

RN-14:
  kind: case
  title: "The warehouse picks a paid order"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the unit of RN-12, paid
    request: {unit: "@RN-5"}
    then: order picked
    shows: {message: The unit is picked.}
    keeps: the unit, now picked, and a trail entry. The shop then ships it
    delivers: [order shipped]
    because: the order is paid, and a picked unit that is paid for ships at once

RN-15:
  kind: case
  title: "An unpaid order is not picked"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered and unpaid
    request: {unit: "@RN-5"}
    then: refused, not paid
    shows: {message: The order is not paid.}
    keeps: only a trail entry
    because: the warehouse picks only a paid order

RN-16:
  kind: case
  title: "The shop has already shipped a picked unit"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: ship order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9, RN-12, RN-14]
    given: the unit of RN-14, which the shop shipped when it was picked
    request: {unit: "@RN-5"}
    then: refused, not picked
    shows: {message: The order is not picked.}
    keeps: only a trail entry
    because: the pick shipped the unit at once, so it is no longer picked

RN-17:
  kind: case
  title: "A shopper cancels an unpaid order"
  from: [Q10.18]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered
    request: {unit: "@RN-5"}
    then: order cancelled
    shows: {message: The order is cancelled.}
    keeps: the unit, back on the shelf, and a trail entry
    because: the order awaits payment

RN-18:
  kind: case
  title: "A paid order does not cancel"
  from: [Q10.19]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the unit of RN-12, paid
    request: {unit: "@RN-5"}
    then: refused, not awaiting payment
    shows: {message: The order is not awaiting payment.}
    keeps: only a trail entry
    because: only an unpaid order cancels

RN-19:
  kind: case
  title: "A shopper views a unit"
  from: [Q10.20]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view unit
    caller: shopper
    after: [RN-1, RN-5]
    given: the unit of RN-5, on the shelf
    request: {unit: "@RN-5"}
    then: unit viewed
    keeps: only a trail entry
    because: anyone who gives a name may see a unit

RN-20:
  kind: case
  title: "A unit the shop lacks is not shown"
  from: [Q10.21]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view unit
    caller: shopper
    given: an empty shop
    request: {unit: "99"}
    then: refused, unit not stocked
    shows: {message: No unit has this id.}
    keeps: only a trail entry
    because: the shop holds no such unit

RN-21:
  kind: case
  title: "A shopper does not change the catalog"
  from: [Q10.22]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add item
    caller: shopper
    given: an empty shop
    request: {title: Teapot, price: "2400"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the shopkeeper changes the catalog, and the name is checked first

RN-22:
  kind: case
  title: "A shopper does not pick"
  from: [Q10.23]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the unit of RN-12, paid
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the warehouse picks, and the name is checked first

RN-23:
  kind: case
  title: "A shopper does not stock the shelf"
  from: [Q10.24]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: add unit
    caller: shopper
    after: [RN-1]
    given: the Teapot of RN-1
    request: {item: "@RN-1", barcode: T-002}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the shopkeeper stocks the shelf, and the name is checked first

RN-24:
  kind: case
  title: "The warehouse does not order"
  from: [Q10.25]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: "warehouse"
    after: [RN-1, RN-5, RN-29]
    given: the unit of RN-5, on the shelf
    request: {unit: "@RN-5", customer: 7be2c41d}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only a shopper orders, and the name is checked first

RN-25:
  kind: case
  title: "The shopkeeper does not pay"
  from: [Q10.26]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: "shopkeeper"
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only a shopper pays, and the name is checked first

RN-26:
  kind: case
  title: "A shopper does not ship"
  from: [Q10.27]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: ship order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12, RN-14]
    given: the unit of RN-14, which the shop shipped
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the warehouse ships by hand, and the name is checked first

RN-27:
  kind: case
  title: "The warehouse does not cancel"
  from: [Q10.28]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: "warehouse"
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the unit of RN-9, ordered
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only a shopper cancels, and the name is checked first

RN-28:
  kind: case
  title: "A person with no name sees nothing"
  from: [Q10.29]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view unit
    caller: ""
    after: [RN-1, RN-5]
    given: the unit of RN-5
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: a person must give a name, and the name is checked first

RN-29:
  kind: case
  title: "The shopkeeper records a customer"
  from: [Q10.30]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: record customer
    caller: shopkeeper
    given: an empty shop
    request: {wallet address: 7be2c41d}
    then: customer recorded
    shows: {message: "The customer is recorded."}
    keeps: the customer with the wallet address 7be2c41d, and a trail entry
    because: no customer has the wallet address

RN-30:
  kind: case
  title: "A customer the shop knows"
  from: [Q10.31]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: record customer
    caller: shopkeeper
    after: [RN-29]
    given: the customer of RN-29
    request: {wallet address: 7be2c41d}
    then: refused, customer known
    shows: {message: "This customer is already recorded."}
    keeps: only a trail entry
    because: the shop keeps each wallet address once

RN-31:
  kind: case
  title: "A customer needs a wallet address"
  from: [Q10.32]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: record customer
    caller: shopkeeper
    given: an empty shop
    request: {wallet address: ""}
    then: refused
    shows: {message: "A customer needs a wallet address."}
    keeps: only a trail entry
    because: every customer holds a wallet

RN-32:
  kind: case
  title: "A shopper does not record themselves"
  from: [Q10.33]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: record customer
    caller: shopper
    given: an empty shop
    request: {wallet address: 7be2c41d}
    then: refused
    shows: {message: "Not authorized."}
    keeps: only a trail entry
    because: the shopkeeper vouches for each wallet address

RN-33:
  kind: case
  title: "No order without a wallet"
  from: [Q10.34]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5]
    given: the unit of RN-5, on the shelf, and no customers
    request: {unit: "@RN-5", customer: 0c93aa5f}
    then: refused, no wallet
    shows: {message: "An order needs a recorded customer, who holds a wallet."}
    keeps: the unit on the shelf, and a trail entry
    because: no customer has the wallet address

RN-34:
  kind: case
  title: "A cancelled unit sells again"
  from: [Q10.35]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-17]
    given: the unit of RN-17, back on the shelf
    request: {unit: "@RN-5", customer: 7be2c41d}
    then: order placed
    shows: {message: "The unit is ordered for you."}
    keeps: the unit, now ordered, and a trail entry
    because: the cancel put the unit back on the shelf
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show each operation, with real values? | Q10.1 to Q10.35 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` `web_shop` exists to test how a process waits: a join that takes the next step only when its
record stands in the right stage, and a deadline that time starts. It stays small. Each later need
arrives as its own change request. CR_0 states the requirements of RI-2 instance 6's shop, and adds
the wallet.
