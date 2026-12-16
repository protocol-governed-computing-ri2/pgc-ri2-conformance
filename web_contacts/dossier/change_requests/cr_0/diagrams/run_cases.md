# Run cases

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| RN-1, A person registers | no contacts | first name: Ada, current email: ada@example.com | contact registered | Thank you for registering. | in RI-2 |
| RN-2, A person who wants a wallet registers | no contacts | first name: Bo, last name: Li, current email: bo@example.com, web wallet: Yes | contact registered | Thank you for registering. | in RI-2 |
| RN-3, A current email is registered once, ignoring case and spaces | the contact of RN-1 | first name: Ada, current email:  ADA@Example.com  | refused, email already registered | This email address is already registered. Please log in. | in RI-2 |
| RN-4, The first name is required | no contacts | first name:    , current email: cy@example.com | refused | Please enter your first name and current email. | in RI-2 |
| RN-5, The current email must be valid | no contacts | first name: Cy, current email: cy@example | refused | Please check your current email. | in RI-2 |
| RN-6, A name holds no < > or @ | no contacts | first name: C<y>, current email: cy@example.com | refused | Please check your name. | in RI-2 |
| RN-7, The web wallet choice is Yes or No | no contacts | first name: Cy, current email: cy@example.com, web wallet: Maybe | refused | Please check your web wallet choice. | in RI-2 |
| RN-8, A caller the platform cannot name may not register | no contacts | first name: Cy, current email: cy@example.com | refused | Registration is not available. | in RI-2 |
| RN-9, A person views their own contact | the contact of RN-1 | contact: @RN-1 | contact viewed | — | in RI-2 |
| RN-10, A person may not view another's contact | the contacts of RN-1 and RN-2 | contact: @RN-2 | refused | Not authorized. | in RI-2 |
| RN-11, A caller the platform cannot name may not view | the contact of RN-1 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-12, The administrator lists contacts | the contacts of RN-1 and RN-2 |  | contacts listed | — | in RI-2 |
| RN-13, A person may not list contacts | the contact of RN-1 |  | refused | Not authorized. | in RI-2 |
| RN-14, A person changes their current email | the contact of RN-1 | contact: @RN-1, current email: ada@new.example | contact email changed | — | in RI-2 |
| RN-15, A new current email must be free | the contacts of RN-1 and RN-2 | contact: @RN-1, current email: bo@example.com | refused, email already registered | This email address is already registered. | in RI-2 |
| RN-16, A new current email must be valid | the contact of RN-1 | contact: @RN-1, current email: ada@new | refused | Please check your current email. | in RI-2 |
| RN-17, A caller the platform cannot name may not change an email | the contact of RN-1 | contact: @RN-1, current email: ada@new.example | refused | Not authorized. | in RI-2 |
| RN-18, A person asks to be forgotten | the contact of RN-1 | contact: @RN-1 | contact forgotten | Your details are erased. | in RI-2 |
| RN-19, A caller the platform cannot name may not forget a contact | the contact of RN-1 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-20, A forgotten person's address is free again | the contact of RN-1, forgotten as in RN-18 | first name: Ada, current email: ada@example.com | contact registered | Thank you for registering. | in RI-2 |
| RN-21, Only a forgotten contact is removed | the contact of RN-1 | contact: @RN-1 | refused, contact not forgotten | Forget the contact before removing it. | in RI-2 |
| RN-22, The administrator removes a forgotten contact | the contact of RN-1, forgotten as in RN-18 | contact: @RN-1 | contact removed | — | in RI-2 |
| RN-23, A person may not remove a contact | the contact of RN-1, forgotten as in RN-18 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
