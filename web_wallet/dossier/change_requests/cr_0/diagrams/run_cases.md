# Run cases

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| enroll_user/case.enrolls, web_contacts enrolls a person | no users | contact reference: a1f4e09c | user enrolled | — | in RI-2 |
| enroll_user/case.enrolled_once, A person is enrolled once | the user of enroll_user/case.enrolls | contact reference: a1f4e09c | refused, already enrolled | This person is already enrolled. | in RI-2 |
| enroll_user/case.only_web_contacts, Only web_contacts enrolls | no users | contact reference: a1f4e09c | refused | Not authorized. | in RI-2 |
| open_wallet/case.another_wallet, The wallet operator opens another wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: ETH | wallet opened | The wallet is open. | in RI-2 |
| open_wallet/case.only_operator, Only the wallet operator opens a wallet | the user of enroll_user/case.enrolls | user: @enroll_user/case.enrolls, kind: ETH | refused | Not authorized. | in RI-2 |
| list_wallets/case.operator_lists, The wallet operator lists the wallets | the user of enroll_user/case.enrolls, with its three wallets |  | wallets listed | — | in RI-2 |
| list_wallets/case.only_operator, Only the wallet operator lists the wallets | the user of enroll_user/case.enrolls, with its three wallets |  | refused | Not authorized. | in RI-2 |
| open_wallet/case.unknown_kind, A wallet's kind is ETH, BTC or USD | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: EUR | refused | The kind is ETH, BTC or USD. | in RI-2 |
| open_eth_wallet/case.opens, The wallet operator opens an ETH wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | eth wallet opened | The ETH wallet is open. | in RI-2 |
| open_btc_wallet/case.opens, The wallet operator opens a BTC wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | btc wallet opened | The BTC wallet is open. | in RI-2 |
| open_usd_wallet/case.opens, The wallet operator opens a USD wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | usd wallet opened | The USD wallet is open. | in RI-2 |
| open_eth_wallet/case.only_operator, web_contacts may not open an ETH wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | refused | Not authorized. | in RI-2 |
| open_btc_wallet/case.only_operator, web_contacts may not open a BTC wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | refused | Not authorized. | in RI-2 |
| open_usd_wallet/case.only_operator, web_contacts may not open a USD wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls | refused | Not authorized. | in RI-2 |
| open_eth_wallet/case.other_kind, Open ETH wallet opens only ETH wallets | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: BTC | refused | This operation opens only ETH wallets. | in RI-2 |
| open_btc_wallet/case.other_kind, Open BTC wallet opens only BTC wallets | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: USD | refused | This operation opens only BTC wallets. | in RI-2 |
| open_usd_wallet/case.other_kind, Open USD wallet opens only USD wallets | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: BTC | refused | This operation opens only USD wallets. | in RI-2 |
