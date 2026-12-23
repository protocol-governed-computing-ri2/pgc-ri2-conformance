# Rules

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| rule.one_user_per_reference, One user for each reference | record | — | a new user's contact reference matches no user's contact reference, exactly | This person is already enrolled. | the user's contact reference is unique within the service (record.user); the create step refuses a second user with it |
| open_wallet/rule.valid_kind, A wallet's kind is ETH, BTC or USD | transition | open wallet | kind == 'ETH' \|\| kind == 'BTC' \|\| kind == 'USD' | The kind is ETH, BTC or USD. | — |
| open_eth_wallet/rule.only_eth, Open ETH wallet opens only ETH wallets | transition | open eth wallet | kind == 'ETH' | This operation opens only ETH wallets. | — |
| open_btc_wallet/rule.only_btc, Open BTC wallet opens only BTC wallets | transition | open btc wallet | kind == 'BTC' | This operation opens only BTC wallets. | — |
| open_usd_wallet/rule.only_usd, Open USD wallet opens only USD wallets | transition | open usd wallet | kind == 'USD' | This operation opens only USD wallets. | — |
