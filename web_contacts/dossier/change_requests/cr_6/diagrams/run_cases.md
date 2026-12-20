# Run cases

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| RN-1, A person who wants a wallet registers | no contacts | first name: Bachi, last name: Peachy, current email: fakepeachy@gmail.com, web wallet: True | contact registered | Thank you for registering. We will send another email after a wallet is set up. | in RI-2 |
| RN-2, A person registers, with web wallet left out | no contacts | first name: Gomer, last name: Adams, current email: gomer.adams@omnibachi.org | contact registered | Thank you for registering. | in RI-2 |
| RN-3, A person with one name registers | no contacts | first name: Bachi, current email: centristuprising@gmail.com, web wallet: True | contact registered | Thank you for registering. We will send another email after a wallet is set up. | in RI-2 |
| RN-4, An address is registered once, ignoring case and spaces | the contact of RN-1 | first name: Bachi, current email:  FakePeachy@Gmail.com  | refused, email already registered | This email address is already registered. Please log in. | in RI-2 |
| RN-5, The first name is required | no contacts | first name:    , current email: isha.adams@omnibachi.org | refused | Please enter your first name and current email. | in RI-2 |
| RN-6, The current email must be valid | no contacts | first name: Isha, last name: Adams, current email: isha.adams@omnibachi | refused | Please check your current email. | in RI-2 |
| RN-7, A name holds no < > or @ | no contacts | first name: L<iam>, last name: Adams, current email: liam.adams@omnibachi.org | refused | Please check your name. | in RI-2 |
| RN-8, A person who wants no wallet registers | no contacts | first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org, web wallet: False | contact registered | Thank you for registering. | in RI-2 |
| RN-9, A caller the platform cannot name may not register | no contacts | first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org | refused | Registration is not available. | in RI-2 |
| RN-10, A person views their own contact | the contact of RN-1 | contact: @RN-1 | contact viewed | — | in RI-2 |
| RN-11, A person may not view another's contact | the contacts of RN-1 and RN-2 | contact: @RN-2 | refused | Not authorized. | in RI-2 |
| RN-12, A caller the platform cannot name may not view | the contact of RN-1 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-13, The administrator lists contacts | the contacts of RN-1 and RN-2 |  | contacts listed | — | in RI-2 |
| RN-14, A person may not list contacts | the contact of RN-1 |  | refused | Not authorized. | in RI-2 |
| RN-15, A person changes their current email | the contact of RN-1, registered as in RN-28 | contact: @RN-1, current email: fakepeachy+new@gmail.com | contact email changed | — | in RI-2 |
| RN-16, A new current email must be free | the contacts of RN-1 and RN-2, with RN-1 registered as in RN-28 | contact: @RN-1, current email: gomer.adams@omnibachi.org | refused, email already registered | This email address is already registered. | in RI-2 |
| RN-17, A new current email must be valid | the contact of RN-1, registered as in RN-28 | contact: @RN-1, current email: fakepeachy@gmail | refused | Please check your current email. | in RI-2 |
| RN-18, A caller the platform cannot name may not change an email | the contact of RN-1 | contact: @RN-1, current email: fakepeachy+new@gmail.com | refused | Not authorized. | in RI-2 |
| RN-19, A registration email stays taken after the current email changes | the contact of RN-1, registered as in RN-28, whose current email changed as in RN-15 | first name: Isha, last name: Adams, current email: fakepeachy@gmail.com | refused, email already registered | This email address is already registered. Please log in. | in RI-2 |
| RN-20, A person asks to be forgotten | the contact of RN-1, registered as in RN-28 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-21, A caller the platform cannot name may not forget a contact | the contact of RN-1 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-22, A forgotten person's address is free again | the contact of RN-1, registered as in RN-28 and forgotten as in RN-20 | first name: Bachi, last name: Peachy, current email: fakepeachy@gmail.com, web wallet: True | contact registered | Thank you for registering. We will send another email after a wallet is set up. | in RI-2 |
| RN-23, The administrator forgets a contact | the contact of RN-2, registered as in RN-29 | contact: @RN-2 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-24, A member verifies a registered person | the contact of RN-1, registered as in RN-28 | current email: fakepeachy@gmail.com | person verified | — | in RI-2 |
| RN-25, A member verifies a person who is not registered | no contacts | current email: liam.adams@omnibachi.org | person verified | — | in RI-2 |
| RN-26, Only a member domain verifies | the contact of RN-1 | current email: fakepeachy@gmail.com | refused | Not authorized. | in RI-2 |
| RN-27, A member verifies an address of spaces only | the contact of RN-1 | current email:     | person verified | — | in RI-2 |
| RN-28, A sent notice completes the registration | the contact of RN-1, awaiting notice | contact: @RN-1 | registration completed | — | in RI-2 |
| RN-29, Gomer's notice completes his registration | the contact of RN-2, awaiting notice | contact: @RN-2 | registration completed | — | in RI-2 |
| RN-30, Only the notice's reply completes a registration | the contact of RN-1, awaiting notice | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-31, A notice not sent fails | the contact of RN-1, awaiting notice | contact: @RN-1 | notice failed | — | in RI-2 |
| RN-32, Only the reply or the deadline fails a notice | the contact of RN-1, awaiting notice | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-33, A lost answer leaves the notice uncertain | the contact of RN-1, awaiting notice | contact: @RN-1 | notice uncertain | — | in RI-2 |
| RN-34, The administrator retries a failed notice | the contact of RN-1, whose notice failed as in RN-31 | contact: @RN-1 | notice retried | The notice is on its way again. | in RI-2 |
| RN-35, Only the administrator retries a notice | the contact of RN-1, whose notice failed as in RN-31 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-36, A pending notice is not retried | the contact of RN-1, awaiting notice | contact: @RN-1 | refused, notice not failed | Only a failed notice is retried. | in RI-2 |
| RN-37, The administrator confirms an uncertain notice never arrived | the contact of RN-1, whose notice is uncertain as in RN-33 | contact: @RN-1 | non-delivery confirmed | — | in RI-2 |
| RN-38, Only the administrator confirms non-delivery | the contact of RN-1, whose notice is uncertain as in RN-33 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-39, web_mail_client gets the address of a pending notice | the contact of RN-1, awaiting notice | contact: @RN-1 | address given | — | in RI-2 |
| RN-40, No address once the notice settled | the contact of RN-1, registered as in RN-28 | contact: @RN-1 | refused, notice not pending | — | in RI-2 |
| RN-41, Only web_mail_client gets an address | the contact of RN-1, awaiting notice | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-42, Verify answers no while the notice waits | the contact of RN-1, awaiting notice | current email: fakepeachy@gmail.com | person verified | — | in RI-2 |
| RN-43, Only the notice's reply marks a notice uncertain | the contact of RN-1, awaiting notice | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-44, A person is forgotten while the notice waits | the contact of RN-1, awaiting notice | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-45, The administrator forgets a contact whose notice failed | the contact of RN-1, at notice failed as in RN-31 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-46, The administrator forgets a contact whose notice is uncertain | the contact of RN-1, at notice uncertain as in RN-33 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-47, No address for a forgotten person | the contact of RN-1, forgotten as in RN-44 while the notice waited | contact: @RN-1 | refused, notice not pending | — | in RI-2 |
| RN-48, The administrator forgets a person who changed their email | the contact of RN-1, registered as in RN-28, with current email fakepeachy+new@gmail.com as in RN-15 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-49, A new person inherits nothing from a forgotten one | the contact of RN-1, which changed its email as in RN-15 and was forgotten as in RN-48 | first name: Liam, current email: fakepeachy@gmail.com | contact registered | Thank you for registering. | in RI-2 |
| RN-50, The administrator accepts KYC | the contact of RN-1, registered as in RN-28 | contact: @RN-1, KYC grounds: passport checked | KYC accepted | KYC is accepted. web_wallet opens the person's wallets. | in RI-2 |
| RN-51, Only the administrator accepts KYC | the contact of RN-1, registered as in RN-28 | contact: @RN-1, KYC grounds: passport checked | refused | Not authorized. | in RI-2 |
| RN-52, A person at KYC accepted is forgotten | the contact of RN-1, at KYC accepted as in RN-50 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-53, A member verifies a person at KYC accepted | the contact of RN-1, at KYC accepted as in RN-50 | current email: fakepeachy@gmail.com | person verified | — | in RI-2 |
| RN-55, The administrator rejects KYC | the contact of RN-1, registered as in RN-28 | contact: @RN-1, KYC grounds: document expired | KYC rejected | KYC is rejected. The person gets no wallet. | in RI-2 |
| RN-56, Only the administrator rejects KYC | the contact of RN-1, registered as in RN-28 | contact: @RN-1, KYC grounds: document expired | refused | Not authorized. | in RI-2 |
| RN-57, A member verifies a person at KYC rejected | the contact of RN-1, at KYC rejected as in RN-55 | current email: fakepeachy@gmail.com | person verified | — | in RI-2 |
| RN-58, A person at KYC rejected is forgotten | the contact of RN-1, at KYC rejected as in RN-55 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-59, web_wallet gets its reference for a person at KYC accepted | the contact of RN-1, at KYC accepted as in RN-50 | current email: fakepeachy@gmail.com | pseudonym given | — | in RI-2 |
| RN-60, Only web_wallet asks for a pseudonym | the contact of RN-1, at KYC accepted as in RN-50 | current email: fakepeachy@gmail.com | refused | Not authorized. | in RI-2 |
| RN-61, web_wallet's enrollment requests the wallet notice | the contact of RN-1, at KYC accepted as in RN-50 | contact: @RN-1 | wallet notice requested | — | in RI-2 |
| RN-62, Only web_wallet requests the wallet notice | the contact of RN-1, at KYC accepted as in RN-50 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-63, A sent wallet notice makes a wallet holder | the contact of RN-1, at wallet notice pending as in RN-61 | contact: @RN-1 | wallet notice sent | — | in RI-2 |
| RN-64, Only web_mail_client completes the wallet notice | the contact of RN-1, at wallet notice pending as in RN-61 | contact: @RN-1 | refused | Not authorized. | in RI-2 |
| RN-65, web_mail_client gets the address for a wallet notice | the contact of RN-1, at wallet notice pending as in RN-61 | contact: @RN-1 | address given | — | in RI-2 |
| RN-66, web_wallet gets its reference for a wallet holder | the contact of RN-1, a wallet holder as in RN-63 | current email: fakepeachy@gmail.com | pseudonym given | — | in RI-2 |
| RN-67, A wallet holder is forgotten, and web_wallet is asked to forget them | the contact of RN-1, a wallet holder as in RN-63 | contact: @RN-1 | contact forgotten | The contact is deleted. | in RI-2 |
| RN-68, web_contacts vouches for a wallet holder | the contact of RN-1, a wallet holder as in RN-63 | current email: fakepeachy@gmail.com | shopper vouched for | — | in RI-2 |
| RN-69, Only web_shop asks web_contacts to vouch for a shopper | the contact of RN-1, a wallet holder as in RN-63 | current email: fakepeachy@gmail.com | refused | Not authorized. | in RI-2 |
