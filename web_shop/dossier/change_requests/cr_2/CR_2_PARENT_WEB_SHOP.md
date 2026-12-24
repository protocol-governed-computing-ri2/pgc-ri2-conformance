# CR_2 Contract · web_shop

## Non-authoritative

> CR_2 makes the shopkeeper and the warehouse roles that people hold, and keeps them apart: nobody both prices the stock and ships it. The domain owner assigns each role, and a person who holds it acts in it under their own name, so every run names who acted. A shopper stays a person. This change holds only what it changes: the tools compose it with
> the earlier CRs into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The shopkeeper and the warehouse become roles. A person acts in one only while they hold it, and the domain owner assigns it and revokes it. Each workflow admits its caller by the kind of actor they act as: the shopkeeper and the warehouse by role, and a shopper as a person.
2. `scope.owner_principal` · Bhash Ganti, `bachipeachy@gmail.com`, owns web_shop. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.shopkeeper` | A person of the staff, by their sign-in name, who acts as `shopkeeper` while they hold the role. The cases use Isha Adams, `isha.adams@omnibachi.org`, from the cast | Lists items in the catalog, puts units on the shelf, and records customers | Order, pay or pick |
| `actor.shopper` | A person. By web_contacts' reference for them, which the platform gives in place of their sign-in name when web_contacts vouches for them. A person with no wallet gets no reference, and web_shop sees them under no name | Joins the shop, orders a unit, pays for and cancels their own orders, lists their own orders, and views a unit | Learn another person's orders; change the catalog; pick or ship |
| `actor.warehouse` | A person of the staff, by their sign-in name, who acts as `warehouse` while they hold the role. The cases use Liam Adams, `liam.adams@omnibachi.org`, from the cast. Nobody holds the warehouse role and the shopkeeper role together | Picks a paid order, and may ship a picked order by hand | Pay for an order |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.add_item` | `shop.add_item` | `actor.shopkeeper` | Lists an item in the catalog |
| `workflow.add_unit` | `shop.add_unit` | `actor.shopkeeper` | Puts one unit of a listed item on the shelf |
| `workflow.place_order` | `shop.place_order` | `actor.shopper`, once they joined | Orders a unit nobody has ordered, for the customer |
| `workflow.pay_order` | `shop.pay_order` | `actor.shopper`, for their own order | Pays for an ordered order |
| `workflow.pick_order` | `shop.pick_order` | `actor.warehouse` | Picks a paid order |
| `workflow.ship_order` | `shop.ship_order` | The shop, when a paid order stands picked; or `actor.warehouse`, by hand | Ships a picked order |
| `workflow.cancel_order` | `shop.cancel_order` | `actor.shopper`, for their own order | Deletes an unpaid order, so the unit may be ordered again |
| `workflow.view_unit` | `shop.view_unit` | `actor.shopkeeper`, `actor.shopper` or `actor.warehouse` | Shows a unit's item and barcode |
| `workflow.join_shop` | `shop.join_shop` | `actor.shopper` | Makes a wallet holder a customer, once |
| `workflow.expire_order` | `shop.expire_order` | The shop, when an order waits too long; or `actor.shopkeeper`, by hand | Deletes an unpaid order |
| `workflow.list_orders` | `shop.list_orders` | `actor.shopkeeper` or `actor.warehouse` | Lists the orders, never a customer |
| `workflow.list_my_orders` | `shop.my_orders` | `actor.shopper`, once they joined | Lists the customer's own orders |
