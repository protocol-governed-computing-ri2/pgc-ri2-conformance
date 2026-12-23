# DOMAIN_DECISIONS_WEB_CONTACTS

identity: `web_contacts::DOMAIN_DECISIONS_WEB_CONTACTS` · ledger `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 39226a0466312451b35bb0bab8f55908dc352b67ab034fd1b0f950df5eb64cdb
  designer_said: profile.domain: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 5f552f5a4577429b7e4cb329f5fc994d465235bbdf4fc8dc8c789f7912969d4b
  designer_said: profile.problem: confirmed in the package, from the CR purpose.summary, purpose.registration, purpose.outcomes, purpose.events_now, purpose.upkeep, purpose.fields_up_front, purpose.one_database, purpose.single_source, purpose.cast, scope.later
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 5b3330632e32e8fe93192740e84e5abc30f32e65c71ca4f2acd2c45feb0e7ee8
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 14c6c96714b28eba8258b4502fc24de1ccac54a20537309db32a29486afcf331
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 51acda5862a17ac3ed29a1aafaffd1dfdf466837f21950fbdf22cdb99dcfb56f
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 401354b17cc0f20d7a12a3b43340450a8420314537816cc4f13456670936c273
  designer_said: profile.application_support: confirmed in the package, from the CR purpose.one_database, privacy.contacts_file, privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: fb7519614dc2dc2584a225b099cd3c1bda6cbb5c38432cf1dcb1424e30c389f6
  designer_said: profile.application_support: confirmed in the package, from the CR purpose.one_database, privacy.contacts_file, privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 584bc43da2807e0973eca1f613a363458d94f3cfbab42f01a3f0b23a1c1f19fa
  designer_said: profile.application_support (decision): confirmed in the package, from the CR purpose.one_database, privacy.contacts_file, privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: a2d5568851ae4d0ec412c985340970034843feace50f8d3c921b4ae2740d493a
  designer_said: profile.owner: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 6af37f8b17fd8969dde1b10677a69ce05f4b12cce4cd26f243c64cb802b028d3
  designer_said: profile.authority: confirmed in the package, from the CR scope.authority
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: actor.person: confirmed in the package, from the CR actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: actor.member_domain: confirmed in the package, from the CR actor.member_domain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 4fa424698a15ba03da9fd7e20c2d388a4737396714c0c0bd1a9c7a326da4847e
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision): confirmed in the package, from the CR actor.contacts_administrator; actor.member_domain; actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8f74785eeafcb8c32bf5b49f483b3f27399b45cafd1139e438a711d9524ddf36
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: e85fd24802a88032f0dde5bcd7442e992a7e80ca705745f1db910386c04f5259
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0a9a542b5d654de992e30c8b2b6871322655b5e7c4bed34d03a77a03bc869f19
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e2278d9394f26399db5ca79fe8071f41cb8285862bcb324d592dbe334d0bfc4a
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 3b9f74ea2358342cbd48cb9a499eac6aa70081040b502706fb3ca29703de8ed9
  designer_said: subdomain.contacts: confirmed in the package, from the CR scope.subdomain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 4107315a780acccb25756e36cdd5e2a580543e15272b4d9aad2d0682f53b80d0
  designer_said: subdomain.contacts: confirmed in the package, from the CR scope.subdomain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 805060fc14cd4a9d684a527c4979ee25615aa7e96a047fd2a237112726c58496
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ec833f0c9697782af4876c213f3edc01ba40b1293fe418fd216d368525220ea9
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 23950e6948f059529d6a29404e1f3926b622d017bd6aa7f711b4adc928a51f94
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 57baae48918fb50ccc3b4834cbbf8c3d25d8a85dab52bfac529dfe127d79548e
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: fbf1b253cc6e25445b62ea1f42fa1af1aef0491e95535e981c14bcfcbd94edba
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 113726ded97ca3d08dacebf069075ca2d39ac054baeb2dd981f911796206a696
  designer_said: register_contact/rule.required_entries: confirmed in the package, from the CR register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 36731a8c4acef37327664c6aa0191da54c505fc22bc3101ed00ee8d4d5813a43
  designer_said: register_contact/rule.valid_names: confirmed in the package, from the CR register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 9159d5426e67d82e4000136f877f9494c5968976176b0bc00d9389fa4a311634
  designer_said: register_contact/rule.valid_email: confirmed in the package, from the CR register_contact/current_email, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 7be201a5d8e8ed9e31d59483dfa3f68482a3946ec972647928c1af49b4bbbfa1
  designer_said: change_contact_email/rule.valid_email: confirmed in the package, from the CR change_contact_email/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 2e4ac92550470100c55c6fb6407736e0a1d375cde2c19f4e6847e3cdfab4d9a2
  designer_said: register_contact/rule.required_entries (decision), register_contact/rule.valid_names (decision), register_contact/rule.valid_email (decision), change_contact_email/rule.valid_email (decision): confirmed in the package, from the CR change_contact_email/rule.valid_email; register_contact/current_email, register_contact/rule.valid_email; register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries; register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: event.contact_registered: confirmed in the package, from the CR event.contact_registered, register_contact/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: event.contact_viewed: confirmed in the package, from the CR event.contact_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: event.contacts_listed: confirmed in the package, from the CR event.contacts_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: event.contact_forgotten: confirmed in the package, from the CR event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: event.person_verified: confirmed in the package, from the CR event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: bdecbd31e7f9e8b20fa8ab0db99b466292a3d6fc92dbcffd7aefb2e196142cfa
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision): confirmed in the package, from the CR event.contact_email_changed; event.contact_forgotten; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7533c4c9429cfeb06c23659bb0f723c2d39b79be9edb8d7602860d1335fa3150
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cc086eb541d410cf1b63271c10166a1185e1b36a54b215c94ce50f7b7a96c02f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 480a37011cf4ca4f4b20771a762ac08cb87cc6c9baa7f8b9875948a0c31a0235
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 953f1e18695bc1076ae502c08d3984fbd42b3897656d79f6e29910c79101ee7a
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR change_contact_email/case.changes_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5e52505868eadee40dcc1f26f74b66f29995f00f60de3c87595410f8e4b38947
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR change_contact_email/case.email_taken, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bfc11d8790900847bb71a6eec85ae910f9c16bc48f0d65e687e50451613eb41d
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8572b1c5368ca58fb8f8a294f8bc4a6a3f8bcf6571cb0751b84e21664e9609a6
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2e48aaa7d003e483aae5e4f7afd478d3508259e9c1388b818f2b18857aba4edb
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a4025557641a479d170be5953ffd386ac056cdbf00c2a5beabb02a61cfdc08ab
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR forget_contact/case.person_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 385c3e3d6b14d71ee7e8db91a412b3e813c81e5dcb1de1f41df33909fca61239
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6729580a6b1984dfaaf949c503e9e3f4d2359a8124dac5550144be8a5847b787
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9fa19eadf7a4f78e5a42702edfc073c5421b57757863b444290cf4d4d2e120a1
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR forget_contact/case.administrator_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0a021693ccf46cba0bbd7f5c5ff341208802c20523e91e96645736425f71f24e
  designer_said: verify_person/case.registered: confirmed in the package, from the CR verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5187fc77d75f2ddab3ddc19fb7bbeb0cb8fe9a5ccaff9c874d474c9ca9c63dfb
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision): confirmed in the package, from the CR change_contact_email/case.changes_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; change_contact_email/case.email_taken, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; forget_contact/case.administrator_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; forget_contact/case.person_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 3e81db618c72f4153d21859bd7f891e14f4edbba77fb1fd9c5d4c15d39d275f9
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared; record.contact.stage, transition.forget, transition.register, transition.change_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 6bd3e9388ad333245622ca6b325fc0e0a6f922af76b89a1d9d620ca675393256
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared; record.contact.stage, transition.forget, transition.register, transition.change_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-2
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-3
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-4
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: e6a57c1dcb07322e0641d2c8c2b46a7ab843078b88cf9327a7c4259227dc7205
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries, policy.on_refusal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 0d76fd385e59b1b1d223201f37ed265369b37e5ef6c4aed61198475c657b2ff1
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries, policy.on_refusal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: term.contact: confirmed in the package, from the CR term.contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: term.first_name: confirmed in the package, from the CR register_contact/first_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: term.middle_name: confirmed in the package, from the CR register_contact/middle_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: term.last_name: confirmed in the package, from the CR register_contact/last_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: term.current_email: confirmed in the package, from the CR term.current_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: term.registration_email: confirmed in the package, from the CR term.registration_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: term.web_wallet: confirmed in the package, from the CR register_contact/web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 7522a3ccf3e317e9cd1888364a18682cfa2b6e5a936fa70a1beef8edd5355fb7
  designer_said: term.stage: confirmed in the package, from the CR record.contact.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: term.forget: confirmed in the package, from the CR term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: term.kyc: confirmed in the package, from the CR term.kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: term.verify: confirmed in the package, from the CR term.verify
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 9f0b1a80a159cfd7e6b70cebd239514f54404e3f9b4d105372093d32ed3bc11f
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision): confirmed in the package, from the CR record.contact.stage; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.forget; term.kyc; term.registration_email; term.verify; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
