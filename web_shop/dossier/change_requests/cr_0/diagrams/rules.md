# Rules

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| add_item/rule.has_title, An item has a title | transition | add item | title.matches('[^ ]') | An item needs a title. | — |
| add_item/rule.price_in_pence, A price is a whole number of pence | transition | add item | price.matches('^[1-9][0-9]*$') | A price is a whole number of pence, such as 2400. | — |
| add_unit/rule.has_barcode, A unit has a barcode | transition | add unit | barcode.matches('[^ ]') | A unit needs a barcode. | — |
| record_customer/rule.has_wallet_address, A customer has a wallet address | transition | record customer | wallet_address.matches('[^ ]') | A customer needs a wallet address. | — |
