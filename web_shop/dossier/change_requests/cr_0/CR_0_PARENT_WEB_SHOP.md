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
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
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

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_shop`. The web_shop domain owner decides every rule here.
2. `purpose.shop` · A small online shop on one machine, made to test how a process waits. The shopkeeper lists items in the catalog and puts units of them on the shelf. A shopper orders one unit and pays for it. The warehouse then picks it, and the shop ships it as soon as it is picked.
3. `purpose.wallet_customers` · Every customer holds a wallet. web_contacts vouches for wallet holders alone, so only they can join the shop. The shop takes an order only from a customer who joined.
4. `purpose.wait_for_payment` · An order waits for its payment. The shop expires an order left unpaid for `setting.payment_wait`, and its unit may then be ordered again.
5. `purpose.one_unit` · Each unit sells once. An order is its own record with a stage of its own, and it claims one unit. Payment is a pretence: the shop moves no money out of any wallet. It keeps no accounts and no carts.
6. `scope.authority` · web_shop claims authority of its own. It takes customers' orders, so its owner, not the platform's domains authority, decides every change to its rules. It reads no other domain.
7. `scope.federation` · The `web` federation may compose web_shop. Its manifest lets web_shop ask web_contacts to vouch for a signed-in person, and lets web_contacts ask web_shop to forget one. No other federation may compose web_shop.
8. `scope.subdomain` · web_shop has one subdomain, `shop`, which keeps the catalog, the shelf, the customers and their orders.
9. `scope.later` · This change leaves out real payment, which a later change takes from the customer's wallet once wallets hold money; accounts and carts; an order of several units, refunds and returns; picking before payment; prices that change, and stock counted as a number; and a list of the units for sale, so a shopper orders by the unit's id. Nothing waits on a decision.
10. `scope.owner_principal` · Bhash Ganti, `owner@omnibachi.org`, owns web_shop. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.pick_first` | Later | Picking before payment. Shipping then waits for both, in either order |
| `scope.more_orders` | Later | Orders of several units, refunds and returns. Intended, not committed |

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.catalog` | Every item the shop lists | Shelf |
| `term.item` | A thing the shop sells, listed in the catalog with its title and price | Unit |
| `term.title` | The name of an item, as the catalog shows it. No two items share one | Barcode |
| `term.price` | What an item costs, as a whole number of pence, such as `2400` for £24 | Payment |
| `term.unit` | One physical piece of an item, which sells once | Item |
| `term.barcode` | The label that names one unit. No two units share one | Title |
| `term.shelf` | The units the shop holds | Catalog |
| `term.order` | A customer's claim on one unit. As an input, its id | Unit |
| `term.stage` | Where an order stands: ordered, paid, picked or shipped | Status |
| `term.shopkeeper` | The person who lists items and adds units: one who holds the role `shopkeeper` | Customer |
| `term.customer` | A shopper who joined the shop | Shopper |
| `term.warehouse` | The person who picks and ships: one who holds the role `warehouse` | Shopkeeper |
| `term.activity_trail` | The list of every request, admitted or refused, in order | Debug log |
| `term.debug_log` | The platform's timestamped log of each run's start and end | Activity trail |
| `term.shopper` | A person who signed in, and for whom web_contacts vouches because they hold a wallet | Customer |
| `term.contact_reference` | web_contacts' own reference for a person, which it gives web_shop alone | The reference web_wallet gets for the same person |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.shopkeeper` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `shopkeeper` while they hold the role. The cases use Isha Adams, `isha.adams@omnibachi.org`, from the cast | Lists items in the catalog, puts units on the shelf, lists the orders, and may expire an unpaid order by hand | Order, pay or pick |
| `actor.shopper` | A person. By web_contacts' reference for them, which the platform gives in place of their sign-in name when web_contacts vouches for them. A person with no wallet gets no reference, and web_shop sees them under no name | Joins the shop, orders a unit, pays for and cancels their own orders, lists their own orders, and views a unit | Learn another person's orders; change the catalog; pick or ship |
| `actor.warehouse` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `warehouse` while they hold the role. The cases use Liam Adams, `liam.adams@omnibachi.org`, from the cast | Picks a paid order, and may ship a picked order by hand | Pay for an order |
| `actor.web_contacts` | A member. By its key, as `policy.members` says | Asks the shop to forget a person web_contacts forgot | Learn whether the person was a customer |

1. `policy.roles` · The shopkeeper and the warehouse are roles. The domain owner assigns each one and revokes it, and a person acts in one only while they hold it. Each workflow admits its caller by the kind of actor they act as: the shopkeeper and the warehouse by role, a shopper as a person, and web_contacts as a member. web_shop never learns a shopper's name, email address or wallet address.
2. `policy.roles_apart` · Nobody holds the shopkeeper role and the warehouse role together, so nobody both lists a unit and hands it out. The platform refuses the second role when the owner assigns it. It also refuses every run in either role while one person holds both.
3. `policy.own_record` · The shopkeeper may expire an order of their own, and the warehouse may pick and ship one. Each step follows what the customer already did, and moves no money.
4. `policy.sign_in` · The platform mails a sign-in link to the address a person gives. Opening the link proves that the person controls that address. The link works once, within 15 minutes, and the sign-in lasts until the person signs out or the server stops. Every workflow a person starts, for themselves or in a role, needs that proof. So a caller who only states a name starts nothing. A person with two addresses counts as two people.
5. `policy.trust_sign_in` · We trust that only the person opens mail sent to their address. We looked at the link: it works once and soon ends, and the browser keeps only the session's random identifier. We look again when an order moves money.
6. `policy.trust_web_contacts` · We trust web_contacts to name the right person. We looked at how it knows people: a mailed link proves an address, and one contact holds each address. We look again when web_contacts changes how it knows people.
7. `policy.members` · Another member never starts a workflow here by command. It sends a request, a reply or an event. The platform knows the member by its key, which signs each message between two platforms. When one platform runs both members, it reads the message from the sender's own store.
8. `policy.trust_members` · We trust that only the member holds its key, and that a platform which runs both members names each sender truthfully. We looked at the key: it signs every message and every answer. We look again when somebody else runs a member's platform.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.add_item` | `shop.add_item` | `actor.shopkeeper` | Lists an item in the catalog |
| `workflow.add_unit` | `shop.add_unit` | `actor.shopkeeper` | Puts one unit of a listed item on the shelf |
| `workflow.place_order` | `shop.place_order` | `actor.shopper`, once they joined | Orders a unit nobody has ordered, for the customer |
| `workflow.pay_order` | `shop.pay_order` | `actor.shopper`, for their own order | Pays for an ordered order |
| `workflow.pick_order` | `shop.pick_order` | `actor.warehouse` | Picks a paid order |
| `workflow.ship_order` | `shop.ship_order` | The shop, when a paid order stands picked; or `actor.warehouse`, by hand | Ships a picked order |
| `workflow.cancel_order` | `shop.cancel_order` | `actor.shopper`, for their own order | Cancels an unpaid order, so the unit may be ordered again |
| `workflow.expire_order` | `shop.expire_order` | The shop, when an order waits too long; or `actor.shopkeeper`, by hand | Cancels an unpaid order |
| `workflow.forget_customer` | `shop.forget` | `actor.web_contacts`, through the service `forget` | Erases the reference of the customer it names. The orders stay |
| `workflow.view_unit` | `shop.view_unit` | `actor.shopkeeper`, `actor.shopper` or `actor.warehouse` | Shows a unit's item and barcode |
| `workflow.list_orders` | `shop.list_orders` | `actor.shopkeeper` or `actor.warehouse` | Lists the orders, never a customer |
| `workflow.list_my_orders` | `shop.my_orders` | `actor.shopper`, once they joined | Lists the customer's own orders |
| `workflow.join_shop` | `shop.join_shop` | `actor.shopper` | Makes a wallet holder a customer, once |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.item_added` | `workflow.add_item` | Once per successful run | The item, and no name | Nobody |
| `event.unit_added` | `workflow.add_unit` | Once per successful run | The unit, and no name | Nobody |
| `event.order_placed` | `workflow.place_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_paid` | `workflow.pay_order` | Once per successful run | The order, and no customer | `workflow.ship_order`, when the order stands picked |
| `event.order_picked` | `workflow.pick_order` | Once per successful run | The order, and no customer | `workflow.ship_order`, when the order stands picked |
| `event.order_shipped` | `workflow.ship_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_cancelled` | `workflow.cancel_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_expired` | `workflow.expire_order` | Once per successful run | The order, and no customer | Nobody |
| `event.orders_listed` | `workflow.list_orders` | Once per successful run | Nothing | Nobody |
| `event.my_orders_listed` | `workflow.list_my_orders` | Once per successful run | Nothing | Nobody |
| `event.unit_viewed` | `workflow.view_unit` | Once per successful run | The unit, and no name | Nobody |
| `event.shop_joined` | `workflow.join_shop` | Once per successful run | The customer, and no name | Nobody |
| `event.settled` | `workflow.forget_customer` | Once per customer forgotten | The customer's id, and no reference | Nobody |

1. `policy.order_events` · The events of an order carry the order, so every event of one order meets the others in the order they happened.
2. `policy.ship_waits_for_pick` · When an order is paid or picked, the shop looks at the order's stage, and ships it at once when it stands picked. A paid order waits for the warehouse, so the shop takes no step on its payment, and the later pick ships it. An order that has already shipped needs nothing more.
3. `policy.unpaid_waits` · When an order has stood ordered for `setting.payment_wait`, the shop expires it, and the order moves to cancelled. An order paid in time never expires. The shopkeeper may also expire an unpaid order by hand.
4. `policy.own_orders` · The platform finds the customer by the reference the person signed in under, and makes them the owner of each order they place. They pay for, cancel and list only their own orders. For another person's order they hear “You have no such order.” A person who has not joined hears “Only a customer may do this. Join the shop first.”

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.item` | `title` | The item's title | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.item` | `price` | The item's price, in pence | A whole number | Nobody |
| `record.item` | `stage` | Listed | One of the stages | Nobody |
| `record.unit` | `barcode` | The unit's barcode | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.unit` | `item` | The item it is a unit of | The item's id | Nobody |
| `record.unit` | `stage` | On shelf, for good | One of the stages | Nobody |
| `record.customer` | `contact_reference` | web_contacts' reference for the person, until the shop forgets them | Unique within the service, exactly as given | `workflow.forget_customer` erases it |
| `record.customer` | `stage` | Joined or forgotten | One of the stages | `workflow.forget_customer` |
| `record.order` | `customer` | The customer who placed it, who owns it | The customer's id | Nobody |
| `record.order` | `unit` | The unit it claims | The unit's id, unique within the service among orders that are ordered, paid, picked or shipped | Nobody |
| `record.order` | `stage` | Ordered, paid, picked, shipped or cancelled | One of the stages | The order workflows |

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.payment_wait` | How long an order waits for payment. The business may change it without changing the rules | 1 hour, 3,600 seconds |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.add_item` | `record.item` | Nothing | `workflow.add_item` | listed |
| `transition.add_unit` | `record.unit` | Nothing | `workflow.add_unit` | on shelf |
| `transition.join` | `record.customer` | Nothing | `workflow.join_shop` | joined |
| `transition.order` | `record.order` | Nothing | `workflow.place_order` | ordered |
| `transition.pay` | `record.order` | ordered | `workflow.pay_order` | paid |
| `transition.pick` | `record.order` | paid | `workflow.pick_order` | picked |
| `transition.ship` | `record.order` | picked | `workflow.ship_order` | shipped |
| `transition.cancel` | `record.order` | ordered | `workflow.cancel_order` | cancelled |
| `transition.expire` | `record.order` | ordered | `workflow.expire_order` | cancelled |
| `transition.forget` | `record.customer` | joined | `workflow.forget_customer` | forgotten |

1. `policy.unit_stages` · A unit stays on the shelf's list for good, and carries no order stage. A shipped order stays on record, so its unit never sells again. A cancelled order stays on record too, and its unit may be ordered again.
2. `privacy.no_reference_out` · The activity trail keeps no contact reference. No event and no list shows one. The list of orders never shows a customer.
3. `privacy.activity_trail` · The shop keeps an activity trail, as every domain does. Each request, admitted or refused, adds one entry: who asked, the operation, its position and time, the request identity, the ids of the records it changed, and the outcome. Support staff review it, and nobody changes or removes an entry.
4. `privacy.debug_log` · The platform keeps a debug log for troubleshooting: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome. It holds no inputs, results or names. Support staff read it and the activity trail, and never change a unit or an order.
5. `privacy.no_names` · The shop keeps no name, no email address and no wallet address. Only web_contacts can tell which person its reference names. No event and no result shows a reference, and viewing a unit never shows who ordered it.
6. `policy.one_live_order` · A unit sits in at most one order that is ordered, paid, picked or shipped. A cancelled order gives up its unit for good. A shipped order keeps it, so a unit sells once.
7. `policy.forget` · When web_contacts forgets a person, the shop erases the customer's contact reference, and forgotten is final. The customer's orders stay, and nobody can name their customer. A person who returns joins again under a new reference.
8. `privacy.protected_reference` · The customer's contact reference is protected, by the class `person link`. Whoever holds it could link an order to a person, so no workflow shows it.

| Name | Who learns it | What they learn | About whom | Why |
| --- | --- | --- | --- | --- |
| `privacy.joined_already` | A shopper | That they have already joined | Themselves | The shopper learns that they can order at once |

### Rules for every workflow

1. `policy.check_order` · Each person signs in, opens the shop's page, chooses an operation, fills its fields and sends it. The shop checks who asks first, then the fields, then the records the request names. It shows one status, and the interaction ends.
2. `policy.same_record` · Two items are the same when their titles are the same, and two units when their barcodes are the same. Each comparison ignores letter case and the spaces at either end. Two customers are the same when their contact references match exactly.
3. `testing.shop` · The cases start from an empty shop. A Teapot priced 2400 pence is the item, and `T-001` is its first unit.
4. `testing.references` · The cases use two references: the shopper's, `d4b81f37`, and a second wallet holder's, `7a90c2ee`.
