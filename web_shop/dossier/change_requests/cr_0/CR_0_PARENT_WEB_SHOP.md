# CR_0 Contract · web_shop

## Non-authoritative

> web_shop exists to test how a process waits: a join that takes the next step only when its
> record stands in the right stage, and a deadline that time starts. It stays small, and each later
> need arrives as its own change request. CR_0 states the requirements of RI-2 instance 6's shop,
> and adds the wallet.
>
> The catalog and the shelf come first, because an order names a unit on the shelf. Recording a
> customer comes next, because the shop takes an order only from a customer it knows. The order's
> stages follow in the order they happen, and viewing a unit comes last.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_shop`. The web_shop domain owner decides every rule here.
2. `purpose.shop` · A small online shop on one machine, made to test how a process waits. The shopkeeper lists items in the catalog and puts units of them on the shelf. A shopper orders one unit and pays for it. The warehouse then picks it, and the shop ships it as soon as it is picked.
3. `purpose.wallet_customers` · Every customer holds a wallet. The shopkeeper records each customer by a wallet address, which web_wallet shows the person, and the shop takes an order only from a customer it has recorded.
4. `purpose.wait_for_payment` · An order waits for its payment. An order left unpaid for `setting.payment_wait` cancels itself, and its unit goes back on the shelf for the next customer.
5. `purpose.one_unit` · Each unit sells once, so a unit's stage is its order's stage. Payment is a pretence: the shop moves no money out of any wallet. It keeps no accounts and no carts, and an order is one unit.
6. `scope.authority` · web_shop claims authority of its own. It takes customers' orders, so its owner, not the platform's domains authority, decides every change to its rules. It reads no other domain.
7. `scope.federation` · No federation may compose web_shop in CR_0. It joins the conformance federation with the change that signs a customer in through web_contacts.
8. `scope.subdomain` · web_shop has one subdomain, `shop`, which keeps the catalog, the shelf and the customers.
9. `scope.later` · This change leaves out real payment, which a later change takes from the customer's wallet once wallets hold money; asking web_wallet or web_contacts whether a wallet address is real, so until the change that links the shop to them the shopkeeper vouches for it; accounts and carts; an order of several units, refunds and returns; picking before payment; and prices that change, and stock counted as a number. Nothing waits on a decision.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.sign_in` | Next | A customer signs in through web_contacts, which vouches for wallet holders alone. The shop then finds the customer itself |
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
| `term.shelf` | The units on shelf, which a shopper may order | Catalog |
| `term.order` | A customer's claim on one unit, from ordering it until it ships or is cancelled. Its stage is the unit's stage | Unit |
| `term.stage` | Where a unit stands: on shelf, ordered, paid, picked or shipped | Status |
| `term.shopkeeper` | The person who lists items and adds units: one who signs in as `shopkeeper` | Customer |
| `term.customer` | A shopper the shopkeeper recorded, who holds a wallet. As an input, their wallet address | Shopper |
| `term.warehouse` | The person who picks and ships: one who signs in as `warehouse` | Shopkeeper |
| `term.activity_trail` | The list of every request, admitted or refused, in order | Debug log |
| `term.debug_log` | The platform's timestamped log of each run's start and end | Activity trail |
| `term.wallet_address` | The address of a wallet, which web_wallet shows the person who holds it | Barcode |
| `term.shopper` | The person who orders, pays and cancels: one who signs in as `shopper`. The shop takes an order only for a customer | Customer |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.shopkeeper` | Signs in as `shopkeeper`, matched exactly | Lists items in the catalog, puts units on the shelf, and records customers | Order, pay or pick |
| `actor.shopper` | Signs in as `shopper`, matched exactly | Orders a unit under their wallet address, pays for it, cancels an unpaid order, and views a unit | Change the catalog, record a customer, or pick |
| `actor.warehouse` | Signs in as `warehouse`, matched exactly | Picks a paid order, and may ship a picked order by hand | Pay for an order |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.add_item` | `shop.add_item` | `actor.shopkeeper` | Lists an item in the catalog |
| `workflow.add_unit` | `shop.add_unit` | `actor.shopkeeper` | Puts one unit of a listed item on the shelf |
| `workflow.record_customer` | `shop.record_customer` | `actor.shopkeeper` | Records a customer by a wallet address |
| `workflow.place_order` | `shop.place_order` | `actor.shopper` | Orders a unit on the shelf for a recorded customer |
| `workflow.pay_order` | `shop.pay_order` | `actor.shopper` | Pays for an ordered unit |
| `workflow.pick_order` | `shop.pick_order` | `actor.warehouse` | Picks a paid unit |
| `workflow.ship_order` | `shop.ship_order` | The shop, when a paid unit stands picked; or `actor.warehouse`, by hand | Ships a picked unit |
| `workflow.cancel_order` | `shop.cancel_order` | `actor.shopper`; or the shop, when an order waits too long | Puts an unpaid order's unit back on the shelf |
| `workflow.view_unit` | `shop.view_unit` | `actor.shopkeeper`, `actor.shopper` or `actor.warehouse` | Shows a unit's barcode and stage |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.item_added` | `workflow.add_item` | Once per successful run | The item, and no name | Nobody |
| `event.unit_added` | `workflow.add_unit` | Once per successful run | The unit, and no name | Nobody |
| `event.customer_recorded` | `workflow.record_customer` | Once per successful run | The customer, and no name | Nobody |
| `event.order_placed` | `workflow.place_order` | Once per successful run | The unit, and no name | Nobody |
| `event.order_paid` | `workflow.pay_order` | Once per successful run | The unit, and no name | `workflow.ship_order`, when the unit stands picked |
| `event.order_picked` | `workflow.pick_order` | Once per successful run | The unit, and no name | `workflow.ship_order`, when the unit stands picked |
| `event.order_shipped` | `workflow.ship_order` | Once per successful run | The unit, and no name | Nobody |
| `event.order_cancelled` | `workflow.cancel_order` | Once per successful run | The unit, and no name | Nobody |
| `event.unit_viewed` | `workflow.view_unit` | Once per successful run | The unit, and no name | Nobody |

1. `policy.order_events` · The events of an order carry its unit, so every event of one order meets the others in the order they happened.
2. `policy.ship_waits_for_pick` · When an order is paid or picked, the shop looks at its unit, and ships it at once when the unit stands picked. A paid unit waits for the warehouse, so the shop takes no step on its payment.
3. `policy.unpaid_waits` · When a unit has stood ordered for `setting.payment_wait`, the shop cancels the order, and the unit goes back on the shelf. An order paid in time never cancels. A customer who orders the unit again starts a new wait.

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.item` | `title` | The item's title | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.item` | `price` | The item's price, in pence | A whole number | Nobody |
| `record.item` | `stage` | Listed | One of the stages | Nobody |
| `record.unit` | `barcode` | The unit's barcode | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.unit` | `item` | The item it is a unit of | The item's id | Nobody |
| `record.unit` | `stage` | On shelf, ordered, paid, picked or shipped | One of the stages | The order workflows |
| `record.unit` | `customer` | The customer who ordered it | A wallet address | `workflow.place_order` sets it; `workflow.cancel_order` erases it |
| `record.customer` | `wallet_address` | The customer's wallet address, and nothing else about the person | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.customer` | `stage` | Recorded | One of the stages | Nobody |

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.payment_wait` | How long an order waits for payment. The business may change it without changing the rules | 1 hour, 3,600 seconds |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.add_item` | `record.item` | Nothing | `workflow.add_item` | listed |
| `transition.add_unit` | `record.unit` | Nothing | `workflow.add_unit` | on shelf |
| `transition.order` | `record.unit` | on shelf | `workflow.place_order` | ordered |
| `transition.pay` | `record.unit` | ordered | `workflow.pay_order` | paid |
| `transition.pick` | `record.unit` | paid | `workflow.pick_order` | picked |
| `transition.ship` | `record.unit` | picked | `workflow.ship_order` | shipped |
| `transition.cancel` | `record.unit` | ordered | `workflow.cancel_order` | on shelf |
| `transition.record_customer` | `record.customer` | Nothing | `workflow.record_customer` | recorded |

1. `policy.unit_stages` · A unit starts on the shelf with no customer, and a shipped unit stays shipped. A cancelled order puts its unit back on the shelf and erases its customer.
2. `privacy.activity_trail` · The shop keeps an activity trail, as every domain does. Each request, admitted or refused, adds one entry: who asked, the operation, its position and time, the request identity, the ids of the records it changed, and the outcome. Support staff review it, and nobody changes or removes an entry.
3. `privacy.debug_log` · The platform keeps a debug log for troubleshooting: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome. It holds no inputs, results or names. Support staff read it and the activity trail, and never change a unit or an order.
4. `privacy.no_names` · The shop keeps no name and no email address. A wallet address names a customer, and only web_wallet can tell whose it is. No event and no result shows one, and viewing a unit never shows who ordered it.

### Rules for every workflow

1. `policy.check_order` · Each person opens the shop's page, signs in by name, chooses an operation, fills its fields and sends it. The shop checks the name first, then the fields, then the records the request names. It shows one status, and the interaction ends.
2. `policy.same_record` · Two items are the same when their titles are the same. Two units are the same when their barcodes are the same, and two customers when their wallet addresses are. Each comparison ignores letter case and the spaces at either end. The names `shopkeeper`, `shopper` and `warehouse` match only exactly.
3. `testing.shop` · The cases start from an empty shop. A Teapot priced 2400 pence is the item, and `T-001` is its first unit. The customer holds the wallet `7be2c41d`, and nobody the shop knows holds `0c93aa5f`.
