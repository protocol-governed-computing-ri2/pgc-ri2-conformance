# Workflow map

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    workflow_add_item["add item"]
    actor_shopkeeper(["shopkeeper"]) -->|"add item"| workflow_add_item
    workflow_add_item --> event_item_added>"item added"]
    event_item_added -.-> event_item_added_none["no listener yet"]
    workflow_add_unit["add unit"]
    actor_shopkeeper(["shopkeeper"]) -->|"add unit"| workflow_add_unit
    workflow_add_unit --> event_unit_added>"unit added"]
    event_unit_added -.-> event_unit_added_none["no listener yet"]
    workflow_place_order["place order"]
    actor_shopper(["shopper"]) -->|"place order"| workflow_place_order
    workflow_place_order --> event_order_placed>"order placed"]
    event_order_placed -.-> event_order_placed_none["no listener yet"]
    workflow_pay_order["pay order"]
    actor_shopper(["shopper"]) -->|"pay order"| workflow_pay_order
    workflow_pay_order --> event_order_paid>"order paid"]
    event_order_paid -.-> workflow_ship_order["workflow.ship_order"]
    workflow_pick_order["pick order"]
    actor_warehouse(["warehouse"]) -->|"pick order"| workflow_pick_order
    workflow_pick_order --> event_order_picked>"order picked"]
    event_order_picked -.-> workflow_ship_order["workflow.ship_order"]
    workflow_ship_order["ship order"]
    actor_warehouse(["warehouse"]) -->|"ship order"| workflow_ship_order
    workflow_ship_order --> event_order_shipped>"order shipped"]
    event_order_shipped -.-> event_order_shipped_none["no listener yet"]
    workflow_cancel_order["cancel order"]
    actor_shopper(["shopper"]) -->|"cancel order"| workflow_cancel_order
    workflow_cancel_order --> event_order_cancelled>"order cancelled"]
    event_order_cancelled -.-> event_order_cancelled_none["no listener yet"]
    workflow_view_unit["view unit"]
    actor_shopkeeper(["shopkeeper"]) -->|"view unit"| workflow_view_unit
    actor_shopper(["shopper"]) -->|"view unit"| workflow_view_unit
    actor_warehouse(["warehouse"]) -->|"view unit"| workflow_view_unit
    workflow_view_unit --> event_unit_viewed>"unit viewed"]
    event_unit_viewed -.-> event_unit_viewed_none["no listener yet"]
    workflow_join_shop["join shop"]
    actor_shopper(["shopper"]) -->|"join shop"| workflow_join_shop
    workflow_join_shop --> event_shop_joined>"shop joined"]
    event_shop_joined -.-> event_shop_joined_none["no listener yet"]
    workflow_expire_order["expire order"]
    actor_shopkeeper(["shopkeeper"]) -->|"expire order"| workflow_expire_order
    workflow_expire_order --> event_order_expired>"order expired"]
    event_order_expired -.-> event_order_expired_none["no listener yet"]
    workflow_list_orders["list orders"]
    actor_shopkeeper(["shopkeeper"]) -->|"list orders"| workflow_list_orders
    actor_warehouse(["warehouse"]) -->|"list orders"| workflow_list_orders
    workflow_list_orders --> event_orders_listed>"orders listed"]
    event_orders_listed -.-> event_orders_listed_none["no listener yet"]
    workflow_list_my_orders["list my orders"]
    actor_shopper(["shopper"]) -->|"list my orders"| workflow_list_my_orders
    workflow_list_my_orders --> event_my_orders_listed>"my orders listed"]
    event_my_orders_listed -.-> event_my_orders_listed_none["no listener yet"]
    workflow_forget_customer["forget customer"]
    actor_web_contacts(["web_contacts"]) -->|"forget customer"| workflow_forget_customer
    workflow_forget_customer --> event_settled>"settled"]
    event_settled -.-> event_settled_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| add item (workflow.add_item) | intent: add item | item added (event.item_added) | nobody yet |
| add unit (workflow.add_unit) | intent: add unit | unit added (event.unit_added) | nobody yet |
| place order (workflow.place_order) | intent: place order | order placed (event.order_placed) | nobody yet |
| pay order (workflow.pay_order) | intent: pay order | order paid (event.order_paid) | workflow.ship_order |
| pick order (workflow.pick_order) | intent: pick order | order picked (event.order_picked) | workflow.ship_order |
| ship order (workflow.ship_order) | intent: ship order | order shipped (event.order_shipped) | nobody yet |
| cancel order (workflow.cancel_order) | intent: cancel order | order cancelled (event.order_cancelled) | nobody yet |
| view unit (workflow.view_unit) | intent: view unit | unit viewed (event.unit_viewed) | nobody yet |
| join shop (workflow.join_shop) | intent: join shop | shop joined (event.shop_joined) | nobody yet |
| expire order (workflow.expire_order) | intent: expire order | order expired (event.order_expired) | nobody yet |
| list orders (workflow.list_orders) | intent: list orders | orders listed (event.orders_listed) | nobody yet |
| list my orders (workflow.list_my_orders) | intent: list my orders | my orders listed (event.my_orders_listed) | nobody yet |
| forget customer (workflow.forget_customer) | intent: forget customer | settled (event.settled) | nobody yet |
