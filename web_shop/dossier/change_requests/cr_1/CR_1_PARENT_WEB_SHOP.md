# CR_1 Contract · web_shop

## Non-authoritative

> CR_1 links the shop to the `web` federation. A person who holds a wallet signs in through
> web_contacts, joins the shop with one click, and owns their orders. An order becomes its own
> record, so a shipped order stays on record and a cancelled one is deleted. This change holds only
> what it changes: the tools compose it with CR_0 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_1 signs a shopper in through web_contacts, which vouches for wallet holders alone. A wallet holder joins the shop, and owns each order they place. An order is its own record.
2. `scope.federation` · This amends CR_0's `scope.federation`: the `web` federation may compose web_shop. Its manifest lets web_shop ask web_contacts to vouch for a signed-in person. No other federation may compose web_shop.
3. `scope.join_replaces_record` · Join the shop replaces CR_0's record a customer. The shopkeeper no longer records customers, and a wallet address no longer reaches the shop, so the rule that a customer has a wallet address and the term wallet address go too.
4. `scope.empty_store` · A customer recorded by wallet address in CR_0 matches no reference. CR_0's shop only ever held test data, so this change starts on an empty store.
5. `scope.later` · This change leaves out deleting the customer of a person web_contacts forgets: nobody can work out the reference again, so the customer and their orders are tied to nobody. It leaves out a list of the units for sale, so a shopper still orders by the unit's id. Nothing waits on a decision.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.contact_reference` | web_contacts' own reference for a person, which it gives web_shop alone | The reference web_wallet gets for the same person |
| `term.customer` | A shopper who joined the shop | Shopper |
| `term.shopper` | A person who signed in, and for whom web_contacts vouches because they hold a wallet | Customer |
| `term.order` | A customer's claim on one unit. As an input, its id | Unit |
| `term.stage` | Where an order stands: ordered, paid, picked or shipped | Status |
| `term.shelf` | The units the shop holds | Catalog |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.shopper` | By web_contacts' reference for them, which the platform gives in place of their sign-in name when web_contacts vouches for them. A person with no wallet gets no reference, and web_shop sees them under no name | Joins the shop, orders a unit, pays for and cancels their own orders, lists their own orders, and views a unit | Learn another person's orders; change the catalog; pick or ship |

1. `policy.roles` · This amends CR_0's actors: the shopkeeper and the warehouse still sign in by role, and the shopkeeper no longer records customers. web_shop never learns a shopper's name, email address or wallet address.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.join_shop` | `shop.join_shop` | `actor.shopper` | Makes a wallet holder a customer, once |
| `workflow.place_order` | `shop.place_order` | `actor.shopper`, once they joined | Orders a unit nobody has ordered, for the customer |
| `workflow.pay_order` | `shop.pay_order` | `actor.shopper`, for their own order | Pays for an ordered order |
| `workflow.pick_order` | `shop.pick_order` | `actor.warehouse` | Picks a paid order |
| `workflow.ship_order` | `shop.ship_order` | The shop, when a paid order stands picked; or `actor.warehouse`, by hand | Ships a picked order |
| `workflow.cancel_order` | `shop.cancel_order` | `actor.shopper`, for their own order | Deletes an unpaid order, so the unit may be ordered again |
| `workflow.expire_order` | `shop.expire_order` | The shop, when an order waits too long; or `actor.shopkeeper`, by hand | Deletes an unpaid order |
| `workflow.view_unit` | `shop.view_unit` | `actor.shopkeeper`, `actor.shopper` or `actor.warehouse` | Shows a unit's item and barcode |
| `workflow.list_orders` | `shop.list_orders` | `actor.shopkeeper` or `actor.warehouse` | Lists the orders, never a customer |
| `workflow.list_my_orders` | `shop.my_orders` | `actor.shopper`, once they joined | Lists the customer's own orders |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.shop_joined` | `workflow.join_shop` | Once per successful run | The customer, and no name | Nobody |
| `event.order_placed` | `workflow.place_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_paid` | `workflow.pay_order` | Once per successful run | The order, and no customer | `workflow.ship_order`, when the order stands picked |
| `event.order_picked` | `workflow.pick_order` | Once per successful run | The order, and no customer | `workflow.ship_order`, when the order stands picked |
| `event.order_shipped` | `workflow.ship_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_cancelled` | `workflow.cancel_order` | Once per successful run | The order, and no customer | Nobody |
| `event.order_expired` | `workflow.expire_order` | Once per successful run | The order, and no customer | Nobody |
| `event.orders_listed` | `workflow.list_orders` | Once per successful run | Nothing | Nobody |
| `event.my_orders_listed` | `workflow.list_my_orders` | Once per successful run | Nothing | Nobody |

1. `policy.ship_waits_for_pick` · This amends CR_0's rule: when an order is paid or picked, the shop looks at the order's stage, and ships it at once when it stands picked.
2. `policy.unpaid_waits` · This amends CR_0's rule: when an order has stood ordered for `setting.payment_wait`, the shop expires it, and the order is deleted. The shopkeeper may also expire an unpaid order by hand.
3. `policy.own_orders` · The platform finds the customer by the reference the person signed in under, and makes them the owner of each order they place. They pay for, cancel and list only their own orders. For another person's order they hear “You have no such order.” A person who has not joined hears “Only a customer may do this. Join the shop first.”

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.unit` | `barcode` | The unit's barcode | Unique, ignoring letter case and the spaces at either end | Nobody |
| `record.unit` | `item` | The item it is a unit of | The item's id | Nobody |
| `record.unit` | `stage` | On shelf, for good | One of the stages | Nobody |
| `record.customer` | `contact_reference` | web_contacts' reference for the person, and nothing else about them | Unique within the service, exactly as given | Nobody |
| `record.customer` | `stage` | Joined | One of the stages | Nobody |
| `record.order` | `customer` | The customer who placed it, who owns it | The customer's id | Nobody |
| `record.order` | `unit` | The unit it claims | The unit's id, unique within the service | Nobody |
| `record.order` | `stage` | Ordered, paid, picked or shipped | One of the stages | The order workflows |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.add_unit` | `record.unit` | Nothing | `workflow.add_unit` | on shelf |
| `transition.join` | `record.customer` | Nothing | `workflow.join_shop` | joined |
| `transition.order` | `record.order` | Nothing | `workflow.place_order` | ordered |
| `transition.pay` | `record.order` | ordered | `workflow.pay_order` | paid |
| `transition.pick` | `record.order` | paid | `workflow.pick_order` | picked |
| `transition.ship` | `record.order` | picked | `workflow.ship_order` | shipped |
| `transition.cancel` | `record.order` | ordered | `workflow.cancel_order` | cancelled, and deleted |
| `transition.expire` | `record.order` | ordered | `workflow.expire_order` | cancelled, and deleted |

1. `policy.unit_stages` · This amends CR_0's rule: a unit stays on the shelf's list for good, and carries no order stage. A shipped order stays on record, so its unit never sells again. A cancelled or expired order is deleted, and the unit may be ordered again.
2. `privacy.no_reference_out` · The activity trail keeps no contact reference. No event and no list shows one. The list of orders never shows a customer.

### Rules for every workflow

1. `testing.references` · The cases start from an empty shop. They use two references: the shopper's, `d4b81f37`, and a second wallet holder's, `7a90c2ee`.
2. `testing.replaced` · The cases of record a customer go with it. Three cases of CR_0 take new names, because their meaning changed: `place_order/case.no_wallet` becomes `place_order/case.not_joined`, `pay_order/case.shopkeeper_may_not` becomes `pay_order/case.another_customer`, and `cancel_order/case.warehouse_may_not` becomes `cancel_order/case.another_customer`.
