# Run cases

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| enroll_user/case.enrolls, web_contacts enrolls a person | no users | contact reference: a1f4e09c | user enrolled | — | in RI-2 |
| enroll_user/case.enrolled_once, A person is enrolled once | the user of enroll_user/case.enrolls | contact reference: a1f4e09c | refused, already enrolled | This person is already enrolled. | in RI-2 |
| enroll_user/case.only_web_contacts, Only web_contacts enrolls | no users | contact reference: a1f4e09c | refused | Not authorized. | in RI-2 |
| open_wallet/case.another_wallet, The wallet operator opens another wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: ETH | wallet opened | The wallet is open. | in RI-2 |
| open_wallet/case.only_operator, Only the wallet operator opens a wallet | the user of enroll_user/case.enrolls | user: @enroll_user/case.enrolls, kind: ETH | refused | Not authorized. | in RI-2 |
| open_wallet/case.own_wallet, A wallet operator opens no wallet of their own | the user of enroll_user/case.enrolls, who is the wallet operator | user: @enroll_user/case.enrolls, kind: ETH | refused | You may not open or close a wallet of your own. Ask another wallet operator. | in RI-2 |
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
| list_my_wallets/case.own_wallets, A person lists their own wallets | the user of enroll_user/case.enrolls, with its three wallets |  | my wallets listed | — | in RI-2 |
| list_my_wallets/case.no_wallet, A person who holds no wallet is refused | the user of enroll_user/case.enrolls, with its three wallets |  | refused | Not authorized. | in RI-2 |
| list_my_wallets/case.operator_refused, The wallet operator has no wallets of their own | the user of enroll_user/case.enrolls, with its three wallets |  | refused | Not authorized. | in RI-2 |
| forget_user/case.forgets, web_contacts forgets a person | the user of enroll_user/case.enrolls, with its three wallets | user: a1f4e09c | settled | web_wallet holds nothing that names this person. | in RI-2 |
| list_my_wallets/case.forgotten, A forgotten person has no wallets of their own | the user of enroll_user/case.enrolls, forgotten |  | refused | Not authorized. | in RI-2 |
| forget_user/case.not_enrolled, A person web_wallet never knew is settled too | the user of enroll_user/case.enrolls, with its three wallets | user: 5c7d2e81 | settled | web_wallet holds nothing that names this person. | in RI-2 |
| forget_user/case.only_web_contacts, The wallet operator cannot forget a person | the user of enroll_user/case.enrolls, with its three wallets | user: a1f4e09c | refused | Not authorized. | in RI-2 |
| open_wallet/case.unknown_user, Open wallet refuses a User_ID nobody holds | no users | user: nobody, kind: ETH | refused, user unknown | No user has this User_ID. | in RI-2 |
| open_eth_wallet/case.unknown_user, Open eth wallet refuses a User_ID nobody holds | no users | user: nobody, kind: ETH | refused, user unknown | No user has this User_ID. | in RI-2 |
| open_btc_wallet/case.unknown_user, Open btc wallet refuses a User_ID nobody holds | no users | user: nobody, kind: BTC | refused, user unknown | No user has this User_ID. | in RI-2 |
| open_usd_wallet/case.unknown_user, Open usd wallet refuses a User_ID nobody holds | no users | user: nobody, kind: USD | refused, user unknown | No user has this User_ID. | in RI-2 |
| open_wallet/case.unheld, A person who never held the role opens no wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: ETH | refused | You do not hold the role wallet operator. | in RI-2 |
| open_wallet/case.revoked, A person whose role the owner revoked opens no wallet | the user of enroll_user/case.enrolls, with its three wallets | user: @enroll_user/case.enrolls, kind: ETH | refused | You do not hold the role wallet operator. | in RI-2 |
| close_wallets/case.none_left, The operator closes a forgotten user's wallets again | the user of enroll_user/case.enrolls, forgotten, whose wallets closed | user: @enroll_user/case.enrolls | wallets closed | Every wallet of this user is closed. | in RI-2 |
| close_wallets/case.still_active, An active user's wallets stay open | the user of enroll_user/case.enrolls, active, with its three wallets | user: @enroll_user/case.enrolls | refused, no forgotten user | No forgotten user has this User_ID. | in RI-2 |
| close_wallets/case.own_wallets, A wallet operator closes no wallet of their own | the user of enroll_user/case.enrolls, who is the wallet operator | user: @enroll_user/case.enrolls | refused | You may not open or close a wallet of your own. Ask another wallet operator. | in RI-2 |
| close_wallets/case.only_operator, web_contacts cannot close wallets | the user of enroll_user/case.enrolls, forgotten | user: @enroll_user/case.enrolls | refused | Not authorized. | in RI-2 |
| close_wallets/case.none_opens_after, No wallet opens for a forgotten user | the user of enroll_user/case.enrolls, forgotten | user: @enroll_user/case.enrolls, kind: ETH | refused, user unknown | No user has this User_ID. | in RI-2 |
