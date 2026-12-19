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
```
