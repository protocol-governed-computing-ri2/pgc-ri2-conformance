# FEDERATION_DECISIONS_CONFORMANCE

identity: `conformance::FEDERATION_DECISIONS_CONFORMANCE` · ledger `conformance::FEDERATION_LEDGER_CONFORMANCE`

Each entry records one confirmed answer, or one item of a list answer, of the federation ledger.

```yaml
- question: F-1
  cr: 0
  answer_digest: 3d97c8fa2f63d258dcff5a8e5c7a4dae867ba9306aefac1ab62677e822285bae
  designer_said: '"Build stage 4 in one sweep"; the slice 2 plan names the conformance federation, and web_contacts' CR_0 Q2.20 says slice 2 brings it'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built stage 4
- question: F-2
  cr: 0
  answer_digest: 63443198f849b2659b5222a96b93a7758faf4668381b0fda37b6b83cb0b80e45
  designer_said: '"Build stage 4 in one sweep"; the slice 2 plan's manifest pins both releases of the pair'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built stage 4
- question: F-2
  cr: 0
  answer_digest: e98fa3e0fb06a58639e7cbd97a3dbb6a0223730d7fde8a5aad3a9471cf66e093
  designer_said: '"Build stage 4 in one sweep"; the slice 2 plan's manifest pins both releases of the pair'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built stage 4
- question: F-4
  cr: 0
  answer_digest: f8b5f539a74f745660e13821a3624a9c173c18dd566249713ee605bbc7f67c14
  designer_said: '"Build stage 4 in one sweep"; the slice 2 plan's manifest pins the notice and address resolution contracts, and the direction each may be called in'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built stage 4
- question: F-4
  cr: 0
  answer_digest: fc65d760e9131d195686637d7f37096494369ac78d96d98b724846d336e62e23
  designer_said: '"Build stage 4 in one sweep"; the slice 2 plan's manifest pins the notice and address resolution contracts, and the direction each may be called in'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built stage 4
- question: F-2
  cr: 1
  answer_digest: e87467c664b166010b7a8241acd980dd84ae0343b7851901221634705effd60f
  designer_said: '"go ahead with web_contacts CR_2, complete in one sweep"; manifest version 1 pins web_contacts release 2, which forgets a person at every stage'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed the pair
- question: F-2
  cr: 1
  answer_digest: e98fa3e0fb06a58639e7cbd97a3dbb6a0223730d7fde8a5aad3a9471cf66e093
  designer_said: '"go ahead with web_contacts CR_2, complete in one sweep"; manifest version 1 pins web_contacts release 2, which forgets a person at every stage'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed the pair
- question: F-2
  cr: 2
  answer_digest: 2ed24b7d67bddfd2024a2998f66109e50210446ec4debd6338e54b8d9a69ea84
  designer_said: '"go ahead with web_mail_client CR_2 in one sweep"; manifest version 2 pins web_mail_client release 2, whose notice keeps its contract'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed the pair
- question: F-2
  cr: 3
  answer_digest: eba9c5a6037bc361a9021e10612d88bda578a703b6df5d93b7920e88a5f9d4a3
  designer_said: '"Let us recap web_wallet ... go ahead and make it happen with KISS assumptions in one sweep"; manifest version 3 pins web_contacts release 3, which accepts KYC and asks web_wallet to enroll the person, adds web_wallet release 0, and lets web_contacts ask web_wallet to enroll'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that added web_wallet
- question: F-2
  cr: 3
  answer_digest: 292639dfbea03ab6af2559d51f0625554b5ee90d0d6d469de455f3c47c87fae6
  designer_said: '"Let us recap web_wallet ... go ahead and make it happen with KISS assumptions in one sweep"; manifest version 3 pins web_contacts release 3, which accepts KYC and asks web_wallet to enroll the person, adds web_wallet release 0, and lets web_contacts ask web_wallet to enroll'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that added web_wallet
- question: F-4
  cr: 3
  answer_digest: 2d978439d2a969fe926dc232909e09c50bef8492c8386c1120a1f8e375bee0ab
  designer_said: '"Let us recap web_wallet ... go ahead and make it happen with KISS assumptions in one sweep"; manifest version 3 pins web_contacts release 3, which accepts KYC and asks web_wallet to enroll the person, adds web_wallet release 0, and lets web_contacts ask web_wallet to enroll'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that added web_wallet
- question: F-2
  cr: 4
  answer_digest: 3b20651be8ac1a44764371ceead2496d2c0e9f292afb2cd53e1e50b24a675a4a
  designer_said: '"close sweep-3 properly"; manifest version 4 pins web_contacts release 4, which rejects KYC and gives web_wallet its reference for a signed-in person, and web_wallet release 1, which shows a person their own wallets, and lets web_wallet ask web_contacts for that reference'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3
- question: F-2
  cr: 4
  answer_digest: f859e6b8fb2d2e403053eb9d37c8dace6011a30623e5618fd6972520dd60c5d9
  designer_said: '"close sweep-3 properly"; manifest version 4 pins web_contacts release 4, which rejects KYC and gives web_wallet its reference for a signed-in person, and web_wallet release 1, which shows a person their own wallets, and lets web_wallet ask web_contacts for that reference'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3
- question: F-4
  cr: 4
  answer_digest: 8627c34df7e6f1ba9b7696da01f4e189baae27a3a5e95044e8a5ace08df2cf79
  designer_said: '"close sweep-3 properly"; manifest version 4 pins web_contacts release 4, which rejects KYC and gives web_wallet its reference for a signed-in person, and web_wallet release 1, which shows a person their own wallets, and lets web_wallet ask web_contacts for that reference'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3
- question: F-2
  cr: 5
  answer_digest: 284e70b97818b9b8922058c2ea5eaff9baf1f712fc6d429e7f603fd08d261e0f
  designer_said: '"take care of all items for clean closure of the current slice"; manifest version 5 pins web_contacts release 5, which sends the wallet notice and lets a forget reach web_wallet, web_mail_client release 3, which sends the wallet notice, and web_wallet release 2, which forgets a user, and lets web_contacts ask web_mail_client for the wallet notice and web_wallet to forget a person'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3's remainder
- question: F-2
  cr: 5
  answer_digest: 52534026d2dbdab0f952436024b42effc1fb4c15f31330b1385a7c4ac6c00a77
  designer_said: '"take care of all items for clean closure of the current slice"; manifest version 5 pins web_contacts release 5, which sends the wallet notice and lets a forget reach web_wallet, web_mail_client release 3, which sends the wallet notice, and web_wallet release 2, which forgets a user, and lets web_contacts ask web_mail_client for the wallet notice and web_wallet to forget a person'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3's remainder
- question: F-2
  cr: 5
  answer_digest: 1060810c429fb19280021b2dae5b0ac1ec6c57a15ba636c111bf0f33ccf9b0f9
  designer_said: '"take care of all items for clean closure of the current slice"; manifest version 5 pins web_contacts release 5, which sends the wallet notice and lets a forget reach web_wallet, web_mail_client release 3, which sends the wallet notice, and web_wallet release 2, which forgets a user, and lets web_contacts ask web_mail_client for the wallet notice and web_wallet to forget a person'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3's remainder
- question: F-4
  cr: 5
  answer_digest: e2e89c45ee86754db75dd5e34f9722b06d7e87be28c264aa371504c11229c79d
  designer_said: '"take care of all items for clean closure of the current slice"; manifest version 5 pins web_contacts release 5, which sends the wallet notice and lets a forget reach web_wallet, web_mail_client release 3, which sends the wallet notice, and web_wallet release 2, which forgets a user, and lets web_contacts ask web_mail_client for the wallet notice and web_wallet to forget a person'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3's remainder
- question: F-4
  cr: 5
  answer_digest: ddb2b721693d3bba5dffb7ea22bd7aa40ed1977a78520a2adefc4c9263de84c0
  designer_said: '"take care of all items for clean closure of the current slice"; manifest version 5 pins web_contacts release 5, which sends the wallet notice and lets a forget reach web_wallet, web_mail_client release 3, which sends the wallet notice, and web_wallet release 2, which forgets a user, and lets web_contacts ask web_mail_client for the wallet notice and web_wallet to forget a person'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that closed sweep 3's remainder
- question: F-2
  cr: 6
  answer_digest: d2c954000a3962f78f53931992b88743b98ac116d424bfa5d1098038798de57d
  designer_said: 'on the web_shop link, "Shall I build web_shop CR_1 with orders as their own record (option A)?", "yes"; manifest version 6 pins web_contacts release 6, which vouches for a wallet holder, web_wallet release 3, which opens a wallet only under a user it knows, and web_shop release 1, where a wallet holder owns their orders, and lets web_shop ask web_contacts to vouch'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that linked web_shop
- question: F-2
  cr: 6
  answer_digest: 995ebb5936e404344780ae0047bfd7c1377e2f982714725fd10d22b34b2f966a
  designer_said: 'on the web_shop link, "Shall I build web_shop CR_1 with orders as their own record (option A)?", "yes"; manifest version 6 pins web_contacts release 6, which vouches for a wallet holder, web_wallet release 3, which opens a wallet only under a user it knows, and web_shop release 1, where a wallet holder owns their orders, and lets web_shop ask web_contacts to vouch'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that linked web_shop
- question: F-2
  cr: 6
  answer_digest: da8171825ecd3fec652c8bb9b8763ecbe99d74c3cc44dc2be8ad0bda792edcdb
  designer_said: 'on the web_shop link, "Shall I build web_shop CR_1 with orders as their own record (option A)?", "yes"; manifest version 6 pins web_contacts release 6, which vouches for a wallet holder, web_wallet release 3, which opens a wallet only under a user it knows, and web_shop release 1, where a wallet holder owns their orders, and lets web_shop ask web_contacts to vouch'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that linked web_shop
- question: F-4
  cr: 6
  answer_digest: ec6d5550a2563ff0dfa295d4300a804e3bb7a8216fdef745ff3041dd2c82f571
  designer_said: 'on the web_shop link, "Shall I build web_shop CR_1 with orders as their own record (option A)?", "yes"; manifest version 6 pins web_contacts release 6, which vouches for a wallet holder, web_wallet release 3, which opens a wallet only under a user it knows, and web_shop release 1, where a wallet holder owns their orders, and lets web_shop ask web_contacts to vouch'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that linked web_shop
```
