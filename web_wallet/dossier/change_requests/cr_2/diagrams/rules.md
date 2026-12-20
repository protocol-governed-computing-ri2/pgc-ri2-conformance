# Rules

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| RU-1, One user for each reference | record | — | a new user's contact reference matches no user's contact reference, exactly | This person is already enrolled. | the user's contact reference is unique within the service (RC-1); the create step refuses a second user with it |
| RU-2, A wallet's kind is ETH, BTC or USD | transition | open wallet | kind == 'ETH' \|\| kind == 'BTC' \|\| kind == 'USD' | The kind is ETH, BTC or USD. | — |
| RU-3, Open ETH wallet opens only ETH wallets | transition | open eth wallet | kind == 'ETH' | This operation opens only ETH wallets. | — |
| RU-4, Open BTC wallet opens only BTC wallets | transition | open btc wallet | kind == 'BTC' | This operation opens only BTC wallets. | — |
| RU-5, Open USD wallet opens only USD wallets | transition | open usd wallet | kind == 'USD' | This operation opens only USD wallets. | — |
