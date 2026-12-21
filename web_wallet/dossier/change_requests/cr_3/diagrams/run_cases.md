# Run cases

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| RN-1, web_contacts enrolls a person | no users | contact reference: a1f4e09c | user enrolled | — | in RI-2 |
| RN-2, A person is enrolled once | the user of RN-1 | contact reference: a1f4e09c | refused, already enrolled | This person is already enrolled. | in RI-2 |
| RN-3, Only web_contacts enrolls | no users | contact reference: a1f4e09c | refused | Not authorized. | in RI-2 |
| RN-7, The wallet operator opens another wallet | the user of RN-1, with its three wallets | user: @RN-1, kind: ETH | wallet opened | The wallet is open. | in RI-2 |
| RN-9, Only the wallet operator opens a wallet | the user of RN-1 | user: @RN-1, kind: ETH | refused | Not authorized. | in RI-2 |
| RN-10, The wallet operator lists the wallets | the user of RN-1, with its three wallets |  | wallets listed | — | in RI-2 |
| RN-11, Only the wallet operator lists the wallets | the user of RN-1, with its three wallets |  | refused | Not authorized. | in RI-2 |
| RN-12, A wallet's kind is ETH, BTC or USD | the user of RN-1, with its three wallets | user: @RN-1, kind: EUR | refused | The kind is ETH, BTC or USD. | in RI-2 |
| RN-13, The wallet operator opens an ETH wallet | the user of RN-1, with its three wallets | user: @RN-1 | eth wallet opened | The ETH wallet is open. | in RI-2 |
| RN-14, The wallet operator opens a BTC wallet | the user of RN-1, with its three wallets | user: @RN-1 | btc wallet opened | The BTC wallet is open. | in RI-2 |
| RN-15, The wallet operator opens a USD wallet | the user of RN-1, with its three wallets | user: @RN-1 | usd wallet opened | The USD wallet is open. | in RI-2 |
| RN-16, web_contacts may not open an ETH wallet | the user of RN-1, with its three wallets | user: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-17, web_contacts may not open a BTC wallet | the user of RN-1, with its three wallets | user: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-18, web_contacts may not open a USD wallet | the user of RN-1, with its three wallets | user: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-19, Open ETH wallet opens only ETH wallets | the user of RN-1, with its three wallets | user: @RN-1, kind: BTC | refused | This operation opens only ETH wallets. | in RI-2 |
| RN-20, Open BTC wallet opens only BTC wallets | the user of RN-1, with its three wallets | user: @RN-1, kind: USD | refused | This operation opens only BTC wallets. | in RI-2 |
| RN-21, Open USD wallet opens only USD wallets | the user of RN-1, with its three wallets | user: @RN-1, kind: BTC | refused | This operation opens only USD wallets. | in RI-2 |
| RN-30, A person lists their own wallets | the user of RN-1, with its three wallets |  | my wallets listed | — | in RI-2 |
| RN-31, A person who holds no wallet is refused | the user of RN-1, with its three wallets |  | refused | Not authorized. | in RI-2 |
| RN-32, The wallet operator has no wallets of their own | the user of RN-1, with its three wallets |  | refused | Not authorized. | in RI-2 |
| RN-33, web_contacts forgets a person | the user of RN-1, with its three wallets | user: a1f4e09c | user forgotten | — | in RI-2 |
| RN-34, A forgotten person has no wallets of their own | the user of RN-1, forgotten |  | refused | Not authorized. | in RI-2 |
| RN-35, A reference that names no user is refused | the user of RN-1, with its three wallets | user: 5c7d2e81 | refused, not enrolled | No user holds this reference. | in RI-2 |
| RN-36, The wallet operator cannot forget a person | the user of RN-1, with its three wallets | user: a1f4e09c | refused | Not authorized. | in RI-2 |
| RN-37, Open wallet refuses a User_ID nobody holds | no users | user: nobody, kind: ETH | refused, user unknown | No user has this User_ID. | in RI-2 |
| RN-38, Open eth wallet refuses a User_ID nobody holds | no users | user: nobody, kind: ETH | refused, user unknown | No user has this User_ID. | in RI-2 |
| RN-39, Open btc wallet refuses a User_ID nobody holds | no users | user: nobody, kind: BTC | refused, user unknown | No user has this User_ID. | in RI-2 |
| RN-40, Open usd wallet refuses a User_ID nobody holds | no users | user: nobody, kind: USD | refused, user unknown | No user has this User_ID. | in RI-2 |
