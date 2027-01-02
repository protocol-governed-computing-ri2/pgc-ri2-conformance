# CR_0 · web_shop

## Non-authoritative

> web_shop exists to test how a process waits: a join that takes the next step only when its
> record stands in the right stage, and a deadline that time starts. It stays small, and each later
> need arrives as its own change request.
>
> The catalog and the shelf come first, because an order names a unit on the shelf. Joining comes
> next, because the shop takes an order only from a customer who joined. The order's
> stages follow in the order they happen, and viewing a unit comes last.
>
> ## Problem statement · `web_shop`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_shop` | `CR_0`: the shop, its customers, its orders, and the wait for payment. A person who holds a wallet signs in through web_contacts, joins the shop, and owns their orders | The web_shop owner | The worker, as the owner's proxy | Owner, at instance 7 |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Add item | The shopkeeper lists a thing the shop sells. | [CR_0_ADD_ITEM.md](CR_0_ADD_ITEM.md) |
> | Add unit | The shopkeeper puts one piece of a listed item on the shelf. | [CR_0_ADD_UNIT.md](CR_0_ADD_UNIT.md) |
> | Place an order | A customer orders a unit nobody has ordered. | [CR_0_PLACE_ORDER.md](CR_0_PLACE_ORDER.md) |
> | Pay for an order | Payment moves no money. | [CR_0_PAY_ORDER.md](CR_0_PAY_ORDER.md) |
> | Pick an order | The warehouse picks a paid order. | [CR_0_PICK_ORDER.md](CR_0_PICK_ORDER.md) |
> | Ship an order | The shop ships a picked order at once. | [CR_0_SHIP_ORDER.md](CR_0_SHIP_ORDER.md) |
> | Cancel an order | A customer cancels an order until they pay. | [CR_0_CANCEL_ORDER.md](CR_0_CANCEL_ORDER.md) |
> | Expire an order | An unpaid order expires after `setting.payment_wait`. | [CR_0_EXPIRE_ORDER.md](CR_0_EXPIRE_ORDER.md) |
> | Forget a customer | When web_contacts forgets a person, no shop record names them any more. | [CR_0_FORGET_CUSTOMER.md](CR_0_FORGET_CUSTOMER.md) |
> | View unit | Anyone who signs in sees a unit's item and barcode, and never who ordered it. | [CR_0_VIEW_UNIT.md](CR_0_VIEW_UNIT.md) |
> | List the orders | The shopkeeper and the warehouse list the orders. | [CR_0_LIST_ORDERS.md](CR_0_LIST_ORDERS.md) |
> | List my orders | A customer lists their own orders. | [CR_0_LIST_MY_ORDERS.md](CR_0_LIST_MY_ORDERS.md) |
> | Join the shop | A wallet holder joins once, with one click. | [CR_0_JOIN_SHOP.md](CR_0_JOIN_SHOP.md) |
>
> ---
>
> ### Q1 · What is the domain name?
>
> `Q1.1` `web_shop`
>
> ### Q2 · What is the domain for?
>
> `Q2.1` A small online shop on one machine, made to test how a process waits. The shopkeeper lists
> items in the catalog and puts units of them on the shelf. A shopper orders one unit and pays for
> it. The warehouse then picks it, and the shop ships it as soon as it is picked.
>
> `Q2.5` Every customer holds a wallet. web_contacts vouches for each person who holds one, and the
> shop takes an order only from a customer who joined.
>
> `Q2.2` An order waits for its payment. An order left unpaid for an hour cancels itself, and its
> unit may be ordered again by the next customer.
>
> `Q2.3` Each unit sells once. Payment is a pretence: the shop moves no money out of any wallet. It
> keeps no accounts and no carts, and an order is one unit.
>
> `Q2.4` web_shop claims authority of its own. It takes customers' orders, so its owner, not the
> platform's domains authority, decides every change to its rules. It reads no other domain.
>
> `Q2.7` The `web` federation may compose web_shop. Its manifest lets web_shop ask web_contacts to
> vouch for a signed-in person, and lets web_contacts ask web_shop to forget one. No other
> federation may compose web_shop.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | Who may shop, and does the shop take money? | Q2.3, Q2.5 |
> | C2.2 | What may web_shop ask of another member? | Q2.7 |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.1` **The catalog.** Each item keeps its title and its price.
>
> `Q6.3` **The activity trail.** The shop keeps an activity trail, as every domain does. Each
> request, admitted or refused, adds one entry: who asked, the operation, its position and time, the
> request identity, the ids of the records it changed, and the outcome. Support staff review it, and
> nobody changes or removes an entry.
>
> `Q6.4` **The debug log.** The platform keeps a debug log for troubleshooting: a line with a timestamp
> when each run starts, naming the public operation, and one when it ends, with its outcome. It holds
> no inputs, results or names.
>
> `Q6.5` **What stays private.** The shop keeps no name, no email address and no wallet address.
> Only web_contacts can tell which person its reference names. No event and no result shows a
> reference, and viewing a unit never shows who ordered it.
>
> `Q6.6` **Terms.**
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.7` Catalog | Every item the shop lists | Shelf |
> | `Q6.8` Item | A thing the shop sells, listed in the catalog with its title and price | Unit |
> | `Q6.9` Title | The name of an item, as the catalog shows it. No two items share one | Barcode |
> | `Q6.10` Price | What an item costs, as a whole number of pence, such as `2400` for £24 | Payment |
> | `Q6.11` Unit | One physical piece of an item, which sells once | Item |
> | `Q6.12` Barcode | The label that names one unit. No two units share one | Title |
> | `Q6.16` Shopkeeper | The person who lists items and adds units: one who holds the role `shopkeeper` | Customer |
> | `Q6.18` Warehouse | The person who picks and ships: one who holds the role `warehouse` | Shopkeeper |
> | `Q6.19` Activity trail | The list of every request, admitted or refused, in order | Debug log |
> | `Q6.20` Debug log | The platform's timestamped log of each run's start and end | Activity trail |
>
> 1. `Q6.24` **The unit** keeps its barcode and its item, and stays on the shelf's list for good.
> 2. `Q6.25` **The customer** keeps web_contacts' reference for the person, and nothing else about
>    them. A wallet address no longer reaches the shop.
> 3. `Q6.26` **The order** keeps its unit, its customer and its stage: ordered, paid, picked,
>    shipped or cancelled. A cancelled order stays on record.
> 4. `Q6.27` The activity trail keeps no contact reference. No event and no list shows one.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.29` Contact reference | web_contacts' own reference for a person, which it gives web_shop alone | The reference web_wallet gets for the same person |
> | `Q6.30` Customer | A shopper who joined the shop | Shopper |
> | `Q6.31` Shopper | A person who signed in, and for whom web_contacts vouches because they hold a wallet | Customer |
> | `Q6.32` Order | A customer's claim on one unit. As an input, its id | Unit |
> | `Q6.33` Stage | Where an order stands: ordered, paid, picked, shipped or cancelled | Status |
> | `Q6.34` Shelf | The units the shop holds | Catalog |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | What does the shop keep about a unit and a customer, and what stays private? | Q6.1, Q6.3 to Q6.5, Q6.24 to Q6.26 |
> | C6.2 | Which words could a reader take two ways? | Q6.6 to Q6.12, Q6.16, Q6.18 to Q6.20 |
> | C6.3 | Which record keeps what, and what stays private? | Q6.24 to Q6.27 |
> | C6.4 | Which words change their meaning? | Q6.29 to Q6.34 |
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two items are the same when their titles are the same. Two units are the same when their
> barcodes are the same, and each of these comparisons ignores letter case and the spaces at either
> end. Two customers are the same when their contact references match exactly.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C5.1 | When are two items, units or customers the same? | Q5.1 |
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` Shopkeeper, `DBAC_SHOPKEEPER` | Lists items in the catalog, puts units on the shelf, lists the orders, and may expire an unpaid order by hand | Order, pay or pick |
> | `Q3.2` Shopper, `DBAC_SHOPPER` | Joins the shop, orders a unit, pays for and cancels their own orders, lists their own orders, and views a unit | Learn another person's orders; change the catalog; pick or ship |
> | `Q3.3` Warehouse, `DBAC_WAREHOUSE` | Picks a paid order, and may ship a picked order by hand | Pay for an order |
> | `Q3.4` Support staff | Read the activity trail and the platform's debug log | Change a unit or an order |
>
> `Q3.5` **The shopper** is now a real person. They sign in once, with a link mailed to their
> address. When they open web_shop's pages, the platform asks web_contacts to vouch for them, and
> web_shop sees them only under web_contacts' reference. web_shop never learns their name, email
> address or wallet address. A person with no wallet gets no reference, and web_shop sees them under
> no name.
>
> `Q3.6` The shopkeeper and the warehouse are roles. The owner assigns each one and revokes it, and
> a person acts in one only while they hold it. The shopkeeper no longer records customers.
>
> `Q3.7` Nobody holds the shopkeeper role and the warehouse role together, so nobody both lists a
> unit and hands it out.
>
> `Q3.8` The shopkeeper may expire an order of their own, and the warehouse may pick and ship one.
> Each step follows what the customer already did, and moves no money.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who may shop, and how does the shop know them? | Q3.5, Q3.6 |
>
> ### Q4 · How does the interaction start and end?
>
> `Q4.1` Each person opens the shop's page, signs in, chooses an operation, fills its fields and
> sends it. The shop checks who asks first, then the fields, then the records the request names. It
> shows one status, and the interaction ends.
>
> | When | The person is told |
> | --- | --- |
> | `Q4.5` The caller may not use the operation | "Not authorized." |
>
> `Q4.17` **Order a unit, pay, pick, ship and cancel.** An order names one unit by its id, and each
> later step names the order by its id. A customer orders a unit nobody has ordered, and pays for
> their order. The warehouse picks a paid order. The shop ships a picked order at once, and the
> warehouse may also ship one by hand. A customer may cancel an order not yet paid, and its unit may
> be ordered again.
>
> | When | The person is told |
> | --- | --- |
> | `Q4.19` No unit has the id | "No unit has this id." |
> | `Q4.22` A payment or a cancel names an order that is not ordered and unpaid | "The order is not awaiting payment." |
>
> 1. `Q4.40` **An order is now its own record.** It names its unit and its customer, and it carries
>    the stage.
> 2. `Q4.43` **Your own orders only.** The platform finds the customer by the reference the person
>    signed in under, and makes them the owner of each order they place. They pay for, cancel and
>    list only their own orders. For another person's order they hear "You have no such order." A
>    person who has not joined hears "Only a customer may do this. Join the shop first."
> 3. `Q4.46` **Pick and ship.** The warehouse picks a paid order, and the shop ships it at once. A
>    shipped order stays on record, so its unit never sells again.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | How does each operation start, what does it check, and what is the person told? | Q4.1 to Q4.30 |
> | C4.2 | What does a person do before they order, and whose orders do they reach? | Q4.40 to Q4.45 |
> | C4.3 | How does an order end? | Q4.46 to Q4.48 |
> | C4.4 | Who sees which orders? | Q4.49 to Q4.51 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Each operation announces one event when it succeeds. Each event carries the record it is
> about, and no name.
>
> | Change | Workflow | Plan |
> | --- | --- | --- |
> | `Q7.5` `CR_0` | The shop, its customers, its orders and the wait for payment | This change |
> | `Q7.6` Later | Picking before payment | Shipping then waits for both, in either order |
> | `Q7.7` Later | Orders of several units, refunds and returns | Intended, not committed |
>
> `Q7.9` Each operation announces one event when it succeeds. The events of an order carry the
> order, and no customer.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | What starts on its own, and when? | Q7.3, Q7.4 |
> | C7.2 | What starts on its own, and when? | Q7.10, Q7.11 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflows | `DBWF_ADD_ITEM`, `DBWF_ADD_UNIT`, `DBWF_PLACE_ORDER`, `DBWF_PAY_ORDER`, `DBWF_PICK_ORDER`, `DBWF_SHIP_ORDER`, `DBWF_CANCEL_ORDER`, `DBWF_VIEW_UNIT`, with public names `shop.<operation>` of the same words |
> | `Q8.2` Events | "item added", "unit added", "order placed", "order paid", "order picked", "order shipped", "order cancelled", "unit viewed" |
> | `Q8.3` Actors | `DBAC_SHOPKEEPER`, `DBAC_SHOPPER`, `DBAC_WAREHOUSE` |
> | `Q8.4` Workflows | `DBWF_JOIN_SHOP`, `DBWF_EXPIRE_ORDER`, `DBWF_LIST_ORDERS`, `DBWF_LIST_MY_ORDERS`. Public names are `shop.<operation>`, and `shop.my_orders` |
> | `Q8.5` Events | "shop joined", "order expired", "orders listed", "my orders listed" |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call each workflow, event and actor? | Q8.1 to Q8.3 |
> | C8.2 | What does the business call the new workflows and events? | Q8.4, Q8.5 |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.1` **Out of scope, in instance 7's `CR_0`:**
>
> - `Q9.2` Real payment. A later change takes it from the customer's wallet, once wallets hold money.
> - `Q9.8` Accounts and carts.
> - `Q9.3` An order of several units, refunds and returns.
> - `Q9.4` Picking before payment.
> - `Q9.5` Prices that change, and stock counted as a number.
>
> `Q9.6` **Not decided yet:** nothing.
>
> `Q9.9` **Out of scope, in instance 7's `CR_1`:**
>
> - `Q9.11` A list of the units for sale. A shopper still orders by the unit's id.
>
> `Q9.12` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_0 leave out? | Q9.1 to Q9.6, Q9.8 |
> | C9.2 | What does CR_1 leave out? | Q9.9, Q9.11, Q9.12 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` The examples start from an empty shop. A Teapot priced 2400 pence is the item, and `T-001`
> is its first unit.
>
> `Q10.36` The examples use two references: the shopper's, `d4b81f37`, and a second wallet holder's,
> `7a90c2ee`.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which successes and refusals show each operation, with real values? | Q10.1 to Q10.9, Q10.21, Q10.22, Q10.24, Q10.26, Q10.28, Q10.29 |
> | C10.2 | Which successes and refusals show each operation, with real values? | Q10.36 to Q10.67 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` `web_shop` exists to test how a process waits: a join that takes the next step only when its
> record stands in the right stage, and a deadline that time starts. It stays small. Each later need
> arrives as its own change request. CR_0 states the requirements of RI-2 instance 6's shop, and adds
> the wallet.

## Authoritative

### Domain

```yaml
domain: web_shop
why: >-
  web_shop is a small online shop, made to test how a process waits. It knows each customer only by web_contacts'
  reference.
owner: the web_shop owner
owner decides because: The shop takes customers' orders, so its owner decides every change to its rules.
federation: web
trail read by: support staff
```

### Information model

```yaml
# ---- What values are valid ----

# A price has only digits and no 0 at the start.
# Moat: 2 of the 13 workflows.
Price:
  category: Definition
  has:
    word: price
    tests: [only digits and no 0 at the start]
  otherwise: "A price is a whole number of pence, such as 2400."
  examples:
    "2400": a price, for £24
    cheap: not a price
  from: [Q4.4, Q6.10]

# A title is the same as another when only letter case or the spaces at either end differ, and we keep each as given.
# Moat: Add item.
Same title:
  category: Definition
  true when:
    thing: a title
    word: the same as another
    condition: only letter case or the spaces at either end differ, and we keep each as given
  examples:
    Teapot and teapot: the same
  from: [Q5.1]

# A barcode is the same as another when only letter case or the spaces at either end differ, and we keep each as given.
# Moat: Add unit.
Same barcode:
  category: Definition
  true when:
    thing: a barcode
    word: the same as another
    condition: only letter case or the spaces at either end differ, and we keep each as given
  examples:
    T-001 and t-001: the same
  from: [Q5.1]

# ---- What we keep, and how it may change ----

# The shop subdomain keeps each item, unit, customer and order.
# It holds the catalog, the units on the shelf with their orders, and the customers.
# Moat: every workflow.
Shop subdomain:
  category: Definition
  subdomain:
    subdomain: shop
    keeps: [item, unit, customer, order]
    holds: the catalog, the units on the shelf with their orders, and the customers
  from: [Q6.1, Q6.24, Q6.25, Q6.26]

# We keep each item under an item id, which we give and which never changes.
# It is at "listed", and "listed" is final.
# It starts at "listed".
# Moat: 2 of the 13 workflows.
Item:
  category: Definition
  kept:
    record: item
    under: item id
    stages: [listed]
    starts at: listed
    fields:
      title: {is: text, always there: "yes"}
      price: {is: a price, always there: "yes"}
  from: [Q6.1, Q6.8]

# We keep each unit under a unit id, which we give and which never changes.
# It is at "on shelf", and "on shelf" is final.
# It starts at "on shelf".
# Moat: 3 of the 13 workflows.
Unit:
  category: Definition
  kept:
    record: unit
    under: unit id
    stages: [on shelf]
    starts at: on shelf
    fields:
      barcode: {is: text, always there: "yes"}
      item: {is: an item, always there: "yes"}
  from: [Q6.11, Q6.24]

# We keep each customer under a customer id, which we give and which never changes.
# It is at "joined" or "forgotten", and "forgotten" is final.
# It starts at "joined", and may move from "joined" to "forgotten".
# Moat: 10 of the 13 workflows.
Customer:
  category: Definition
  kept:
    record: customer
    under: customer id
    stages: [joined, forgotten]
    starts at: joined
    moves:
      joined: [forgotten]
    fields:
      contact reference: {is: text, always there: until it is erased, personal: person link, names: a shopper}
  from: [Q4.52, Q6.25, Q6.29, Q6.30]

# We keep each order under an order id, which we give and which never changes. It belongs to its customer.
# It is at "ordered", "paid", "picked", "shipped" or "cancelled", and "shipped" or "cancelled" is final.
# It starts at "ordered", and may move from "ordered" to "paid" or "cancelled"; from "paid" to "picked"; from "picked" to "shipped".
# Moat: 8 of the 13 workflows.
Order:
  category: Definition
  kept:
    record: order
    under: order id
    belongs to: customer
    stages: [ordered, paid, picked, shipped, cancelled]
    starts at: ordered
    moves:
      ordered: [paid, cancelled]
      paid: [picked]
      picked: [shipped]
    fields:
      unit: {is: a unit, always there: "yes"}
      customer: {is: a customer, always there: "yes"}
  from: [Q4.40, Q4.43, Q6.26, Q6.33]

# ---- What is always true of it ----

# Two items must never hold the same title.
# Moat: Add item.
One title for each item:
  category: Constraint
  unique:
    record: item
    field: title
  otherwise: "This item is already in the catalog."
  from: [Q4.3, Q4.8, Q5.1]

# Two units must never hold the same barcode.
# Moat: Add unit.
One barcode for each unit:
  category: Constraint
  unique:
    record: unit
    field: barcode
  otherwise: "A unit already has this barcode."
  from: [Q4.12, Q4.15, Q5.1]

# Two customers must never hold the same contact reference.
# Moat: Join the shop.
One customer for each person:
  category: Constraint
  unique:
    record: customer
    field: contact reference
  otherwise: "You have already joined the shop."
  because: a person joins once
  from: [Q4.41, Q4.42, Q5.1]

# Two orders must never hold the same unit, while both are at "ordered", "paid", "picked" or "shipped".
# Moat: 6 of the 13 workflows.
One live order for each unit:
  category: Constraint
  unique:
    record: order
    field: unit
    while at: [ordered, paid, picked, shipped]
  otherwise: "This unit is already ordered."
  because: each unit sells once
  examples:
    a unit whose order was cancelled: anybody may order it again
    a unit whose order shipped: nobody orders it again
  from: [Q2.3, Q4.17, Q4.44, Q4.46]

# We must never delete a record.
# Moat: every workflow.
No record is deleted:
  category: Constraint
  never deleted:
    what: a record
  from: [Q4.53, Q6.24, Q6.26]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The unit card shows: item, barcode.
# Moat: View unit.
Unit card:
  category: Definition
  shows:
    card: unit card
    fields: [item, barcode]
  from: [Q4.30, Q4.49]

# The order card shows: order id, unit, stage.
# Moat: 2 of the 13 workflows.
Order card:
  category: Definition
  shows:
    card: order card
    fields: [order id, unit, stage]
  from: [Q4.50, Q4.51]

# The shopkeeper is a role.
# We know the shopkeeper by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 5 of the 13 workflows.
Shopkeeper:
  category: Definition
  known:
    who: the shopkeeper
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.1, Q3.6, Q6.16]

# The warehouse is a role.
# We know the warehouse by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 4 of the 13 workflows.
Warehouse:
  category: Definition
  known:
    who: the warehouse
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.3, Q3.6, Q6.18]

# A shopper is somebody who signed in.
# We know a shopper by the reference that web_contacts gives.
# That lasts one request. The platform asks web_contacts each time.
# Moat: 6 of the 13 workflows.
Shopper:
  category: Definition
  known:
    who: a shopper
    as: somebody who signed in
    by: the reference that web_contacts gives
    lasts: one request. The platform asks web_contacts each time
  from: [Q3.2, Q3.5, Q6.31]

# web_contacts is another domain.
# We know web_contacts by its key.
# That lasts one message.
# Moat: Forget a customer.
web_contacts:
  category: Definition
  known:
    who: web_contacts
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.9]

# ---- What is always true ----

# A list must never show more than 100 orders.
# Moat: 2 of the 13 workflows.
Most orders in a list:
  category: Constraint
  list limit:
    number: "100"
    record: order
  from: [Q4.50, Q4.51]

# An announcement must never carry a customer's contact reference.
# Moat: 6 of the 13 workflows.
No reference in an announcement:
  category: Constraint
  never announced:
    record: customer
    field: contact reference
  because: whoever holds it could link an order to a person
  from: [Q6.5, Q6.27]

# ---- What nobody may do or see ----

# Nobody may ask for a workflow unless a grant lets them.
# Moat: every workflow.
Nobody starts a workflow without a grant:
  category: Ban
  nobody may ask:
    what: a workflow
    unless: a grant lets them
  otherwise: "Not authorized."
  because: every request needs its own permission, and a stranger learns nothing more
  from: [Q4.5]

# Nobody may see a customer's contact reference.
# Moat: 6 of the 13 workflows.
Nobody sees a contact reference:
  category: Ban
  nobody may see:
    record: customer
    field: contact reference
  because: whoever holds it could link an order to a person
  from: [Q6.5, Q6.27]

# Nobody may hold the roles shopkeeper and warehouse together.
# Moat: 7 of the 13 workflows.
Nobody is both shopkeeper and warehouse:
  category: Ban
  nobody may hold:
    roles: [shopkeeper, warehouse]
  because: nobody both lists a unit and hands it out
  from: [Q3.7]

# ---- What we trust ----

# To know a shopper, we trust that web_contacts names the right person.
# We look again when web_contacts changes how it knows people.
# Moat: everything that rests on it. No workflow can check it.
web_contacts names the right person:
  category: Trust
  trust:
    to know: a shopper
    what: web_contacts names the right person
    moment: web_contacts changes how it knows people
  because: web_contacts proves an address with a mailed link, and one contact holds each address
  from: [Q3.5]

# To know web_contacts, we trust that only the member holds its key, and a platform that runs both members names each sender truthfully.
# We look again when somebody else runs the platform of a member.
# Moat: everything that rests on it. No workflow can check it.
Only the member holds its key:
  category: Trust
  trust:
    to know: web_contacts
    what: only the member holds its key, and a platform that runs both members names each sender truthfully
    moment: somebody else runs the platform of a member
  because: >-
    the key signs every message and every answer between two platforms. When one platform runs both members, it reads
    the message from the sender's own store
  from: [Q3.9]

# To know the shopkeeper and the warehouse, we trust that only the person opens mail sent to their address.
# We look again when an order moves money.
# Moat: everything that rests on it. No workflow can check it.
Only the person reads their mail:
  category: Trust
  trust:
    to know: [the shopkeeper, the warehouse]
    what: only the person opens mail sent to their address
    moment: an order moves money
  because: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
  from: [Q3.6, Q4.1]
```

### Where test cases start

```yaml
starts:
  an empty shop:
    given: no item, no unit and no customer
  one item:
    after: [add_item/case.lists]
    given: the Teapot at 2400 pence
  one unit:
    after: [add_item/case.lists, add_unit/case.on_shelf]
    given: the Teapot, and its unit T-001 on the shelf
  one customer:
    after: [join_shop/case.joins]
    given: the person under d4b81f37 joined
  a customer and a unit:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins]
    given: unit T-001 is on the shelf, and the person under d4b81f37 joined
  ordered:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders]
    given: the customer under d4b81f37 ordered unit T-001 and has not paid
  two customers:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, join_shop/case.second_person]
    given: the first customer ordered unit T-001, and the person under 7a90c2ee joined too
  paid:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, pay_order/case.pays]
    given: the customer paid for the order of unit T-001
  shipped:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, pay_order/case.pays, pick_order/case.picks]
    given: the warehouse picked the order, and the shop shipped it
  cancelled:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, cancel_order/case.cancels]
    given: the customer cancelled the order of unit T-001
  forgotten:
    after: [add_item/case.lists, add_unit/case.on_shelf, join_shop/case.joins, place_order/case.orders, forget_customer/case.forgets_after_an_order]
    given: the customer ordered unit T-001, and web_contacts then forgot them
```
