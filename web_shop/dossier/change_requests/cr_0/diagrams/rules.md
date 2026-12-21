# Rules

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| RU-1, An item has a title | transition | add item | title.matches('[^ ]') | An item needs a title. | — |
| RU-2, A price is a whole number of pence | transition | add item | price.matches('^[1-9][0-9]*$') | A price is a whole number of pence, such as 2400. | — |
| RU-3, A unit has a barcode | transition | add unit | barcode.matches('[^ ]') | A unit needs a barcode. | — |
| RU-4, A customer has a wallet address | transition | record customer | wallet_address.matches('[^ ]') | A customer needs a wallet address. | — |
