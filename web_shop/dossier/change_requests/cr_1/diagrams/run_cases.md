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
| RN-9, A customer orders a unit | the unit of RN-5, and the customer of RN-29 | unit: @RN-5 | order placed | The unit is ordered for you. | in RI-2 |
| RN-10, A unit sells once | the order of RN-9, and a second customer | unit: @RN-5 | refused, unit already ordered | This unit is already ordered. | in RI-2 |
| RN-11, A unit the shop lacks | the customer of RN-29, and no units | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| RN-12, A customer pays | the order of RN-9, ordered | order: @RN-9 | order paid | The order is paid. | in RI-2 |
| RN-13, Nobody pays for an order twice | the order of RN-12, paid | order: @RN-9 | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| RN-14, The warehouse picks a paid order | the order of RN-12, paid | order: @RN-9 | order picked | The order is picked. | in RI-2 |
| RN-15, An unpaid order is not picked | the order of RN-9, ordered and unpaid | order: @RN-9 | refused, not paid | The order is not paid. | in RI-2 |
| RN-16, The shop has already shipped a picked order | the order of RN-14, which the shop shipped | order: @RN-9 | refused, not picked | The order is not picked. | in RI-2 |
| RN-17, A customer cancels an unpaid order | the order of RN-9, ordered | order: @RN-9 | order cancelled | The order is cancelled. | in RI-2 |
| RN-18, A paid order does not cancel | the order of RN-12, paid | order: @RN-9 | refused, not awaiting payment | The order is not awaiting payment. | in RI-2 |
| RN-19, Anyone with a name views a unit | the unit of RN-5 | unit: @RN-5 | unit viewed | — | in RI-2 |
| RN-20, A unit the shop lacks is not shown | an empty shop | unit: 99 | refused, unit not stocked | No unit has this id. | in RI-2 |
| RN-21, A shopper does not change the catalog | an empty shop | title: Teapot, price: 2400 | refused | Not authorized. | in RI-2 |
| RN-22, A customer does not pick | the order of RN-12, paid | order: @RN-9 | refused | Not authorized. | in RI-2 |
| RN-23, A shopper does not stock the shelf | the Teapot of RN-1 | item: @RN-1, barcode: T-002 | refused | Not authorized. | in RI-2 |
| RN-24, The warehouse does not order | the unit of RN-5 | unit: @RN-5 | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| RN-25, A person does not pay for another's order | the order of RN-9, and a second customer | order: @RN-9 | refused, order unknown | You have no such order. | in RI-2 |
| RN-26, A customer does not ship | the order of RN-14, which the shop shipped | order: @RN-9 | refused | Not authorized. | in RI-2 |
| RN-27, A person does not cancel another's order | the order of RN-9, and a second customer | order: @RN-9 | refused, order unknown | You have no such order. | in RI-2 |
| RN-28, A person with no name sees nothing | the unit of RN-5 | unit: @RN-5 | refused | Not authorized. | in RI-2 |
| RN-29, A wallet holder joins the shop | an empty shop |  | shop joined | Welcome to the shop. You may now order. | in RI-2 |
| RN-30, A person joins once | the customer of RN-29 |  | refused, already joined | You have already joined the shop. | in RI-2 |
| RN-31, A person nobody vouches for does not join | an empty shop |  | refused | Only a person who holds a wallet may join. | in RI-2 |
| RN-32, The shopkeeper does not join as a customer | an empty shop |  | refused | Only a person who holds a wallet may join. | in RI-2 |
| RN-33, No order before joining | the unit of RN-5, and no customers | unit: @RN-5 | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| RN-34, A cancelled unit sells again | the unit of RN-17, whose order was cancelled | unit: @RN-5 | order placed | The unit is ordered for you. | in RI-2 |
| RN-35, A second person joins | an empty shop |  | shop joined | Welcome to the shop. You may now order. | in RI-2 |
| RN-36, A person who never joined has no order to cancel | the order of RN-9 | order: @RN-9 | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| RN-37, A person who never joined does not pay | the order of RN-9 | order: @RN-9 | refused | Only a customer may do this. Join the shop first. | in RI-2 |
| RN-38, The shopkeeper frees a unit by hand | the order of RN-9, ordered | order: @RN-9 | order expired | The order is expired. | in RI-2 |
| RN-39, A customer does not expire an order | the order of RN-9, ordered | order: @RN-9 | refused | Not authorized. | in RI-2 |
| RN-40, The warehouse lists the orders | the order of RN-12, paid | stage: paid | orders listed | — | in RI-2 |
| RN-41, A customer does not list every order | the order of RN-9 | stage:  | refused | Not authorized. | in RI-2 |
| RN-42, A customer lists their own orders | the order of RN-9 | stage:  | my orders listed | — | in RI-2 |
| RN-43, A person who never joined has no orders | the order of RN-9 | stage:  | refused | Only a customer may do this. Join the shop first. | in RI-2 |
