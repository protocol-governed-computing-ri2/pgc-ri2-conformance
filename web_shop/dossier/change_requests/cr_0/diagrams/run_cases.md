# Run cases

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| RN-1, The shopkeeper lists an item | an empty shop | title: Teapot, price: 2400 | item added | The item is listed. | in RI-2 |
| RN-2, An item needs a title | an empty shop | title: , price: 2400 | refused | An item needs a title. | in RI-2 |
| RN-3, A price is a whole number of pence | an empty shop | title: Teapot, price: cheap | refused | A price is a whole number of pence, such as 2400. | in RI-2 |
| RN-4, A title the catalog holds | the Teapot of RN-1 | title: Teapot, price: 3000 | refused, title in use | This item is already in the catalog. | in RI-2 |
| RN-5, The shopkeeper puts a unit on the shelf | the Teapot of RN-1 | item: @RN-1, barcode: T-001 | unit added | The unit is on the shelf. | in RI-2 |
| RN-6, A unit of an item the catalog lacks | an empty shop | item: 99, barcode: T-009 | refused, item not listed | No item of the catalog has this id. | in RI-2 |
| RN-7, A barcode a unit has | the unit of RN-5 | item: @RN-1, barcode: T-001 | refused, barcode in use | A unit already has this barcode. | in RI-2 |
| RN-8, A unit needs a barcode | the Teapot of RN-1 | item: @RN-1, barcode:  | refused | A unit needs a barcode. | in RI-2 |
| RN-9, A shopper orders a unit | the unit of RN-5, on the shelf, and the customer of RN-29 | unit: @RN-5, customer: 7be2c41d | order placed | The unit is ordered for you. | in RI-2 |
| RN-10, A unit already ordered | the unit of RN-9, ordered | unit: @RN-5, customer: 7be2c41d | refused, unit not on the shelf | The unit is not on the shelf. | in RI-2 |
| RN-11, A unit the shop lacks | the customer of RN-29, and no units | unit: 99, customer: 7be2c41d | refused, unit not stocked | No unit has this id. | in RI-2 |
| RN-12, A shopper pays | the unit of RN-9, ordered | unit: @RN-5 | order paid | The order is paid. | in RI-2 |
| RN-13, A payment for a unit on the shelf | the unit of RN-5, on the shelf | unit: @RN-5 | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| RN-14, The warehouse picks a paid order | the unit of RN-12, paid | unit: @RN-5 | order picked | The unit is picked. | in RI-2 |
| RN-15, An unpaid order is not picked | the unit of RN-9, ordered and unpaid | unit: @RN-5 | refused, not paid | The order is not paid. | in RI-2 |
| RN-16, The shop has already shipped a picked unit | the unit of RN-14, which the shop shipped when it was picked | unit: @RN-5 | refused, not picked | The order is not picked. | in RI-2 |
| RN-17, A shopper cancels an unpaid order | the unit of RN-9, ordered | unit: @RN-5 | order cancelled | The order is cancelled. | in RI-2 |
| RN-18, A paid order does not cancel | the unit of RN-12, paid | unit: @RN-5 | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| RN-19, A shopper views a unit | the unit of RN-5, on the shelf | unit: @RN-5 | unit viewed | — | in RI-2 |
| RN-20, A unit the shop lacks is not shown | an empty shop | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| RN-21, A shopper does not change the catalog | an empty shop | title: Teapot, price: 2400 | refused | Not authorized. | in RI-2 |
| RN-22, A shopper does not pick | the unit of RN-12, paid | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-23, A shopper does not stock the shelf | the Teapot of RN-1 | item: @RN-1, barcode: T-002 | refused | Not authorized. | in RI-2 |
| RN-24, The warehouse does not order | the unit of RN-5, on the shelf | unit: @RN-5, customer: 7be2c41d | refused | Not authorized. | in RI-2 |
| RN-25, The shopkeeper does not pay | the unit of RN-9, ordered | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-26, A shopper does not ship | the unit of RN-14, which the shop shipped | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-27, The warehouse does not cancel | the unit of RN-9, ordered | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-28, A person with no name sees nothing | the unit of RN-5 | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-29, The shopkeeper records a customer | an empty shop | wallet address: 7be2c41d | customer recorded | The customer is recorded. | in RI-2 |
| RN-30, A customer the shop knows | the customer of RN-29 | wallet address: 7be2c41d | refused, customer known | This customer is already recorded. | in RI-2 |
| RN-31, A customer needs a wallet address | an empty shop | wallet address:  | refused | A customer needs a wallet address. | in RI-2 |
| RN-32, A shopper does not record themselves | an empty shop | wallet address: 7be2c41d | refused | Not authorized. | in RI-2 |
| RN-33, No order without a wallet | the unit of RN-5, on the shelf, and no customers | unit: @RN-5, customer: 0c93aa5f | refused, no wallet | An order needs a recorded customer, who holds a wallet. | in RI-2 |
| RN-34, A cancelled unit sells again | the unit of RN-17, back on the shelf | unit: @RN-5, customer: 7be2c41d | order placed | The unit is ordered for you. | in RI-2 |
