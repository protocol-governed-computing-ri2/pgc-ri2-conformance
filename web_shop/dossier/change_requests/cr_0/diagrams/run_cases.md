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
| place_order/case.orders, A shopper orders a unit | the unit of add_unit/case.on_shelf, on the shelf, and the customer of record_customer/case.records | unit: @add_unit/case.on_shelf, customer: 7be2c41d | order placed | The unit is ordered for you. | in RI-2 |
| place_order/case.already_ordered, A unit already ordered | the unit of place_order/case.orders, ordered | unit: @add_unit/case.on_shelf, customer: 7be2c41d | refused, unit not on the shelf | The unit is not on the shelf. | in RI-2 |
| place_order/case.unit_unknown, A unit the shop lacks | the customer of record_customer/case.records, and no units | unit: 99, customer: 7be2c41d | refused, unit not stocked | No unit has this id. | in RI-2 |
| pay_order/case.pays, A shopper pays | the unit of place_order/case.orders, ordered | unit: @add_unit/case.on_shelf | order paid | The order is paid. | in RI-2 |
| pay_order/case.not_awaiting_payment, A payment for a unit on the shelf | the unit of add_unit/case.on_shelf, on the shelf | unit: @add_unit/case.on_shelf | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| pick_order/case.picks, The warehouse picks a paid order | the unit of pay_order/case.pays, paid | unit: @add_unit/case.on_shelf | order picked | The unit is picked. | in RI-2 |
| pick_order/case.unpaid_not_picked, An unpaid order is not picked | the unit of place_order/case.orders, ordered and unpaid | unit: @add_unit/case.on_shelf | refused, not paid | The order is not paid. | in RI-2 |
| ship_order/case.already_shipped, The shop has already shipped a picked unit | the unit of pick_order/case.picks, which the shop shipped when it was picked | unit: @add_unit/case.on_shelf | refused, not picked | The order is not picked. | in RI-2 |
| cancel_order/case.cancels, A shopper cancels an unpaid order | the unit of place_order/case.orders, ordered | unit: @add_unit/case.on_shelf | order cancelled | The order is cancelled. | in RI-2 |
| cancel_order/case.paid_not_cancelled, A paid order does not cancel | the unit of pay_order/case.pays, paid | unit: @add_unit/case.on_shelf | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| view_unit/case.views, A shopper views a unit | the unit of add_unit/case.on_shelf, on the shelf | unit: @add_unit/case.on_shelf | unit viewed | — | in RI-2 |
| view_unit/case.unit_unknown, A unit the shop lacks is not shown | an empty shop | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| add_item/case.shopper_may_not, A shopper does not change the catalog | an empty shop | title: Teapot, price: 2400 | refused | Not authorized. | in RI-2 |
| pick_order/case.shopper_may_not, A shopper does not pick | the unit of pay_order/case.pays, paid | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| add_unit/case.shopper_may_not, A shopper does not stock the shelf | the Teapot of add_item/case.lists | item: @add_item/case.lists, barcode: T-002 | refused | Not authorized. | in RI-2 |
| place_order/case.warehouse_may_not, The warehouse does not order | the unit of add_unit/case.on_shelf, on the shelf | unit: @add_unit/case.on_shelf, customer: 7be2c41d | refused | Not authorized. | in RI-2 |
| pay_order/case.shopkeeper_may_not, The shopkeeper does not pay | the unit of place_order/case.orders, ordered | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| ship_order/case.shopper_may_not, A shopper does not ship | the unit of pick_order/case.picks, which the shop shipped | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| cancel_order/case.warehouse_may_not, The warehouse does not cancel | the unit of place_order/case.orders, ordered | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| view_unit/case.no_name, A person with no name sees nothing | the unit of add_unit/case.on_shelf | unit: @add_unit/case.on_shelf | refused | Not authorized. | in RI-2 |
| record_customer/case.records, The shopkeeper records a customer | an empty shop | wallet address: 7be2c41d | customer recorded | The customer is recorded. | in RI-2 |
| record_customer/case.already_recorded, A customer the shop knows | the customer of record_customer/case.records | wallet address: 7be2c41d | refused, customer known | This customer is already recorded. | in RI-2 |
| record_customer/case.needs_wallet_address, A customer needs a wallet address | an empty shop | wallet address:  | refused | A customer needs a wallet address. | in RI-2 |
| record_customer/case.shopper_may_not, A shopper does not record themselves | an empty shop | wallet address: 7be2c41d | refused | Not authorized. | in RI-2 |
| place_order/case.no_wallet, No order without a wallet | the unit of add_unit/case.on_shelf, on the shelf, and no customers | unit: @add_unit/case.on_shelf, customer: 0c93aa5f | refused, no wallet | An order needs a recorded customer, who holds a wallet. | in RI-2 |
| place_order/case.sells_again, A cancelled unit sells again | the unit of cancel_order/case.cancels, back on the shelf | unit: @add_unit/case.on_shelf, customer: 7be2c41d | order placed | The unit is ordered for you. | in RI-2 |
