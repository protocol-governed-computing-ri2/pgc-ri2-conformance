# CR_0 Contract · web_shop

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
10. `scope.owner_principal` · Bhash Ganti, `bachipeachy@gmail.com`, owns web_shop. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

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
