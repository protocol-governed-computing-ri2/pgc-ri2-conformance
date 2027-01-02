# FEDERATION_DECISIONS_WEB

identity: `web::FEDERATION_DECISIONS_WEB` · ledger `web::FEDERATION_LEDGER_WEB`

Each entry records one confirmed answer, or one item of a list answer, of the federation ledger.

```yaml
- question: F-1
  cr: 0
  answer_digest: dcbe17bf9b87e28399db5544a56a696c7c566c5c6b9ebcd0c340eb3abde73899
  designer_said: '"go ahead with the web federation"; version 0 composes web_contacts release 0, the mail path, with web_mail_client release 0, and pins the notice and address services in the direction each is called'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-2
  cr: 0
  answer_digest: 1de3c1322b8651454a0780b1badbf55fab33fff13beecacf18ffcce2263e72aa
  designer_said: '"Rebase all CR''s to CR_0 except web_contacts that will have CR_0 and CR_1"; version 0 composes web_contacts release 0, the mail path, with web_mail_client release 0'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 0
  answer_digest: 67ec44ef0c8421151354608d4f80b24a69d584d4c827e854c9dc53b9d9acea41
  designer_said: '"Rebase all CR''s to CR_0 except web_contacts that will have CR_0 and CR_1"; version 0 composes web_contacts release 0, the mail path, with web_mail_client release 0'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-4
  cr: 0
  answer_digest: f8b5f539a74f745660e13821a3624a9c173c18dd566249713ee605bbc7f67c14
  designer_said: '"go ahead with the web federation"; version 0 composes web_contacts release 0, the mail path, with web_mail_client release 0, and pins the notice and address services in the direction each is called'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 0
  answer_digest: fc65d760e9131d195686637d7f37096494369ac78d96d98b724846d336e62e23
  designer_said: '"go ahead with the web federation"; version 0 composes web_contacts release 0, the mail path, with web_mail_client release 0, and pins the notice and address services in the direction each is called'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-2
  cr: 1
  answer_digest: 63443198f849b2659b5222a96b93a7758faf4668381b0fda37b6b83cb0b80e45
  designer_said: '"Rebase all CR''s to CR_0 except web_contacts that will have CR_0 and CR_1"; version 1 composes all four members, with web_contacts release 1, the wallet and shop paths'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 1
  answer_digest: 292639dfbea03ab6af2559d51f0625554b5ee90d0d6d469de455f3c47c87fae6
  designer_said: '"Rebase all CR''s to CR_0 except web_contacts that will have CR_0 and CR_1"; version 1 composes all four members, with web_contacts release 1, the wallet and shop paths'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 1
  answer_digest: 23a913bfc2da05f4ce5ff67c0001b83516a169ceccc5bb0e0acab1ca61a7af26
  designer_said: '"Rebase all CR''s to CR_0 except web_contacts that will have CR_0 and CR_1"; version 1 composes all four members, with web_contacts release 1, the wallet and shop paths'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-4
  cr: 1
  answer_digest: 2d978439d2a969fe926dc232909e09c50bef8492c8386c1120a1f8e375bee0ab
  designer_said: '"go ahead with the web federation"; version 1 adds the wallet path, with the enroll, pseudonym, wallet notice and forget services'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 1
  answer_digest: 8627c34df7e6f1ba9b7696da01f4e189baae27a3a5e95044e8a5ace08df2cf79
  designer_said: '"go ahead with the web federation"; version 1 adds the wallet path, with the enroll, pseudonym, wallet notice and forget services'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 1
  answer_digest: e2e89c45ee86754db75dd5e34f9722b06d7e87be28c264aa371504c11229c79d
  designer_said: '"go ahead with the web federation"; version 1 adds the wallet path, with the enroll, pseudonym, wallet notice and forget services'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 1
  answer_digest: ddb2b721693d3bba5dffb7ea22bd7aa40ed1977a78520a2adefc4c9263de84c0
  designer_said: '"go ahead with the web federation"; version 1 adds the wallet path, with the enroll, pseudonym, wallet notice and forget services'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 1
  answer_digest: ec6d5550a2563ff0dfa295d4300a804e3bb7a8216fdef745ff3041dd2c82f571
  designer_said: '"go ahead with the web federation"; version 1 adds the shop path, with the shopper service'
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: the session that built the web federation
- question: F-4
  cr: 1
  answer_digest: a52d6064367293c78f70ec62f5fa54edab3d26242566cc989bae06d5791b905a
  designer_said: '"consider approved"; web_contacts may ask web_shop to forget a person'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-5
  cr: 1
  answer_digest: 4aaff481a5be1d09d439f3b41b5de5273f7b6a2b0fc55dd068dd8454f36ac90f
  designer_said: '"consider approved"; the members owe the duty to forget a person together'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-1
  cr: 0
  answer_digest: dec09318426b1fa843bd9ddb44e09daf2f25c570d7732898b21f885e0a95af16
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 0
  answer_digest: 2224bf7e7f68ab6f6319ee44d78d4d8f09f8cdbea9e230201a8910419d67f0ad
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 0
  answer_digest: 2f6e6dc9286549bc14c2c4b156d868883ba90f50f69042b4c9af11a21026ad3c
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 1
  answer_digest: 34a748fe3d5781f49b66a6ded84fbd0c046b7d23d630d1cff3aae818ca5ea270
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 1
  answer_digest: fa113c5fb81a9c4cdef67c4b1a33da1dd7933806d630cacb4d569b9c3bcf0da1
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-2
  cr: 1
  answer_digest: 010ecbf1c4290020518454e5ad2e11095e56d7a47a0f4dae6e830516c914a816
  designer_said: '"start part 1 of the final baseline finish in one sweep", whose item 3 moves the federation to signed_federated; the members and their releases stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
- question: F-1
  cr: 0
  answer_digest: 2acc9a596f2eb8ef64c545ab068f6dc7a814d3f34e94162540ac14e06fe7b199
  designer_said: '"all recommendations accepted", where one names the role that proposes for a federation the system architect, and "I see federation as system architects responsibility working with platfrom and domain architects"; the federation, its purpose and its platform stay as they were'
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: Claude, model claude-opus-5-6
```
