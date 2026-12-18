# Run cases

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| RN-1, web_contacts enrolls a person | no enrollments | contact reference: a1f4e09c | user enrolled | — | in RI-2 |
| RN-2, A person is enrolled once | the enrollment of RN-1 | contact reference: a1f4e09c | refused, already enrolled | This person is already enrolled. | in RI-2 |
| RN-3, Only web_contacts enrolls | no enrollments | contact reference: a1f4e09c | refused | Not authorized. | in RI-2 |
| RN-4, web_contacts forgets a person | the enrollment of RN-1 | enrollment: a1f4e09c | user forgotten | — | in RI-2 |
| RN-5, A forget names a reference nobody holds | no enrollments | enrollment: 5c7d2e81 | refused, not enrolled | No wallet user has this reference. | in RI-2 |
| RN-6, Only web_contacts forgets | the enrollment of RN-1 | enrollment: a1f4e09c | refused | Not authorized. | in RI-2 |
| RN-7, The wallet operator opens another wallet | the user of RN-1, with its first wallet | user: @RN-1 | wallet opened | The wallet is open. | in RI-2 |
| RN-8, A wallet opens only under a User_ID that exists | no enrollments | user: 0000 | refused, no such user | No user has this User_ID. | in RI-2 |
| RN-9, Only the wallet operator opens a wallet | the user of RN-1 | user: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-10, The wallet operator lists the wallets | the user of RN-1, with its first wallet |  | wallets listed | — | in RI-2 |
| RN-11, Only the wallet operator lists the wallets | the user of RN-1, with its first wallet |  | refused | Not authorized. | in RI-2 |
