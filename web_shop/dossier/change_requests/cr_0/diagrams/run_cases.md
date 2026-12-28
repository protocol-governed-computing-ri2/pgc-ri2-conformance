# Run cases

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| add_item/case.lists, The shopkeeper lists an item | an empty shop | title: Teapot, price: 2400 | item added | The item is listed. | in RI-2 |
| add_item/case.needs_title, An item needs a title | an empty shop | title: , price: 2400 | refused | An item needs a title. | in RI-2 |
| add_item/case.price_in_pence, A price is a whole number of pence | an empty shop | title: Teapot, price: cheap | refused | A price is a whole number of pence, such as 2400. | in RI-2 |
| add_item/case.title_in_use, A title the catalog holds | the Teapot of add_item/case.lists | title: Teapot, price: 3000 | refused, title in use | This item is already in the catalog. | in RI-2 |
| add_unit/case.on_shelf, The shopkeeper puts a unit on the shelf | the Teapot of add_item/case.lists | item: @add_item/case.lists, barcode: T-001 | unit added | The unit is on the shelf. | in RI-2 |
| add_unit/case.item_not_listed, A unit of an item the catalog lacks | an empty shop | item: 99, barcode: T-009 | refused, item not listed | No item of the catalog has this id. | in RI-2 |
| add_unit/case.barcode_in_use, A barcode a unit has | the unit of add_unit/case.on_shelf | item: @add_item/case.lists, barcode: T-001 | refused, barcode in use | A unit already has this barcode. | in RI-2 |
| add_unit/case.needs_barcode, A unit needs a barcode | the Teapot of add_item/case.lists | item: @add_item/case.lists, barcode:  | refused | A unit needs a barcode. | in RI-2 |
| place_order/case.orders, A customer orders a unit | the unit of add_unit/case.on_shelf, and the customer of join_shop/case.joins | unit: @add_unit/case.on_shelf | order placed | The unit is ordered for you. | in RI-2 |
| place_order/case.already_ordered, A unit sells once | the order of place_order/case.orders, and a second customer | unit: @add_unit/case.on_shelf | refused, unit already ordered | This unit is already ordered. | in RI-2 |
| place_order/case.unit_unknown, A unit the shop lacks | the customer of join_shop/case.joins, and no units | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| pay_order/case.pays, A customer pays | the order of place_order/case.orders, ordered | order: @place_order/case.orders | order paid | The order is paid. | in RI-2 |
| pay_order/case.not_awaiting_payment, Nobody pays for an order twice | the order of pay_order/case.pays, paid | order: @place_order/case.orders | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| pick_order/case.picks, The warehouse picks a paid order | the order of pay_order/case.pays, paid | order: @place_order/case.orders | order picked | The order is picked. | in RI-2 |
| pick_order/case.unpaid_not_picked, An unpaid order is not picked | the order of place_order/case.orders, ordered and unpaid | order: @place_order/case.orders | refused, not paid | The order is not paid. | in RI-2 |
| ship_order/case.already_shipped, The shop has already shipped a picked order | the order of pick_order/case.picks, which the shop shipped | order: @place_order/case.orders | refused, not picked | The order is not picked. | in RI-2 |
| cancel_order/case.cancels, A customer cancels an unpaid order | the order of place_order/case.orders, ordered | order: @place_order/case.orders | order cancelled | The order is cancelled. | in RI-2 |
| cancel_order/case.paid_not_cancelled, A paid order does not cancel | the order of pay_order/case.pays, paid | order: @place_order/case.orders | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| view_unit/case.views, Anyone with a name views a unit | the unit of add_unit/case.on_shelf | unit: @add_unit/case.on_shelf | unit viewed | — | in RI-2 |
| view_unit/case.unit_unknown, A unit the shop lacks is not shown | an empty shop | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| add_item/case.shopper_may_not, A shopper does not change the catalog | an empty shop | title: Teapot, price: 2400 | refused | Not authorized. | in RI-2 |
| pick_order/case.shopper_may_not, A customer does not pick | the order of pay_order/case.pays, paid | order: @place_order/case.orders | refused | Not authorized. | in RI-2 |
| add_unit/case.shopper_may_not, A shopper does not stock the shelf | the Teapot of add_item/case.lists | item: @add_item/case.lists, barcode: T-002 | refused | Not authorized. | in RI-2 |
| place_order/case.warehouse_may_not, The warehouse does not order | the unit of add_unit/case.on_shelf | unit: @add_unit/case.on_shelf | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| ship_order/case.shopper_may_not, A customer does not ship | the order of pick_order/case.picks, which the shop shipped | order: @place_order/case.orders | refused | Not authorized. | in RI-2 |
| view_unit/case.no_name, A person web_contacts does not vouch for sees nothing | the unit of add_unit/case.on_shelf | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| place_order/case.sells_again, A cancelled unit sells again | the unit of cancel_order/case.cancels, whose order was cancelled | unit: @add_unit/case.on_shelf | order placed | The unit is ordered for you. | in RI-2 |
| join_shop/case.joins, A wallet holder joins the shop | an empty shop |  | shop joined | Welcome to the shop. You may now order. | in RI-2 |
| join_shop/case.joins_once, A person joins once | the customer of join_shop/case.joins |  | refused, already joined | You have already joined the shop. | in RI-2 |
| join_shop/case.no_wallet, A person nobody vouches for does not join | an empty shop |  | refused | Only a person who holds a wallet may join. | in RI-2 |
| join_shop/case.shopkeeper_may_not, The shopkeeper does not join as a customer | an empty shop |  | refused | Only a person who holds a wallet may join. | in RI-2 |
| place_order/case.not_joined, No order before joining | the unit of add_unit/case.on_shelf, and no customers | unit: @add_unit/case.on_shelf | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| join_shop/case.second_person, A second person joins | an empty shop |  | shop joined | Welcome to the shop. You may now order. | in RI-2 |
| pay_order/case.another_customer, A person does not pay for another's order | the order of place_order/case.orders, and a second customer | order: @place_order/case.orders | refused, order unknown | You have no such order. | in RI-2 |
| cancel_order/case.another_customer, A person does not cancel another's order | the order of place_order/case.orders, and a second customer | order: @place_order/case.orders | refused, order unknown | You have no such order. | in RI-2 |
| cancel_order/case.not_joined, A person who never joined has no order to cancel | the order of place_order/case.orders | order: @place_order/case.orders | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| pay_order/case.not_joined, A person who never joined does not pay | the order of place_order/case.orders | order: @place_order/case.orders | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| expire_order/case.shopkeeper_expires, The shopkeeper frees a unit by hand | the order of place_order/case.orders, ordered | order: @place_order/case.orders | order expired | The order is expired. | in RI-2 |
| expire_order/case.customer_may_not, A customer does not expire an order | the order of place_order/case.orders, ordered | order: @place_order/case.orders | refused | Not authorized. | in RI-2 |
| list_orders/case.warehouse_lists, The warehouse lists the orders | the order of pay_order/case.pays, paid | stage: paid | orders listed | — | in RI-2 |
| list_orders/case.customer_may_not, A customer does not list every order | the order of place_order/case.orders | stage:  | refused | Not authorized. | in RI-2 |
| list_my_orders/case.lists, A customer lists their own orders | the order of place_order/case.orders | stage:  | my orders listed | — | in RI-2 |
| list_my_orders/case.not_joined, A person who never joined has no orders | the order of place_order/case.orders | stage:  | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| forget_customer/case.forgets, web_contacts forgets a customer | the customer of join_shop/case.joins | customer: d4b81f37 | settled | The shop holds nothing that names this person. | in RI-2 |
| forget_customer/case.never_joined, A person who never joined is settled too | an empty shop | customer: 7a90c2ee | settled | The shop holds nothing that names this person. | in RI-2 |
| forget_customer/case.shopkeeper_may_not, The shopkeeper does not forget a customer | the customer of join_shop/case.joins | customer: d4b81f37 | refused | Not authorized. | in RI-2 |
| forget_customer/case.forgotten_may_not_order, A forgotten customer orders nothing | a unit on the shelf, and the customer of join_shop/case.joins forgotten | unit: @add_unit/case.on_shelf | refused | Only a customer may do this. Join the shop first. | in RI-2 |
