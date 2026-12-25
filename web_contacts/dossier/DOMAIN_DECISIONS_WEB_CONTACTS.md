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
- question: P-2
  cr: 1
  answer_digest: bfb06299de25f61414f7a5ae23f4f85514f919beacf08e2742c462907bcf7dec
  designer_said: profile.problem: confirmed in the package, from the CR CR_1:scope.change, CR_1:scope.later, CR_1:scope.first_response, CR_1:purpose.same_as_before, CR_1:policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ec4cbecad41bd0e1c3decffdaf32bf7f05a553b8dc45c364b2cd8aed927c2a93
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any; CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 1
  answer_digest: ffa711648b4027e3d8e68b6b2e6cdda31c225ad10184b113b9830a8da352f819
  designer_said: profile.authority: confirmed in the package, from the CR CR_1:scope.authority
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: actor.person: confirmed in the package, from the CR actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: actor.member_domain: confirmed in the package, from the CR actor.member_domain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 2fa530d9e21a246f60a18a54e53dcc4a004e418681896bfa311f78ab0c474506
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision): confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members; actor.contacts_administrator; actor.member_domain; actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8f74785eeafcb8c32bf5b49f483b3f27399b45cafd1139e438a711d9524ddf36
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: e85fd24802a88032f0dde5bcd7442e992a7e80ca705745f1db910386c04f5259
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c25865fb1145b520dc0cf5dc8c236c1c39d662776e33558080ab0406d5d937a4
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 154fa65f572927c7791237ad1cfdc7b4867a71d59b1fc4d84c4163fe7c5be8bf
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: ec9112fa8219fa29992f4feb44d9d625e531cd0e1ea17eb9201943889c94d922
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a37d7700667bc6127370a7501e97e0a503a798eb7b3a1a62569c8ddf69d0d727
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 2fd0ae71602fbcaf562e274b46e3ab339b447c7c3a8c2dac20191620490789b7
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 14776f27a7e9e630fb9f6713e76524e3aa8401ab1374adbe9b35e23918733745
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 4fd818c3cb525495d26f92af18f31d9bc4e68604aa5c3dec3dda71cd5da338c8
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any; CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 6f3e5d0b25fd73a7b39c09073c1cbf512d121a627060e44790755b2838f0219f
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any; CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 33376f1148a3b2515f4cade2411bb0a999ac2dac05b3b883daddbd83b1691804
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: d43d92111a434a56d33d57bb88e195eea2bebdb0274f53101fa12765b0f01a52
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 90aea3de018f190ee859b0c1cf4c6f9f0dcbeeb06ffa678178cca86d5d3a5cde
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 83285f1eea270f64cd75656fb91340cd606336324c0e5660e947d406b5f853ff
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 57baae48918fb50ccc3b4834cbbf8c3d25d8a85dab52bfac529dfe127d79548e
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 0810be84fe7ef3b07442b54d09c3dc934d72e3e1278038dc2b741da08fea0a8f
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.pending_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.forget_any; CR_1:workflow.give_address, CR_1:give_address/input.start, CR_1:give_address/contact, CR_1:give_address/rule.permission, CR_1:give_address/end.given, CR_1:give_address/end.not_pending, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:privacy.address; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.new_stages; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed; purpose.single_source, actor.member_domain, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: event.contact_registered: confirmed in the package, from the CR event.contact_registered, register_contact/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: event.contact_viewed: confirmed in the package, from the CR event.contact_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: event.contacts_listed: confirmed in the package, from the CR event.contacts_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: event.contact_forgotten: confirmed in the package, from the CR event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: event.person_verified: confirmed in the package, from the CR event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: event.registration_completed: confirmed in the package, from the CR CR_1:event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR CR_1:event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR CR_1:event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR CR_1:event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR CR_1:event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR CR_1:event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 642ea8b21f5f732104b5d35c0ffd515ebf2bfffe7ce24a5c6bd0a068bba39a93
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision): confirmed in the package, from the CR CR_1:event.address_given; CR_1:event.non_delivery_confirmed; CR_1:event.notice_failed; CR_1:event.notice_retried; CR_1:event.notice_uncertain; CR_1:event.registration_completed; event.contact_email_changed; event.contact_forgotten; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 7533c4c9429cfeb06c23659bb0f723c2d39b79be9edb8d7602860d1335fa3150
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cc086eb541d410cf1b63271c10166a1185e1b36a54b215c94ce50f7b7a96c02f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 480a37011cf4ca4f4b20771a762ac08cb87cc6c9baa7f8b9875948a0c31a0235
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 66bd3d05ee9e3d65b3fdecbbedc35f2c8daac65a34bff7fe4fc700bc34a9a5f2
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e7545f714f43fd32cc0858d1a003bc049e370c9897bea3e270be851cc2378794
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 7bcec4d74a2d110bd4b4474533582b67cc893f3fee0b23da61a0c7f23a2fe67a
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8572b1c5368ca58fb8f8a294f8bc4a6a3f8bcf6571cb0751b84e21664e9609a6
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 15210cfbaa97fa165bfe448c629f8245bab3a97494c3c2c9de4d973cce5619be
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fb89f3516e495983e64d9fda3df2ec993025999e29e4d91b0e253a6ee66f6bc8
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 385c3e3d6b14d71ee7e8db91a412b3e813c81e5dcb1de1f41df33909fca61239
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4b04ee3cfd3c96bdaf10cfa1d2fc2074432c175aca5314f5511f10169b1bc9eb
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: edad438a976cfd039dedd17125ee017de311e8e424336ec9727c93903c671355
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b04e4379f32bf1fd58d60f5afcb3c53fc3e199d34cc17be2a060c4d4c0bdf215
  designer_said: verify_person/case.registered: confirmed in the package, from the CR CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c5964292577afa2ab5bd002e3e44fcf022962b047324d314017bec6b0905c1c4
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1a0f9670ee16b8f6f228e4aebd7b1010160101812584efcbe0f19f9d6ac67ce9
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2254dd06ccbf47aada0f789dea378fe9f1178cbc8a5251bfddf16370059821be
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: eb19caf360fb50f5de20229beb9f0262b537d4ea5b34fb8555be12a4e078afbe
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fdb6123260201700c1ae15d35d922041c738493a42ad86b8bde6414feeb762cf
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c2b352d249438f7a4d2b04ddc6ffde5f0341b08a0df3c9a5baaa922ba4f537a4
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 37638bcd92147195e0fe4306a7d4669f0cc867b8b9e49ecb492db24738441cfb
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bc3f091645efc904ceb2daa44ec4d1c44bfdd6a5afb76b90a39e7e30e67cf852
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bcd8785d5f11043f0ccc0cc51236e4826da0d364364c71dee6c51ce1a9a71662
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f3d3d10b4d2da02af11cb849f78d9424c1308604a5d12349d9d99ffa6ba94529
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f85d8ed1ed57c5ed4d461061b2ff7b492da39aa3a93fe5b4d8fcbedd5e35f57c
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 711d972171bf6bca729012119bdccda9dc226b0f7d8d129867b5deb4ecc4aebf
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fb38376fa054d38aee2d91fa1d3f437737c3369618c8f2a74df196b1cbb2db60
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2775faa0f2ba493b5dc092d54bf4feb3bb6d3b785570261573619b96ccb70d4a
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision): confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR CR_1:workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: listener.notice_sent: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: listener.no_address: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: listener.notice_refused: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 8a723eb4e6b8bf5de8427dee83045490acd8ba443449a755258650d1f6ebc71e
  designer_said: listener.address (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once; CR_1:workflow.fail_notice, CR_1:policy.settles_once; CR_1:workflow.give_address; CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: 43c2a5ca2e03cc415d8be76c68f2f7243b8b4108d2a08679a48240ac3733325d
  designer_said: deadline.notice: confirmed in the package, from the CR CR_1:fail_notice/input.start, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: b274164c9e4707a27c63f29ca2db7f647f756541a53824af9e06d54fe0e350bb
  designer_said: deadline.notice: confirmed in the package, from the CR CR_1:fail_notice/input.start, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 601a13b1235f8135ad0643f40321e59bcf87f31c87047d26509359f9488d07a7
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_1:policy.new_stages, CR_1:policy.migration, CR_1:policy.upkeep_from_registered, CR_1:workflow.change_contact_email, CR_1:workflow.verify_person, CR_1:verify_person/step.registered_only, CR_1:transition.await_notice, CR_1:transition.complete, CR_1:transition.fail, CR_1:transition.uncertain, CR_1:transition.retry, CR_1:transition.confirm, CR_1:transition.forget_any; policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: ec23f8ea11afd29319980a38a1ff952cc0bc3aa14218616f30c015b044ecb80f
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_1:policy.new_stages, CR_1:policy.migration, CR_1:policy.upkeep_from_registered, CR_1:workflow.change_contact_email, CR_1:workflow.verify_person, CR_1:verify_person/step.registered_only, CR_1:transition.await_notice, CR_1:transition.complete, CR_1:transition.fail, CR_1:transition.uncertain, CR_1:transition.retry, CR_1:transition.confirm, CR_1:transition.forget_any; policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: c793f588c9d4e35806b12797a8470fa2624cad0fe93bda9ff835f96013e82c72
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 42a34cd1d86bd960c60cd7e8431855e87b8c81291c095ad3ef0b9c023e9cb8db
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: service.address: confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 809cae873ba03a6eafa2e191523a384c0adabe5798cd5499da2c91bd24542ebb
  designer_said: service.address: confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: term.contact: confirmed in the package, from the CR term.contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: term.first_name: confirmed in the package, from the CR register_contact/first_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: term.middle_name: confirmed in the package, from the CR register_contact/middle_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: term.last_name: confirmed in the package, from the CR register_contact/last_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: term.current_email: confirmed in the package, from the CR term.current_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: term.registration_email: confirmed in the package, from the CR term.registration_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: term.web_wallet: confirmed in the package, from the CR register_contact/web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: d1491366030fec73049aac2d508f317b4e7c3326fe68893c2bc774571f3ce40f
  designer_said: term.stage: confirmed in the package, from the CR CR_1:term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: term.forget: confirmed in the package, from the CR term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: term.kyc: confirmed in the package, from the CR term.kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: term.verify: confirmed in the package, from the CR term.verify
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: term.notice: confirmed in the package, from the CR CR_1:term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: term.reference: confirmed in the package, from the CR CR_1:term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 7d747b0f4b3f1fbfd1b30e7e60359d6f77a1595d339bfb22a44d46245d1904e3
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision), term.notice (decision), term.reference (decision): confirmed in the package, from the CR CR_1:term.notice; CR_1:term.reference; CR_1:term.stage; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.forget; term.kyc; term.registration_email; term.verify; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 2
  answer_digest: a87ab39ce7c2cdfa7f4cd5285d82c3046774c3f3efc73af208e70d05b69917aa
  designer_said: profile.problem: confirmed in the package, from the CR CR_2:scope.change, CR_2:scope.later, CR_2:policy.enroll, CR_2:policy.forget_reaches_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 5367c5c7f3c3b3f1b743f28093c2c42e1f5013269fb5e06734200df63a6e9e6e
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 881111c05c4ded0b5b0459cc18eb6aff0c0f61fc15be00e7d3afbe8784cddbbe
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: actor.person: confirmed in the package, from the CR actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: actor.member_domain: confirmed in the package, from the CR actor.member_domain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: be769b81491be332a0901880cb6d380d0b8c3745517863cf57100b9942d7259e
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_2:actor.web_wallet, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: f851934b26c75a1a338d5a458ff3fb543a657c728a67baa05c00aef6d7d946e2
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision), actor.web_wallet (decision): confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members; CR_2:actor.web_wallet, CR_2:privacy.member_requests; actor.contacts_administrator; actor.member_domain; actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 8f74785eeafcb8c32bf5b49f483b3f27399b45cafd1139e438a711d9524ddf36
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: e85fd24802a88032f0dde5bcd7442e992a7e80ca705745f1db910386c04f5259
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: c25865fb1145b520dc0cf5dc8c236c1c39d662776e33558080ab0406d5d937a4
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 154fa65f572927c7791237ad1cfdc7b4867a71d59b1fc4d84c4163fe7c5be8bf
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: ec9112fa8219fa29992f4feb44d9d625e531cd0e1ea17eb9201943889c94d922
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: a37d7700667bc6127370a7501e97e0a503a798eb7b3a1a62569c8ddf69d0d727
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 2fd0ae71602fbcaf562e274b46e3ab339b447c7c3a8c2dac20191620490789b7
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 14776f27a7e9e630fb9f6713e76524e3aa8401ab1374adbe9b35e23918733745
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 5ae9b60bcd57b5be4b8bbcc05813d8c49621cb74060add2bacf62d296448ab33
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 6dc5c068feb805718153c85a44eb2ec38a2e36b8e4d8883b4bb389c43c92604a
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 13b9848bc4c4825d1f11a406ec9569c46874d5f5c2ef4fd7e4cac274c0696537
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 72e928064e59d61c8b96de8c7dfc9a398843fccae0942989dc4ae8e48b24a539
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 72dc8ee0936169ed82ed3577b9584a6522617ecd862bca1bf291408c2cd74c25
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 6ee56760360415b64dc5e99ddb09614f4ad438f18a898ef21a526434f8dd15e2
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 31f849c079a6b6410a3eaaf81c1cb19a1e089dbcbdbb8c2a9e0bfc803dcacc2e
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 2
  answer_digest: a6495657865d23cd1a498654261ad5f5d58667a26393d9f4ee43d80278387c7d
  designer_said: profile.federations: confirmed in the package, from the CR CR_2:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 2
  answer_digest: c51c1310ff37e1963cc6ca665f795d5057103a6cb27ab0d8eaaa2025107ec95a
  designer_said: profile.federations: confirmed in the package, from the CR CR_2:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 522b8f2cbd1b2519ca039d23e5387a7a7c53c163d189e25ad5d09301a8f7799a
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 11aecb4586e6427aa0a7dca74d314a5cd5625ed0473aaf719611ae36f0baa2f4
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: c64b7cac75d6a045a2094862bc85e942e8a7e612fac0e120524c2ffa78d043c8
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: event.contact_registered: confirmed in the package, from the CR event.contact_registered, register_contact/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: event.contact_viewed: confirmed in the package, from the CR event.contact_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: event.contacts_listed: confirmed in the package, from the CR event.contacts_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: event.contact_forgotten: confirmed in the package, from the CR event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: event.person_verified: confirmed in the package, from the CR event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: event.registration_completed: confirmed in the package, from the CR CR_1:event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR CR_1:event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR CR_1:event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR CR_1:event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR CR_1:event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR CR_1:event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: event.kyc_accepted: confirmed in the package, from the CR CR_2:event.kyc_accepted
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: event.kyc_rejected: confirmed in the package, from the CR CR_2:event.kyc_rejected
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: event.pseudonym_given: confirmed in the package, from the CR CR_2:event.pseudonym_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: event.wallet_notice_requested: confirmed in the package, from the CR CR_2:event.wallet_notice_requested
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: event.wallet_notice_sent: confirmed in the package, from the CR CR_2:event.wallet_notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 6027f09820bb96074eb559e1b5630ac90c9b71c9bc2aeaee0040a72f1c98418d
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision), event.kyc_accepted (decision), event.kyc_rejected (decision), event.pseudonym_given (decision), event.wallet_notice_requested (decision), event.wallet_notice_sent (decision): confirmed in the package, from the CR CR_1:event.address_given; CR_1:event.non_delivery_confirmed; CR_1:event.notice_failed; CR_1:event.notice_retried; CR_1:event.notice_uncertain; CR_1:event.registration_completed; CR_2:event.kyc_accepted; CR_2:event.kyc_rejected; CR_2:event.pseudonym_given; CR_2:event.wallet_notice_requested; CR_2:event.wallet_notice_sent; event.contact_email_changed; event.contact_forgotten; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 7533c4c9429cfeb06c23659bb0f723c2d39b79be9edb8d7602860d1335fa3150
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: cc086eb541d410cf1b63271c10166a1185e1b36a54b215c94ce50f7b7a96c02f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 480a37011cf4ca4f4b20771a762ac08cb87cc6c9baa7f8b9875948a0c31a0235
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 66bd3d05ee9e3d65b3fdecbbedc35f2c8daac65a34bff7fe4fc700bc34a9a5f2
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: e7545f714f43fd32cc0858d1a003bc049e370c9897bea3e270be851cc2378794
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 7bcec4d74a2d110bd4b4474533582b67cc893f3fee0b23da61a0c7f23a2fe67a
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8572b1c5368ca58fb8f8a294f8bc4a6a3f8bcf6571cb0751b84e21664e9609a6
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 15210cfbaa97fa165bfe448c629f8245bab3a97494c3c2c9de4d973cce5619be
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fb89f3516e495983e64d9fda3df2ec993025999e29e4d91b0e253a6ee66f6bc8
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 385c3e3d6b14d71ee7e8db91a412b3e813c81e5dcb1de1f41df33909fca61239
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 4b04ee3cfd3c96bdaf10cfa1d2fc2074432c175aca5314f5511f10169b1bc9eb
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: edad438a976cfd039dedd17125ee017de311e8e424336ec9727c93903c671355
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b04e4379f32bf1fd58d60f5afcb3c53fc3e199d34cc17be2a060c4d4c0bdf215
  designer_said: verify_person/case.registered: confirmed in the package, from the CR CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c5964292577afa2ab5bd002e3e44fcf022962b047324d314017bec6b0905c1c4
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1a0f9670ee16b8f6f228e4aebd7b1010160101812584efcbe0f19f9d6ac67ce9
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2254dd06ccbf47aada0f789dea378fe9f1178cbc8a5251bfddf16370059821be
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: eb19caf360fb50f5de20229beb9f0262b537d4ea5b34fb8555be12a4e078afbe
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fdb6123260201700c1ae15d35d922041c738493a42ad86b8bde6414feeb762cf
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c2b352d249438f7a4d2b04ddc6ffde5f0341b08a0df3c9a5baaa922ba4f537a4
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 37638bcd92147195e0fe4306a7d4669f0cc867b8b9e49ecb492db24738441cfb
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: bc3f091645efc904ceb2daa44ec4d1c44bfdd6a5afb76b90a39e7e30e67cf852
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: bcd8785d5f11043f0ccc0cc51236e4826da0d364364c71dee6c51ce1a9a71662
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f3d3d10b4d2da02af11cb849f78d9424c1308604a5d12349d9d99ffa6ba94529
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f85d8ed1ed57c5ed4d461061b2ff7b492da39aa3a93fe5b4d8fcbedd5e35f57c
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 711d972171bf6bca729012119bdccda9dc226b0f7d8d129867b5deb4ecc4aebf
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fb38376fa054d38aee2d91fa1d3f437737c3369618c8f2a74df196b1cbb2db60
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 77bb41ccc39bbeda5c3dd4d21b390cdd803b575ad510a134d214dce889efe976
  designer_said: accept_kyc/case.administrator_accepts: confirmed in the package, from the CR CR_2:accept_kyc/case.administrator_accepts, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 97fff8fddd6f79fd49578c5be9b1a6fd3ed9f604d02a78cc5024eaf92e5e799a
  designer_said: accept_kyc/case.person_may_not_accept: confirmed in the package, from the CR CR_2:accept_kyc/case.person_may_not_accept, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 0551bc48db1b664caedec11af13c9ee29313fbbe0f68049dbb22e0262002c2f0
  designer_said: forget_contact/case.kyc_accepted: confirmed in the package, from the CR CR_2:forget_contact/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: e3cc24727d0fe368214ac6a69f6568518d716ff263f61dc12656fe2273c140ef
  designer_said: verify_person/case.kyc_accepted: confirmed in the package, from the CR CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c8467f1746eed47bac1d6f0d41e319c198bc51bbe6fc239a93329c16c462c994
  designer_said: reject_kyc/case.administrator_rejects: confirmed in the package, from the CR CR_2:reject_kyc/case.administrator_rejects, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2fabc37c8e994b056a2cf375c32e8dac5668a905db0f000c81f8e795c2443a3a
  designer_said: reject_kyc/case.person_may_not_reject: confirmed in the package, from the CR CR_2:reject_kyc/case.person_may_not_reject, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a14d23d86c88d6a1c5fe6b1c91b675e511436c9d90c7cdb8bf7be2f7195764b1
  designer_said: verify_person/case.kyc_rejected: confirmed in the package, from the CR CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: eb0d57e50945a666e227ee66676edb55e5cf4549fa4b82d08f92c3080f6e1859
  designer_said: forget_contact/case.kyc_rejected: confirmed in the package, from the CR CR_2:forget_contact/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 6a83be058bdfc39b8b1ca6149be95dcaf0928e85e57e1e33d63f73fe02c53309
  designer_said: give_pseudonym/case.kyc_accepted: confirmed in the package, from the CR CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 75e23b393d633562cbc873b27eaa0cf773133a86e1516d713aaa6e0af27dbe43
  designer_said: give_pseudonym/case.person_may_not_ask: confirmed in the package, from the CR CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 58f20512072287b7568b5283dfc5c2efafeb1717da02c1bef57cefa0a5790b88
  designer_said: request_wallet_notice/case.user_enrolled: confirmed in the package, from the CR CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 4f295ee5ac0fc65dde9a5e6df363274b56cbaec56d26a13fdd6e4ad467ed4f54
  designer_said: request_wallet_notice/case.person_may_not_request: confirmed in the package, from the CR CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b8ffae5124bc3c659b1b37597d7df5682c531718662fb3d45aa9734ff299b0b6
  designer_said: complete_wallet_notice/case.notice_sent: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: ae341a14b54b56b22ded245791f2f8e79dd7bf028f766d93f9373c2f4d140759
  designer_said: complete_wallet_notice/case.person_may_not_complete: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 53706bc4c1a0d24e9c729242c9ad1dc4c621af43fe55aa798f1ebaf20d647b61
  designer_said: give_address/case.wallet_notice_pending: confirmed in the package, from the CR CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 91b809abd2d994442bca516f0612e628dd5d38893a36cfe5c153aa7985203837
  designer_said: give_pseudonym/case.wallet_holder: confirmed in the package, from the CR CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 111bcd3b018dc1c53c5e648a51326e3b78a6432b049ef76df5e9fe3869c715ef
  designer_said: forget_contact/case.wallet_holder: confirmed in the package, from the CR CR_2:forget_contact/case.wallet_holder, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 84037e1b696b406a0695c029db1a78a45702949867f96df0b4452128d179af20
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), accept_kyc/case.administrator_accepts (decision), accept_kyc/case.person_may_not_accept (decision), forget_contact/case.kyc_accepted (decision), verify_person/case.kyc_accepted (decision), reject_kyc/case.administrator_rejects (decision), reject_kyc/case.person_may_not_reject (decision), verify_person/case.kyc_rejected (decision), forget_contact/case.kyc_rejected (decision), give_pseudonym/case.kyc_accepted (decision), give_pseudonym/case.person_may_not_ask (decision), request_wallet_notice/case.user_enrolled (decision), request_wallet_notice/case.person_may_not_request (decision), complete_wallet_notice/case.notice_sent (decision), complete_wallet_notice/case.person_may_not_complete (decision), give_address/case.wallet_notice_pending (decision), give_pseudonym/case.wallet_holder (decision), forget_contact/case.wallet_holder (decision): confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_2:accept_kyc/case.administrator_accepts, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults; CR_2:accept_kyc/case.person_may_not_accept, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults; CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:forget_contact/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:forget_contact/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:forget_contact/case.wallet_holder, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults; CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:reject_kyc/case.administrator_rejects, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults; CR_2:reject_kyc/case.person_may_not_reject, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults; CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR CR_1:workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: listener.notice_sent: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: listener.no_address: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: listener.notice_refused: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: listener.pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: listener.user_enrolled: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 9bebe41938438b7b2d8e406986199813ec4d401167f6b4496859c7b85d745ebd
  designer_said: listener.wallet_notice_sent: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 337d0071aabc1be2fbf6b3ddabf8d3a37ddb6fdd7d1150f6b9d29780518717ae
  designer_said: listener.address (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision), listener.pseudonym (decision), listener.user_enrolled (decision), listener.wallet_notice_sent (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once; CR_1:workflow.fail_notice, CR_1:policy.settles_once; CR_1:workflow.give_address; CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once; CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym; CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 6393f8f4577ac934edd7c6405e59f9eb7f7065d64cecbf27d55fc82a12790b51
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_2:policy.new_stages, CR_2:policy.counts_as_registered, CR_2:transition.accept, CR_2:transition.reject, CR_2:transition.wallet_notice, CR_2:transition.wallet_holder, CR_2:transition.forget_any; policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 3ecffe57bd1719e7a9fdc14aad3c450761cd45cd05dcc9897269d91f7ec7a24b
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_2:policy.new_stages, CR_2:policy.counts_as_registered, CR_2:transition.accept, CR_2:transition.reject, CR_2:transition.wallet_notice, CR_2:transition.wallet_holder, CR_2:transition.forget_any; policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 98f761dc9d9bfde44066c0a6f88de75c829275f927fb035c858c9dfbfa0f29c9
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_2:policy.wallet_replies, CR_2:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 916416028b5351833fe18c8c1a0fce0ede522c2a60ac5c5e5241f62ed7c4911d
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_2:policy.wallet_replies, CR_2:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: service.address: confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: c64bd8ccf52870bc76c5f00673bd319ca05d03f3908e49c914c63468fe692695
  designer_said: service.pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym, CR_2:privacy.pseudonym, CR_2:setting.pseudonym_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: ea6a8fe56f4e07e7fbb5df153a1f5aa1ed6ff15b4f0ba6c01ba71272c6ec0475
  designer_said: service.address (decision), service.pseudonym (decision): confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait; CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym, CR_2:privacy.pseudonym, CR_2:setting.pseudonym_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: term.contact: confirmed in the package, from the CR term.contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: term.first_name: confirmed in the package, from the CR register_contact/first_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: term.middle_name: confirmed in the package, from the CR register_contact/middle_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: term.last_name: confirmed in the package, from the CR register_contact/last_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: term.current_email: confirmed in the package, from the CR term.current_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: term.registration_email: confirmed in the package, from the CR term.registration_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: term.web_wallet: confirmed in the package, from the CR register_contact/web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 56675cdc9a5accb5dc6a611f26fde1ca0b895c1ddbd0f70c5841ebe69071dc67
  designer_said: term.stage: confirmed in the package, from the CR CR_2:term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: term.forget: confirmed in the package, from the CR term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: term.kyc: confirmed in the package, from the CR term.kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: term.verify: confirmed in the package, from the CR term.verify
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: term.notice: confirmed in the package, from the CR CR_1:term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: term.reference: confirmed in the package, from the CR CR_1:term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: term.kyc_grounds: confirmed in the package, from the CR CR_2:term.kyc_grounds
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: dcebf1ca14a398c133b1d569cb391ccada29d1ba98e648043b54de58ae60399b
  designer_said: term.pseudonym: confirmed in the package, from the CR CR_2:term.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: f395ab80931ec40e65296616fac8887900aed0176da0086dd3a5637c33b8d5a0
  designer_said: term.wallet_holder: confirmed in the package, from the CR CR_2:term.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 1827757724c862cb252e2856f73ab9b4917c61260c228fc6db9d3a1cf6778798
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision), term.notice (decision), term.reference (decision), term.kyc_grounds (decision), term.pseudonym (decision), term.wallet_holder (decision): confirmed in the package, from the CR CR_1:term.notice; CR_1:term.reference; CR_2:term.kyc_grounds; CR_2:term.pseudonym; CR_2:term.stage; CR_2:term.wallet_holder; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.forget; term.kyc; term.registration_email; term.verify; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 3
  answer_digest: de646194b24f1fb9ec7ba98f9fe919b038790839c03a361183d9c9f460030dfb
  designer_said: profile.problem: confirmed in the package, from the CR CR_3:scope.change, CR_3:scope.later
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 5367c5c7f3c3b3f1b743f28093c2c42e1f5013269fb5e06734200df63a6e9e6e
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: bda87da81c51be4322a20dd03f4d6760f2c82be77a4b34549b89fdaa2c1ecd79
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: edd7cd44b6990262b705506a845eba9ce83866e9eb47a70a806dbf3d4c084391
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: actor.person: confirmed in the package, from the CR actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: actor.member_domain: confirmed in the package, from the CR actor.member_domain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: be769b81491be332a0901880cb6d380d0b8c3745517863cf57100b9942d7259e
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_2:actor.web_wallet, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: b4b1ad2338e037b7e905b83313f40fd1016c641535c70a84c3779b954aaeb95b
  designer_said: actor.web_shop: confirmed in the package, from the CR CR_3:actor.web_shop, CR_3:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 73bd9c0021dd50e6882bc8ac52306320a7b25d401179083c4a77fcf1301f60b6
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision), actor.web_wallet (decision), actor.web_shop (decision): confirmed in the package, from the CR CR_1:actor.web_mail_client, CR_1:privacy.other_members; CR_2:actor.web_wallet, CR_2:privacy.member_requests; CR_3:actor.web_shop, CR_3:policy.shop_reaches; actor.contacts_administrator; actor.member_domain; actor.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 8f74785eeafcb8c32bf5b49f483b3f27399b45cafd1139e438a711d9524ddf36
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: e85fd24802a88032f0dde5bcd7442e992a7e80ca705745f1db910386c04f5259
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: c25865fb1145b520dc0cf5dc8c236c1c39d662776e33558080ab0406d5d937a4
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 154fa65f572927c7791237ad1cfdc7b4867a71d59b1fc4d84c4163fe7c5be8bf
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: ec9112fa8219fa29992f4feb44d9d625e531cd0e1ea17eb9201943889c94d922
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: a37d7700667bc6127370a7501e97e0a503a798eb7b3a1a62569c8ddf69d0d727
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2fd0ae71602fbcaf562e274b46e3ab339b447c7c3a8c2dac20191620490789b7
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 14776f27a7e9e630fb9f6713e76524e3aa8401ab1374adbe9b35e23918733745
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 5ae9b60bcd57b5be4b8bbcc05813d8c49621cb74060add2bacf62d296448ab33
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 6dc5c068feb805718153c85a44eb2ec38a2e36b8e4d8883b4bb389c43c92604a
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 13b9848bc4c4825d1f11a406ec9569c46874d5f5c2ef4fd7e4cac274c0696537
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 72e928064e59d61c8b96de8c7dfc9a398843fccae0942989dc4ae8e48b24a539
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 72dc8ee0936169ed82ed3577b9584a6522617ecd862bca1bf291408c2cd74c25
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: c8395753f7a3fe47f98642b346b3525652f28a3c872ce5e8a18e45c25ab6982d
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: c2b9c37bc8ce400c5fedde14108f54760980f9f4476cfae6bb9c1a7fe45c8fd2
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 15c747519876a3adc40466f5820b055bb2642b10bb1dd8d4f14a532a8981f34a
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: eaf5de336a746f27468f471ec24e7454362c6e13cf88e8822908497509825587
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: 3fc8633a2045006f648ae14856baf50ec5c206898e0510e75304b950c09bd56d
  designer_said: profile.federations: confirmed in the package, from the CR CR_3:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: 98e0bae1e548ae77e13d92d092ed4ec2f01b6ee9d6a9f0fac58ef72b8db1d7dd
  designer_said: profile.federations: confirmed in the package, from the CR CR_3:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 522b8f2cbd1b2519ca039d23e5387a7a7c53c163d189e25ad5d09301a8f7799a
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 11aecb4586e6427aa0a7dca74d314a5cd5625ed0473aaf719611ae36f0baa2f4
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: c68062c2e49fbd1d6851aece355d28c19cc4bcaf074596c1c4f0edd356ed98c4
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: f4693c042c00e84eecbc6a7aacebc7256cb1f0cf70459a32df1c094b1aa0fb78
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:complete_registration/input.start, CR_1:complete_registration/contact, CR_1:complete_registration/rule.permission, CR_1:complete_registration/end.completed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.complete; CR_1:workflow.confirm_non_delivery, CR_1:confirm_non_delivery/input.start, CR_1:confirm_non_delivery/contact, CR_1:confirm_non_delivery/rule.permission, CR_1:confirm_non_delivery/end.confirmed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.confirm; CR_1:workflow.fail_notice, CR_1:fail_notice/input.start, CR_1:fail_notice/contact, CR_1:fail_notice/rule.permission, CR_1:fail_notice/end.failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.fail, CR_1:setting.notice_deadline; CR_1:workflow.mark_notice_uncertain, CR_1:mark_notice_uncertain/input.start, CR_1:mark_notice_uncertain/contact, CR_1:mark_notice_uncertain/rule.permission, CR_1:mark_notice_uncertain/end.uncertain, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.settles_once, CR_1:transition.uncertain; CR_1:workflow.register_contact, CR_1:register_contact/step.awaits_notice, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:policy.asks_notice, CR_1:policy.mail_reaches, CR_1:transition.await_notice; CR_1:workflow.retry_notice, CR_1:retry_notice/input.start, CR_1:retry_notice/contact, CR_1:retry_notice/rule.permission, CR_1:retry_notice/end.retried, CR_1:retry_notice/end.not_failed, CR_1:policy.not_authorized, CR_1:policy.reference, CR_1:transition.retry; CR_2:workflow.accept_kyc, CR_2:accept_kyc/input.start, CR_2:accept_kyc/contact, CR_2:accept_kyc/kyc_grounds, CR_2:accept_kyc/rule.permission, CR_2:accept_kyc/end.accepted, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:policy.enroll, CR_2:transition.accept, CR_2:policy.new_stages; CR_2:workflow.complete_wallet_notice, CR_2:complete_wallet_notice/input.start, CR_2:complete_wallet_notice/contact, CR_2:complete_wallet_notice/rule.permission, CR_2:complete_wallet_notice/end.sent, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_holder; CR_2:workflow.forget_contact, CR_2:forget_contact/step.every_stage, CR_2:forget_contact/step.reaches_wallet, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered, CR_2:policy.forget_reaches_wallet, CR_2:transition.forget_any; CR_2:workflow.give_address, CR_2:give_address/step.wallet_notice, CR_2:policy.not_authorized, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:give_pseudonym/input.start, CR_2:give_pseudonym/current_email, CR_2:give_pseudonym/rule.permission, CR_2:give_pseudonym/step.find, CR_2:give_pseudonym/end.given, CR_2:policy.not_authorized, CR_2:policy.pseudonym, CR_2:privacy.pseudonym; CR_2:workflow.list_contacts, CR_2:list_contacts/step.every_stage, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_2:workflow.reject_kyc, CR_2:reject_kyc/input.start, CR_2:reject_kyc/contact, CR_2:reject_kyc/kyc_grounds, CR_2:reject_kyc/rule.permission, CR_2:reject_kyc/end.rejected, CR_2:policy.not_authorized, CR_2:policy.kyc_outside, CR_2:transition.reject, CR_2:policy.new_stages; CR_2:workflow.request_wallet_notice, CR_2:request_wallet_notice/input.start, CR_2:request_wallet_notice/contact, CR_2:request_wallet_notice/rule.permission, CR_2:request_wallet_notice/end.requested, CR_2:policy.not_authorized, CR_2:policy.wallet_notice, CR_2:transition.wallet_notice, CR_2:privacy.member_requests; CR_2:workflow.verify_person, CR_2:verify_person/step.after_kyc, CR_2:policy.not_authorized, CR_2:policy.counts_as_registered; CR_3:workflow.vouch_for_shopper, CR_3:vouch_for_shopper/input.start, CR_3:vouch_for_shopper/current_email, CR_3:vouch_for_shopper/rule.permission, CR_3:vouch_for_shopper/step.find, CR_3:vouch_for_shopper/end.vouched, CR_3:policy.not_authorized, CR_3:policy.own_reference, CR_3:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.replace, policy.email_taken, workflow.change_contact_email, event.contact_email_changed, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/current_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.email_taken, change_contact_email/end.changed; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: event.contact_registered: confirmed in the package, from the CR event.contact_registered, register_contact/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: event.contact_viewed: confirmed in the package, from the CR event.contact_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: event.contacts_listed: confirmed in the package, from the CR event.contacts_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: event.contact_forgotten: confirmed in the package, from the CR event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: event.person_verified: confirmed in the package, from the CR event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: event.registration_completed: confirmed in the package, from the CR CR_1:event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR CR_1:event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR CR_1:event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR CR_1:event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR CR_1:event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR CR_1:event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: event.kyc_accepted: confirmed in the package, from the CR CR_2:event.kyc_accepted
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: event.kyc_rejected: confirmed in the package, from the CR CR_2:event.kyc_rejected
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: event.pseudonym_given: confirmed in the package, from the CR CR_2:event.pseudonym_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: event.wallet_notice_requested: confirmed in the package, from the CR CR_2:event.wallet_notice_requested
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: event.wallet_notice_sent: confirmed in the package, from the CR CR_2:event.wallet_notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 0f3f50a5e6593027d592e621529ea136969b9ce4c09cd2884807a96f670bbdd6
  designer_said: event.shopper_vouched_for: confirmed in the package, from the CR CR_3:event.shopper_vouched_for
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: e8eb18702671db9378bdc3d1ad2a5e829c21ac08b978ee4050737d2a114557cb
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision), event.kyc_accepted (decision), event.kyc_rejected (decision), event.pseudonym_given (decision), event.wallet_notice_requested (decision), event.wallet_notice_sent (decision), event.shopper_vouched_for (decision): confirmed in the package, from the CR CR_1:event.address_given; CR_1:event.non_delivery_confirmed; CR_1:event.notice_failed; CR_1:event.notice_retried; CR_1:event.notice_uncertain; CR_1:event.registration_completed; CR_2:event.kyc_accepted; CR_2:event.kyc_rejected; CR_2:event.pseudonym_given; CR_2:event.wallet_notice_requested; CR_2:event.wallet_notice_sent; CR_3:event.shopper_vouched_for; event.contact_email_changed; event.contact_forgotten; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 7533c4c9429cfeb06c23659bb0f723c2d39b79be9edb8d7602860d1335fa3150
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: cc086eb541d410cf1b63271c10166a1185e1b36a54b215c94ce50f7b7a96c02f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 480a37011cf4ca4f4b20771a762ac08cb87cc6c9baa7f8b9875948a0c31a0235
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 66bd3d05ee9e3d65b3fdecbbedc35f2c8daac65a34bff7fe4fc700bc34a9a5f2
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e7545f714f43fd32cc0858d1a003bc049e370c9897bea3e270be851cc2378794
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 7bcec4d74a2d110bd4b4474533582b67cc893f3fee0b23da61a0c7f23a2fe67a
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 8572b1c5368ca58fb8f8a294f8bc4a6a3f8bcf6571cb0751b84e21664e9609a6
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 15210cfbaa97fa165bfe448c629f8245bab3a97494c3c2c9de4d973cce5619be
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fb89f3516e495983e64d9fda3df2ec993025999e29e4d91b0e253a6ee66f6bc8
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 385c3e3d6b14d71ee7e8db91a412b3e813c81e5dcb1de1f41df33909fca61239
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4b04ee3cfd3c96bdaf10cfa1d2fc2074432c175aca5314f5511f10169b1bc9eb
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: edad438a976cfd039dedd17125ee017de311e8e424336ec9727c93903c671355
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b04e4379f32bf1fd58d60f5afcb3c53fc3e199d34cc17be2a060c4d4c0bdf215
  designer_said: verify_person/case.registered: confirmed in the package, from the CR CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c5964292577afa2ab5bd002e3e44fcf022962b047324d314017bec6b0905c1c4
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 1a0f9670ee16b8f6f228e4aebd7b1010160101812584efcbe0f19f9d6ac67ce9
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2254dd06ccbf47aada0f789dea378fe9f1178cbc8a5251bfddf16370059821be
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: eb19caf360fb50f5de20229beb9f0262b537d4ea5b34fb8555be12a4e078afbe
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fdb6123260201700c1ae15d35d922041c738493a42ad86b8bde6414feeb762cf
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c2b352d249438f7a4d2b04ddc6ffde5f0341b08a0df3c9a5baaa922ba4f537a4
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 37638bcd92147195e0fe4306a7d4669f0cc867b8b9e49ecb492db24738441cfb
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: bc3f091645efc904ceb2daa44ec4d1c44bfdd6a5afb76b90a39e7e30e67cf852
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: bcd8785d5f11043f0ccc0cc51236e4826da0d364364c71dee6c51ce1a9a71662
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f3d3d10b4d2da02af11cb849f78d9424c1308604a5d12349d9d99ffa6ba94529
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f85d8ed1ed57c5ed4d461061b2ff7b492da39aa3a93fe5b4d8fcbedd5e35f57c
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 711d972171bf6bca729012119bdccda9dc226b0f7d8d129867b5deb4ecc4aebf
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fb38376fa054d38aee2d91fa1d3f437737c3369618c8f2a74df196b1cbb2db60
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 77bb41ccc39bbeda5c3dd4d21b390cdd803b575ad510a134d214dce889efe976
  designer_said: accept_kyc/case.administrator_accepts: confirmed in the package, from the CR CR_2:accept_kyc/case.administrator_accepts, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 97fff8fddd6f79fd49578c5be9b1a6fd3ed9f604d02a78cc5024eaf92e5e799a
  designer_said: accept_kyc/case.person_may_not_accept: confirmed in the package, from the CR CR_2:accept_kyc/case.person_may_not_accept, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0551bc48db1b664caedec11af13c9ee29313fbbe0f68049dbb22e0262002c2f0
  designer_said: forget_contact/case.kyc_accepted: confirmed in the package, from the CR CR_2:forget_contact/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e3cc24727d0fe368214ac6a69f6568518d716ff263f61dc12656fe2273c140ef
  designer_said: verify_person/case.kyc_accepted: confirmed in the package, from the CR CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c8467f1746eed47bac1d6f0d41e319c198bc51bbe6fc239a93329c16c462c994
  designer_said: reject_kyc/case.administrator_rejects: confirmed in the package, from the CR CR_2:reject_kyc/case.administrator_rejects, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2fabc37c8e994b056a2cf375c32e8dac5668a905db0f000c81f8e795c2443a3a
  designer_said: reject_kyc/case.person_may_not_reject: confirmed in the package, from the CR CR_2:reject_kyc/case.person_may_not_reject, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a14d23d86c88d6a1c5fe6b1c91b675e511436c9d90c7cdb8bf7be2f7195764b1
  designer_said: verify_person/case.kyc_rejected: confirmed in the package, from the CR CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: eb0d57e50945a666e227ee66676edb55e5cf4549fa4b82d08f92c3080f6e1859
  designer_said: forget_contact/case.kyc_rejected: confirmed in the package, from the CR CR_2:forget_contact/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 6a83be058bdfc39b8b1ca6149be95dcaf0928e85e57e1e33d63f73fe02c53309
  designer_said: give_pseudonym/case.kyc_accepted: confirmed in the package, from the CR CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 75e23b393d633562cbc873b27eaa0cf773133a86e1516d713aaa6e0af27dbe43
  designer_said: give_pseudonym/case.person_may_not_ask: confirmed in the package, from the CR CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 58f20512072287b7568b5283dfc5c2efafeb1717da02c1bef57cefa0a5790b88
  designer_said: request_wallet_notice/case.user_enrolled: confirmed in the package, from the CR CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4f295ee5ac0fc65dde9a5e6df363274b56cbaec56d26a13fdd6e4ad467ed4f54
  designer_said: request_wallet_notice/case.person_may_not_request: confirmed in the package, from the CR CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b8ffae5124bc3c659b1b37597d7df5682c531718662fb3d45aa9734ff299b0b6
  designer_said: complete_wallet_notice/case.notice_sent: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ae341a14b54b56b22ded245791f2f8e79dd7bf028f766d93f9373c2f4d140759
  designer_said: complete_wallet_notice/case.person_may_not_complete: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 53706bc4c1a0d24e9c729242c9ad1dc4c621af43fe55aa798f1ebaf20d647b61
  designer_said: give_address/case.wallet_notice_pending: confirmed in the package, from the CR CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 91b809abd2d994442bca516f0612e628dd5d38893a36cfe5c153aa7985203837
  designer_said: give_pseudonym/case.wallet_holder: confirmed in the package, from the CR CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 111bcd3b018dc1c53c5e648a51326e3b78a6432b049ef76df5e9fe3869c715ef
  designer_said: forget_contact/case.wallet_holder: confirmed in the package, from the CR CR_2:forget_contact/case.wallet_holder, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 862dd20f8f8471f8eab87da54f8b8b61c7e10009b38d1af790633476573ebd95
  designer_said: vouch_for_shopper/case.wallet_holder: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d1efe0c5256546ab110e7e946a7fc78f0741e34d2e2d32d8f824ea0a2c651bfe
  designer_said: vouch_for_shopper/case.only_web_shop: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 75ac760c6dd32e041965388b09fb77296ad2a3844110a94aad532a4e11190351
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), accept_kyc/case.administrator_accepts (decision), accept_kyc/case.person_may_not_accept (decision), forget_contact/case.kyc_accepted (decision), verify_person/case.kyc_accepted (decision), reject_kyc/case.administrator_rejects (decision), reject_kyc/case.person_may_not_reject (decision), verify_person/case.kyc_rejected (decision), forget_contact/case.kyc_rejected (decision), give_pseudonym/case.kyc_accepted (decision), give_pseudonym/case.person_may_not_ask (decision), request_wallet_notice/case.user_enrolled (decision), request_wallet_notice/case.person_may_not_request (decision), complete_wallet_notice/case.notice_sent (decision), complete_wallet_notice/case.person_may_not_complete (decision), give_address/case.wallet_notice_pending (decision), give_pseudonym/case.wallet_holder (decision), forget_contact/case.wallet_holder (decision), vouch_for_shopper/case.wallet_holder (decision), vouch_for_shopper/case.only_web_shop (decision): confirmed in the package, from the CR CR_1:change_contact_email/case.changes_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.email_taken, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:change_contact_email/case.invalid_email, CR_1:testing.after_notice, CR_1:change_contact_email/testing.defaults; CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:confirm_non_delivery/case.administrator_confirms, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:confirm_non_delivery/case.person_may_not_confirm, CR_1:testing.after_notice, CR_1:confirm_non_delivery/testing.defaults; CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:forget_contact/case.administrator_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.changed_email, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_failed, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_uncertain, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.notice_waits, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:forget_contact/case.person_forgets, CR_1:testing.after_notice, CR_1:forget_contact/testing.defaults; CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:retry_notice/case.administrator_retries, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.pending_not_retried, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:retry_notice/case.person_may_not_retry, CR_1:testing.after_notice, CR_1:retry_notice/testing.defaults; CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_2:accept_kyc/case.administrator_accepts, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults; CR_2:accept_kyc/case.person_may_not_accept, CR_2:testing.after_kyc, CR_2:accept_kyc/testing.defaults; CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:forget_contact/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:forget_contact/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:forget_contact/case.wallet_holder, CR_2:testing.after_kyc, CR_2:forget_contact/testing.defaults; CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults; CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:reject_kyc/case.administrator_rejects, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults; CR_2:reject_kyc/case.person_may_not_reject, CR_2:testing.after_kyc, CR_2:reject_kyc/testing.defaults; CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR CR_1:workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: listener.notice_sent: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: listener.no_address: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: listener.notice_refused: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: listener.pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: listener.user_enrolled: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 9bebe41938438b7b2d8e406986199813ec4d401167f6b4496859c7b85d745ebd
  designer_said: listener.wallet_notice_sent: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: c2e7ac53362a9140ddc75e5109c8f9d29d3659b5afd97dca7f0f576d0068df1a
  designer_said: listener.shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 20b518826527b8388fb318497098157006eba52645e0ac18dbabab85d25240f9
  designer_said: listener.address (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision), listener.pseudonym (decision), listener.user_enrolled (decision), listener.wallet_notice_sent (decision), listener.shopper (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once; CR_1:workflow.fail_notice, CR_1:policy.settles_once; CR_1:workflow.give_address; CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once; CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym; CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies; CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 3
  answer_digest: 9ec118ee518df1792e20a0dc1c42c8745b5a3e5148e3c91a13d1d1acbef49df2
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 3
  answer_digest: c57d59f0c92a55bcf9072efca536c9dafebb5393edccb188842cd8658a595f5e
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_3:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: service.address: confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: c64bd8ccf52870bc76c5f00673bd319ca05d03f3908e49c914c63468fe692695
  designer_said: service.pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym, CR_2:privacy.pseudonym, CR_2:setting.pseudonym_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: fb910b257fdadab8ca01d50dec5e06029b3d2c57f10d68edc50a6b8167398372
  designer_said: service.shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches, CR_3:policy.own_reference, CR_3:setting.shopper_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 8d0ceeb93948e4222b70c97c99728f10ff94329979c639d3270c1d5321d8d954
  designer_said: service.address (decision), service.pseudonym (decision), service.shopper (decision): confirmed in the package, from the CR CR_1:scope.address_service, CR_1:workflow.give_address, CR_1:privacy.address, CR_1:setting.address_wait; CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym, CR_2:privacy.pseudonym, CR_2:setting.pseudonym_wait; CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches, CR_3:policy.own_reference, CR_3:setting.shopper_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 4
  answer_digest: 446f8e467e4699b4e0011f74383b994b8d9664aeb06d3dc4bc8b936920faf898
  designer_said: profile.authority: confirmed in the package, from the CR CR_4:scope.owner_principal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 9ed3acde1b8f84123078e99044cb2a530442144033ce7310c759e0bb55535201
  designer_said: actor.person: confirmed in the package, from the CR CR_4:actor.person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: b974506010641c372d68a4df9c66d7cd760bb6ce6eecfef4eabf5ec7bdf7975e
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR CR_4:actor.contacts_administrator, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 0343758e4be75721d4564b18d9a943e7ef828510c284bb0d45508c0319e0a4bd
  designer_said: actor.member_domain: confirmed in the package, from the CR CR_4:actor.member_domain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: e5f58037f64e9b978bf6cc6a67c73c1001128835fea73e9673d0fcd469372749
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_4:actor.web_mail_client, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 2b8c12d6d6a6bd36f19068725c120b31132b2225ae4b41de3500de14d44c35a3
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_4:actor.web_wallet, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 4388fa01f356796f6b13d08694311281db7c83e68e6520bbcb9426f9ce8193af
  designer_said: actor.web_shop: confirmed in the package, from the CR CR_4:actor.web_shop, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 6b7d98a4108ce7976edec8567af875ead41fbb9a6a39e043f82c08ec7f82d766
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision), actor.web_wallet (decision), actor.web_shop (decision): confirmed in the package, from the CR CR_4:actor.contacts_administrator, CR_4:scope.change; CR_4:actor.member_domain, CR_4:scope.change; CR_4:actor.person, CR_4:scope.change; CR_4:actor.web_mail_client, CR_4:scope.change; CR_4:actor.web_shop, CR_4:scope.change; CR_4:actor.web_wallet, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 03e07cdb0a36f4e6edcd1e96a730b01d76d756f6e1b6fd0030e971cf36f8e15f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 2ba718dd040ad57f3cd5dd26588df74b13950b7c1260ea740fa7d6590df19165
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_4:workflow.view_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 5885645151528506b42ec5872f77e554fb688363f685212cb3dd61470c87b241
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 1dd633c5fe8210e99e8a689794e561a3f660af342515bf506bd28f06d5ed798e
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_4:workflow.change_contact_email, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: a2104fed270fb4e8d6758c12adc66634570e9fd43fd96fb31becf2ec08c6d1f3
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_4:workflow.forget_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 1b56173e6f55124d12a5a7b06d38c555ef4105c2a418fde11c7460382c925f79
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: c5b69926812baf59a1544f5f9116157697b7bcc477ecf7b53ff15f627df847f8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 6966083d8cd6f84d39686b3ed7a7044d85451c514fa20544a6c0c2bc8d2c21a4
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 0e94fe4be439592bb5885e4f34b2b2d3293e30c90261bdb1d6363fe8f23abc45
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: efeec8d41a17f625af282c1166db1bbce8ada9ebb820147814c5accf95200834
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_4:workflow.retry_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: acb863f5a78533afbb4a80cec3d6e9015300df8bbfaa8ef79db54981bce04fa0
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_4:workflow.confirm_non_delivery, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 9fe92176926ae81d836f4a1ba36f78484105af850911a27ca581d237a7680f4e
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: fdd9f877e668e46d5ff328c79b3d04934d2f9b23f388e9aa6b21464b76767b4e
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_4:workflow.accept_kyc, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 5243c7ea156efdc3d5091b2fa68a1e6c0045c77c448ce93cddd50c89cefda62f
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_4:workflow.reject_kyc, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: f97aba25594beb58420cbe73ea79fc0e12d5d8a18216c52cec5d1b9c5d30ed80
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 74357ec2555c23eca1d9da40e72bcd13b1b4a615bf7dc01819f79b36a2563708
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 4a08774196d90edc0c545b28372ba1ae0d063edb773fd6c2e49d19d91fdc38ba
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: b69976ab5c1b8a4d8972be69e73b303b993a48118d412de2eab12006fafe5d9c
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: e3828d7279de4cee08937b29557607e6ce55e80ecc598e48110f2249ff8e623f
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_4:workflow.accept_kyc, CR_4:scope.change; CR_4:workflow.change_contact_email, CR_4:scope.change; CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.confirm_non_delivery, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.forget_contact, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.reject_kyc, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.retry_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.view_contact, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: 9ed3acde1b8f84123078e99044cb2a530442144033ce7310c759e0bb55535201
  designer_said: actor.person: confirmed in the package, from the CR CR_4:actor.person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: 7bcafdd3fc09ea4df62e922e82e01800da640638e4fcdaf59c342d3dfbac321e
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR CR_5:actor.contacts_administrator, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: 0343758e4be75721d4564b18d9a943e7ef828510c284bb0d45508c0319e0a4bd
  designer_said: actor.member_domain: confirmed in the package, from the CR CR_4:actor.member_domain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: e5f58037f64e9b978bf6cc6a67c73c1001128835fea73e9673d0fcd469372749
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_4:actor.web_mail_client, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: 2b8c12d6d6a6bd36f19068725c120b31132b2225ae4b41de3500de14d44c35a3
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_4:actor.web_wallet, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: 4388fa01f356796f6b13d08694311281db7c83e68e6520bbcb9426f9ce8193af
  designer_said: actor.web_shop: confirmed in the package, from the CR CR_4:actor.web_shop, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 5
  answer_digest: bd99d239658fb9f9de7dbb52ff0a42b42c7c29b1d85cca46b405ee050ba39840
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision), actor.web_wallet (decision), actor.web_shop (decision): confirmed in the package, from the CR CR_4:actor.member_domain, CR_4:scope.change; CR_4:actor.person, CR_4:scope.change; CR_4:actor.web_mail_client, CR_4:scope.change; CR_4:actor.web_shop, CR_4:scope.change; CR_4:actor.web_wallet, CR_4:scope.change; CR_5:actor.contacts_administrator, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 0b634c90adef2129b0b56c4da6a27f50a761c6004f9ef7f9570479b13ddd5105
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 752a2da497ac429c93557d201ee8901555ec77ed1aa3fae18faebdc3affbfb1e
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 5f45263c0138916f9bf8bcfe857ddbe32e46f80e8cd5a39cc61f6487f3d3ddda
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: da4120d355f63a7f63be78e1aa7bae522d31d4c375b249cf52a570f6c535ef8a
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 9a275bd0afe03e663cb1ad1457356996656bfd1090ca994afa79291f428af222
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: a0e2dd6acae58e8e66b416df046d99b1ec0e31c86adce0f2902e3cfb09bab29e
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 7f6f77cd96988aabcb6d77f6ff563cfc57396d1f073b9393f04e952d88c26fcc
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: c68062c2e49fbd1d6851aece355d28c19cc4bcaf074596c1c4f0edd356ed98c4
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 7f2ca6452653a765e6358e3c705ac07af4c2e217d73831aa40fbe7e9f8ab27df
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision): confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.forget_contact, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: da85d2d16030e4a99298ddbaa89a1ffd5a6cea6ece74a9517ecd54c9d7b656fa
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 16c1545ccc2675958ec13e4af43970724855f099514e7c87a9a46777a2754a67
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1daf25f28ee77a35ec7c34325da0d487bea216b9982ed6515daf141b33062cc4
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 44829eb5adeb7fe86080d96b2d932c9fffbf387d6f6701764e67c1fa9fbb82f2
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b00b64b8581557f6d6f9227c5bd4023038a72e82cdea8c4fd8bfa8ae9ebe4968
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c379e861ec6d7f6f493ac5125d5d4bd1f0389768721f6751ee051cdb2674e066
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 28c36fa85ee35cfcc66b9c51d3e4953e93fd5175e464337d129e16407683056f
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 15210cfbaa97fa165bfe448c629f8245bab3a97494c3c2c9de4d973cce5619be
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1a7c1e77cadecea02f33f682ec71ba3ef2bfcf8c314d36e86a9d55f251a9303a
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: cd13681ed0465ab53780ef716df5f5501df9250e71daa6629a9ceaf3a2011f0a
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4b04ee3cfd3c96bdaf10cfa1d2fc2074432c175aca5314f5511f10169b1bc9eb
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: fcee6d26cca435d39460d70246830021c1203a0b419d37d0c0b1fb42ae05a931
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b04e4379f32bf1fd58d60f5afcb3c53fc3e199d34cc17be2a060c4d4c0bdf215
  designer_said: verify_person/case.registered: confirmed in the package, from the CR CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c5964292577afa2ab5bd002e3e44fcf022962b047324d314017bec6b0905c1c4
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: a9af801375c01c0fc17b003379b831652cce872d8fc1f1d438917ea0eec8d124
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0a8b7a4b90d21caebf79ebc5fc29dddf0b6ba4e6eb168dbd9b97d4a2ea7e6539
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 78be18222c7d6018d7d7c09c9b9ca5d670c0ec050d66c485d7ec60eeb7174e60
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 13d4c5d9445237c6b25f8abc0386228d726670694092cc44fb71194001bdcc0f
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0d75ec15efdd7639815f53455d506bfac227db1bcec82b00f0817299f71c5dc7
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 37638bcd92147195e0fe4306a7d4669f0cc867b8b9e49ecb492db24738441cfb
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f6136315afca062f68e2d2974e93c9852e676825b6dd9bd50eb5e581d514887b
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 50b74a106b5af9013413a44f145bc8c44eba237a37cefeeb32e189cdbb1b0114
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 48464708581ecdda62e9bb525b96765d5c70b31ac802a4d7c57b8586061c802d
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f85d8ed1ed57c5ed4d461061b2ff7b492da39aa3a93fe5b4d8fcbedd5e35f57c
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1f7f974aee5775e8e0c5b2649801fa3f3015840d16372cfd95a0e9cb3782554c
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: fb38376fa054d38aee2d91fa1d3f437737c3369618c8f2a74df196b1cbb2db60
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 116c40cfc4d25abb2c71ffee7b3e45c575e97928248484242a85ee39a72ed281
  designer_said: accept_kyc/case.administrator_accepts: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: ff19439723b107debdd2a9592f9eeb5f565269faafd9c5aa99b12416e92ed8dc
  designer_said: accept_kyc/case.person_may_not_accept: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 7af660c827cb949425ca21741c6e69e4966465962733d73f83c86e680f657809
  designer_said: forget_contact/case.kyc_accepted: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: e3cc24727d0fe368214ac6a69f6568518d716ff263f61dc12656fe2273c140ef
  designer_said: verify_person/case.kyc_accepted: confirmed in the package, from the CR CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5d933f13fabd97fcd02f805184681ecbb66d5c9c4845f6e807932b77e184eeae
  designer_said: reject_kyc/case.administrator_rejects: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: dbf91e409db1239af48f119a2a3f8d5e2e5e999544b20e5a4ee01ece1bfb3799
  designer_said: reject_kyc/case.person_may_not_reject: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: a14d23d86c88d6a1c5fe6b1c91b675e511436c9d90c7cdb8bf7be2f7195764b1
  designer_said: verify_person/case.kyc_rejected: confirmed in the package, from the CR CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 6bea7d7d48be191f615411714c9dfcae6db36ce0704399186116de427da50ee1
  designer_said: forget_contact/case.kyc_rejected: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 6a83be058bdfc39b8b1ca6149be95dcaf0928e85e57e1e33d63f73fe02c53309
  designer_said: give_pseudonym/case.kyc_accepted: confirmed in the package, from the CR CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 75e23b393d633562cbc873b27eaa0cf773133a86e1516d713aaa6e0af27dbe43
  designer_said: give_pseudonym/case.person_may_not_ask: confirmed in the package, from the CR CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 58f20512072287b7568b5283dfc5c2efafeb1717da02c1bef57cefa0a5790b88
  designer_said: request_wallet_notice/case.user_enrolled: confirmed in the package, from the CR CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4f295ee5ac0fc65dde9a5e6df363274b56cbaec56d26a13fdd6e4ad467ed4f54
  designer_said: request_wallet_notice/case.person_may_not_request: confirmed in the package, from the CR CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b8ffae5124bc3c659b1b37597d7df5682c531718662fb3d45aa9734ff299b0b6
  designer_said: complete_wallet_notice/case.notice_sent: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: ae341a14b54b56b22ded245791f2f8e79dd7bf028f766d93f9373c2f4d140759
  designer_said: complete_wallet_notice/case.person_may_not_complete: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 53706bc4c1a0d24e9c729242c9ad1dc4c621af43fe55aa798f1ebaf20d647b61
  designer_said: give_address/case.wallet_notice_pending: confirmed in the package, from the CR CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 91b809abd2d994442bca516f0612e628dd5d38893a36cfe5c153aa7985203837
  designer_said: give_pseudonym/case.wallet_holder: confirmed in the package, from the CR CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4a9304e368e1c2febb0c5e0b5db9b24f56a1f309e9b9f25bff7cfda45a2d452a
  designer_said: forget_contact/case.wallet_holder: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 862dd20f8f8471f8eab87da54f8b8b61c7e10009b38d1af790633476573ebd95
  designer_said: vouch_for_shopper/case.wallet_holder: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: d1efe0c5256546ab110e7e946a7fc78f0741e34d2e2d32d8f824ea0a2c651bfe
  designer_said: vouch_for_shopper/case.only_web_shop: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 728fce7778e0fe4d35e682438fef3a394cc87aec87d664b5a956b87017bc9613
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), accept_kyc/case.administrator_accepts (decision), accept_kyc/case.person_may_not_accept (decision), forget_contact/case.kyc_accepted (decision), verify_person/case.kyc_accepted (decision), reject_kyc/case.administrator_rejects (decision), reject_kyc/case.person_may_not_reject (decision), verify_person/case.kyc_rejected (decision), forget_contact/case.kyc_rejected (decision), give_pseudonym/case.kyc_accepted (decision), give_pseudonym/case.person_may_not_ask (decision), request_wallet_notice/case.user_enrolled (decision), request_wallet_notice/case.person_may_not_request (decision), complete_wallet_notice/case.notice_sent (decision), complete_wallet_notice/case.person_may_not_complete (decision), give_address/case.wallet_notice_pending (decision), give_pseudonym/case.wallet_holder (decision), forget_contact/case.wallet_holder (decision), vouch_for_shopper/case.wallet_holder (decision), vouch_for_shopper/case.only_web_shop (decision): confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.forgotten_person, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults; CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.forget_contact, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 6
  answer_digest: 1065b2a082b2f26cc83cdcdecbc9a7507dff1dced58c53b960bdc3f68c38ac59
  designer_said: profile.problem: confirmed in the package, from the CR CR_6:scope.change, CR_6:scope.later, CR_6:purpose.same_as_before, CR_6:policy.forget_reaches_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 209abf1d14efed05274a99cb95252aa927c353ff516dfd28c0c538ea2d000c86
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: bda87da81c51be4322a20dd03f4d6760f2c82be77a4b34549b89fdaa2c1ecd79
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: f845786fe77347d8bc9290622aa19d3754efad637eef699825acfb1f74a3bda9
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: ec5c43d36302e2198b96bfcb8a7a814189c52516ae55fb4bf8bf5a704080ac9b
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: ac3bbbc9f2dfe0751cc85e1639139c21cb4371f88a22650bc91b1c50aa4e54e4
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: bcbdf35a3160aaf664ec0d14658a7a5df573de0002442698654d9109cfd99afc
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: cc38e53d15ac568173e72eda2ab3ab3169d9542cc072edf1ea02e41904c0638f
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 2abc5b9e84f6c15014aba5ec8f7122471b40ca4d1050711d5600729ab48f60e7
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers; CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers; CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized; CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers; CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers; CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 9ed3acde1b8f84123078e99044cb2a530442144033ce7310c759e0bb55535201
  designer_said: actor.person: confirmed in the package, from the CR CR_4:actor.person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 7bcafdd3fc09ea4df62e922e82e01800da640638e4fcdaf59c342d3dfbac321e
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR CR_6:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 0343758e4be75721d4564b18d9a943e7ef828510c284bb0d45508c0319e0a4bd
  designer_said: actor.member_domain: confirmed in the package, from the CR CR_4:actor.member_domain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: e5f58037f64e9b978bf6cc6a67c73c1001128835fea73e9673d0fcd469372749
  designer_said: actor.web_mail_client: confirmed in the package, from the CR CR_4:actor.web_mail_client, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 2b8c12d6d6a6bd36f19068725c120b31132b2225ae4b41de3500de14d44c35a3
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_6:actor.web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 07d936efcf62a9f6b2265e45194eb92c363729c8decc8f0f414163d6a4c51417
  designer_said: actor.web_shop: confirmed in the package, from the CR CR_6:actor.web_shop
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 25169d1a16b3df7c4a2fdcf01f0f56c895931959e3fa0a27eb87b990e0da1e66
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.member_domain (decision), actor.web_mail_client (decision), actor.web_wallet (decision), actor.web_shop (decision): confirmed in the package, from the CR CR_4:actor.member_domain, CR_4:scope.change; CR_4:actor.person, CR_4:scope.change; CR_4:actor.web_mail_client, CR_4:scope.change; CR_6:actor.contacts_administrator; CR_6:actor.web_shop; CR_6:actor.web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 03e07cdb0a36f4e6edcd1e96a730b01d76d756f6e1b6fd0030e971cf36f8e15f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 2ba718dd040ad57f3cd5dd26588df74b13950b7c1260ea740fa7d6590df19165
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 5885645151528506b42ec5872f77e554fb688363f685212cb3dd61470c87b241
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 1dd633c5fe8210e99e8a689794e561a3f660af342515bf506bd28f06d5ed798e
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: a2104fed270fb4e8d6758c12adc66634570e9fd43fd96fb31becf2ec08c6d1f3
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 1b56173e6f55124d12a5a7b06d38c555ef4105c2a418fde11c7460382c925f79
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: c5b69926812baf59a1544f5f9116157697b7bcc477ecf7b53ff15f627df847f8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 6966083d8cd6f84d39686b3ed7a7044d85451c514fa20544a6c0c2bc8d2c21a4
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 0e94fe4be439592bb5885e4f34b2b2d3293e30c90261bdb1d6363fe8f23abc45
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: efeec8d41a17f625af282c1166db1bbce8ada9ebb820147814c5accf95200834
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: acb863f5a78533afbb4a80cec3d6e9015300df8bbfaa8ef79db54981bce04fa0
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 9fe92176926ae81d836f4a1ba36f78484105af850911a27ca581d237a7680f4e
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: fdd9f877e668e46d5ff328c79b3d04934d2f9b23f388e9aa6b21464b76767b4e
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 5243c7ea156efdc3d5091b2fa68a1e6c0045c77c448ce93cddd50c89cefda62f
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: f97aba25594beb58420cbe73ea79fc0e12d5d8a18216c52cec5d1b9c5d30ed80
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 74357ec2555c23eca1d9da40e72bcd13b1b4a615bf7dc01819f79b36a2563708
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 4a08774196d90edc0c545b28372ba1ae0d063edb773fd6c2e49d19d91fdc38ba
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: b69976ab5c1b8a4d8972be69e73b303b993a48118d412de2eab12006fafe5d9c
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 9af8a46da383b89c767c832b0e91ca286ad4ffbf55af6ef550581154065c44b6
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 9da7e516606a0fdc4a424fc630a0cc6764bdb203d19b8ff9046e2d5e863bab00
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: c9dcbb1b45a66b3ff2dbf2facda13524bb92852a011f9d4c6297d212b373979d
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 318782f2c2dd0104edb7f07589f881f560e3ab9ffc118cbb5618feb12c408026
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: edd162a6f7540deb9c9d0b9002ef33d2055a909b8b7840031232bba2edfeb044
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 74f00a0a71417bec7954db6052d6277763ec300a003b7ad29299605a41f1331f
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers; CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers; CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized; CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers; CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers; CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: bc902481d6a2cf4b88dd9a92d4a37b097c60a7ee30abbd68cee96232f601f306
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 15c747519876a3adc40466f5820b055bb2642b10bb1dd8d4f14a532a8981f34a
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: f4298ea3e86c8dabeb9ac5ec45498b84202e515fc0ea522025e2cb0fa5054b48
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: f662269a85f1cd568bb245cbc6b6fe3b5724b9db1784e99402f0497c86c6f3e8
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: b924612b814e2d01cfd6395b02f7b6f42e53e90b7c283c9b15950a84a9e6cf86
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 4b1e2d2049fb37512045037db19244a20072813e0fb9a99f12a1c9f146e40f32
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 02c5bb14b117e475b4ab89f19207b738486d9befb34282b6be62001f63206304
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 3af5905a1b9d31c7d07cc64b01bc90460706a670ef4e38ec2d0b7b32d68c5ad7
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers; CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers; CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized; CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers; CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers; CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 6
  answer_digest: 88c64e1a6bc40887c0ee413f39385ac6f3acdc953cb1af5e37fab179098ae2d5
  designer_said: profile.federations: confirmed in the package, from the CR CR_6:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 6
  answer_digest: a0ed5b9ac17158bd622adbab3fd2442edb6534e9e565936c2f3d15462a3aff8f
  designer_said: profile.federations: confirmed in the package, from the CR CR_6:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR CR_4:workflow.register_contact, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 0b634c90adef2129b0b56c4da6a27f50a761c6004f9ef7f9570479b13ddd5105
  designer_said: workflow.view_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_4:workflow.list_contacts, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 752a2da497ac429c93557d201ee8901555ec77ed1aa3fae18faebdc3affbfb1e
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 0d8c5482af68d60f62fb4f0b8599b2584b9339d47ddf6c5687e1e308fac3e14d
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_4:workflow.verify_person, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR CR_4:workflow.fail_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR CR_4:workflow.mark_notice_uncertain, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: da4120d355f63a7f63be78e1aa7bae522d31d4c375b249cf52a570f6c535ef8a
  designer_said: workflow.retry_notice: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 9a275bd0afe03e663cb1ad1457356996656bfd1090ca994afa79291f428af222
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_4:workflow.give_address, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: a0e2dd6acae58e8e66b416df046d99b1ec0e31c86adce0f2902e3cfb09bab29e
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 7f6f77cd96988aabcb6d77f6ff563cfc57396d1f073b9393f04e952d88c26fcc
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_4:workflow.give_pseudonym, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_4:workflow.request_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_4:workflow.complete_wallet_notice, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: c68062c2e49fbd1d6851aece355d28c19cc4bcaf074596c1c4f0edd356ed98c4
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_4:workflow.vouch_for_shopper, CR_4:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 965fb9b6270fc1aec99c0bf30a0a12d0dbe839c02c37edb5eff32b9e9e0656e6
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 4a777f1f13592f64e923c5aead53c22b86a2cdb30c74b87c9975b5a6c8200809
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 5bcd871d5152d470ed5155272d5da38f0436b10f5f884399b5f406e7ab74de24
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 34a47a61c66d06db504dadcd6b418059b4b220d3747c05b8cef9f4374dc811a9
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: b33b0cae187ad323b0156e6fdad87fe544af5d6acfd9c3986e95d820cc7a9ab1
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 5dade48755b08a5f00564907f1f09eca18b9ddf7b09f30c213eac733614a2c2c
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_4:workflow.complete_registration, CR_4:scope.change; CR_4:workflow.complete_wallet_notice, CR_4:scope.change; CR_4:workflow.fail_notice, CR_4:scope.change; CR_4:workflow.give_address, CR_4:scope.change; CR_4:workflow.give_pseudonym, CR_4:scope.change; CR_4:workflow.list_contacts, CR_4:scope.change; CR_4:workflow.mark_notice_uncertain, CR_4:scope.change; CR_4:workflow.register_contact, CR_4:scope.change; CR_4:workflow.request_wallet_notice, CR_4:scope.change; CR_4:workflow.verify_person, CR_4:scope.change; CR_4:workflow.vouch_for_shopper, CR_4:scope.change; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; CR_6:workflow.ask_web_shop_to_forget, CR_6:ask_web_shop_to_forget/input.start, CR_6:ask_web_shop_to_forget/contact, CR_6:ask_web_shop_to_forget/member, CR_6:ask_web_shop_to_forget/rule.permission, CR_6:ask_web_shop_to_forget/step.find_contact, CR_6:ask_web_shop_to_forget/step.ask, CR_6:ask_web_shop_to_forget/end.asked, CR_6:ask_web_shop_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.who_answers; CR_6:workflow.ask_web_wallet_to_forget, CR_6:ask_web_wallet_to_forget/input.start, CR_6:ask_web_wallet_to_forget/contact, CR_6:ask_web_wallet_to_forget/member, CR_6:ask_web_wallet_to_forget/rule.permission, CR_6:ask_web_wallet_to_forget/step.find_contact, CR_6:ask_web_wallet_to_forget/step.ask, CR_6:ask_web_wallet_to_forget/end.asked, CR_6:ask_web_wallet_to_forget/end.not_forgotten, CR_6:policy.forget_reaches_members, CR_6:policy.late_enrollment, CR_6:policy.who_answers; CR_6:workflow.forget_contact, CR_6:forget_contact/step.erase, CR_6:forget_contact/end.forgotten, CR_6:policy.forget_frees, CR_6:transition.forget_any, CR_6:policy.not_authorized; CR_6:workflow.list_forget_requests, CR_6:list_forget_requests/input.start, CR_6:list_forget_requests/member, CR_6:list_forget_requests/rule.permission, CR_6:list_forget_requests/step.list, CR_6:list_forget_requests/end.listed, CR_6:policy.who_answers; CR_6:workflow.mark_forget_request_overdue, CR_6:mark_forget_request_overdue/input.start, CR_6:mark_forget_request_overdue/forget_request, CR_6:mark_forget_request_overdue/rule.permission, CR_6:mark_forget_request_overdue/step.mark, CR_6:mark_forget_request_overdue/end.overdue, CR_6:mark_forget_request_overdue/end.not_asked, CR_6:policy.forget_wait, CR_6:policy.who_answers; CR_6:workflow.settle_forget_request, CR_6:settle_forget_request/input.start, CR_6:settle_forget_request/forget_request, CR_6:settle_forget_request/rule.permission, CR_6:settle_forget_request/step.settle, CR_6:settle_forget_request/end.settled, CR_6:settle_forget_request/end.not_waiting, CR_6:policy.forget_wait, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 113726ded97ca3d08dacebf069075ca2d39ac054baeb2dd981f911796206a696
  designer_said: register_contact/rule.required_entries: confirmed in the package, from the CR register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 36731a8c4acef37327664c6aa0191da54c505fc22bc3101ed00ee8d4d5813a43
  designer_said: register_contact/rule.valid_names: confirmed in the package, from the CR register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 9159d5426e67d82e4000136f877f9494c5968976176b0bc00d9389fa4a311634
  designer_said: register_contact/rule.valid_email: confirmed in the package, from the CR register_contact/current_email, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 7be201a5d8e8ed9e31d59483dfa3f68482a3946ec972647928c1af49b4bbbfa1
  designer_said: change_contact_email/rule.valid_email: confirmed in the package, from the CR change_contact_email/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 972f1faf32d87c6de152524597cdb197b19634d788f2e3a6d42ac53ecba15dbb
  designer_said: ask_web_wallet_to_forget/rule.only_web_wallet: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/rule.only_web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: cd69023520cf7a02a409f3b9fe5649fe7114a052b48f085eaec2cb2ebd0e25c1
  designer_said: ask_web_shop_to_forget/rule.only_web_shop: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/rule.only_web_shop
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 6
  answer_digest: 53860564f831cffa9e04a81b226fe95b7649fc3aa1592e9bebf1b12d7393849c
  designer_said: register_contact/rule.required_entries (decision), register_contact/rule.valid_names (decision), register_contact/rule.valid_email (decision), change_contact_email/rule.valid_email (decision), ask_web_wallet_to_forget/rule.only_web_wallet (decision), ask_web_shop_to_forget/rule.only_web_shop (decision): confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/rule.only_web_shop; CR_6:ask_web_wallet_to_forget/rule.only_web_wallet; change_contact_email/rule.valid_email; register_contact/current_email, register_contact/rule.valid_email; register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries; register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: event.contact_registered: confirmed in the package, from the CR event.contact_registered, register_contact/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: event.contact_viewed: confirmed in the package, from the CR event.contact_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: event.contacts_listed: confirmed in the package, from the CR event.contacts_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 194bb2fc35de41f87deb7155a30aeab6615fc1e2dc063d539cffb016d926632d
  designer_said: event.contact_forgotten: confirmed in the package, from the CR CR_6:event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: event.person_verified: confirmed in the package, from the CR event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: event.registration_completed: confirmed in the package, from the CR CR_1:event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR CR_1:event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR CR_1:event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR CR_1:event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR CR_1:event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR CR_1:event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: event.kyc_accepted: confirmed in the package, from the CR CR_2:event.kyc_accepted
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: event.kyc_rejected: confirmed in the package, from the CR CR_2:event.kyc_rejected
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: event.pseudonym_given: confirmed in the package, from the CR CR_2:event.pseudonym_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: event.wallet_notice_requested: confirmed in the package, from the CR CR_2:event.wallet_notice_requested
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: event.wallet_notice_sent: confirmed in the package, from the CR CR_2:event.wallet_notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 0f3f50a5e6593027d592e621529ea136969b9ce4c09cd2884807a96f670bbdd6
  designer_said: event.shopper_vouched_for: confirmed in the package, from the CR CR_3:event.shopper_vouched_for
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: c5a30f3dd5ffe54254b94a7ec84f937feb48f325b9a089c98bf7b65c9b2a5733
  designer_said: event.web_wallet_asked: confirmed in the package, from the CR CR_6:event.web_wallet_asked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: cf18053f419c6bf213f258f1b6a03f23633c76f0435789f3757cf72b80302cf2
  designer_said: event.web_shop_asked: confirmed in the package, from the CR CR_6:event.web_shop_asked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: a3ffe2c5d319eca29570a7bdc2052e305c28ccf582b24b57889fe98a097ad74f
  designer_said: event.forget_request_settled: confirmed in the package, from the CR CR_6:event.forget_request_settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: ab32fc2e75a8b9a01cfad50a2650af5073e3280b4b774e861bea5beba5397d2d
  designer_said: event.forget_request_overdue: confirmed in the package, from the CR CR_6:event.forget_request_overdue
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 0c59e7cc3d3a597b46e81ff43813602b7c3e2fec5f4c5a06e92117270c48644a
  designer_said: event.forget_requests_listed: confirmed in the package, from the CR CR_6:event.forget_requests_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 168a6898c2865dd10fa75ab4c268bbad1a7848511fc9f57bbe6109575709c849
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision), event.kyc_accepted (decision), event.kyc_rejected (decision), event.pseudonym_given (decision), event.wallet_notice_requested (decision), event.wallet_notice_sent (decision), event.shopper_vouched_for (decision), event.web_wallet_asked (decision), event.web_shop_asked (decision), event.forget_request_settled (decision), event.forget_request_overdue (decision), event.forget_requests_listed (decision): confirmed in the package, from the CR CR_1:event.address_given; CR_1:event.non_delivery_confirmed; CR_1:event.notice_failed; CR_1:event.notice_retried; CR_1:event.notice_uncertain; CR_1:event.registration_completed; CR_2:event.kyc_accepted; CR_2:event.kyc_rejected; CR_2:event.pseudonym_given; CR_2:event.wallet_notice_requested; CR_2:event.wallet_notice_sent; CR_3:event.shopper_vouched_for; CR_6:event.contact_forgotten; CR_6:event.forget_request_overdue; CR_6:event.forget_request_settled; CR_6:event.forget_requests_listed; CR_6:event.web_shop_asked; CR_6:event.web_wallet_asked; event.contact_email_changed; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.person_verified
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: ee67bb3deb1e67eb66fd53b96257fd86b420311c0b045f2052a7915bdcbaf8c6
  designer_said: register_contact/case.already_registered: confirmed in the package, from the CR register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: register_contact/case.first_name_required: confirmed in the package, from the CR register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: register_contact/case.invalid_email: confirmed in the package, from the CR register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: register_contact/case.name_symbols: confirmed in the package, from the CR register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: da85d2d16030e4a99298ddbaa89a1ffd5a6cea6ece74a9517ecd54c9d7b656fa
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 16c1545ccc2675958ec13e4af43970724855f099514e7c87a9a46777a2754a67
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1daf25f28ee77a35ec7c34325da0d487bea216b9982ed6515daf141b33062cc4
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.view_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: e45d54196609fae8f7b0b62baa2fa9d84e5cac593e7608b705519df2c6421f4c
  designer_said: list_contacts/case.administrator_lists: confirmed in the package, from the CR list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5eb9fdac43e66165330df821248cafe744903049241162b7b04abc8222e16cbb
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 44829eb5adeb7fe86080d96b2d932c9fffbf387d6f6701764e67c1fa9fbb82f2
  designer_said: change_contact_email/case.changes_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b00b64b8581557f6d6f9227c5bd4023038a72e82cdea8c4fd8bfa8ae9ebe4968
  designer_said: change_contact_email/case.email_taken: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c379e861ec6d7f6f493ac5125d5d4bd1f0389768721f6751ee051cdb2674e066
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 28c36fa85ee35cfcc66b9c51d3e4953e93fd5175e464337d129e16407683056f
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.change_contact_email, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 15210cfbaa97fa165bfe448c629f8245bab3a97494c3c2c9de4d973cce5619be
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f28e2de6ea61d2973a20ec0fe40383ee293961f700531299d39a7abf99a92875
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_6:forget_contact/case.person_forgets, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: cd13681ed0465ab53780ef716df5f5501df9250e71daa6629a9ceaf3a2011f0a
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR CR_5:workflow.forget_contact, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4b04ee3cfd3c96bdaf10cfa1d2fc2074432c175aca5314f5511f10169b1bc9eb
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5e817b984d9217dca173aaf56e9054496a3d436714aaaeb7652ae033bfe2fe26
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_6:forget_contact/case.administrator_forgets, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b04e4379f32bf1fd58d60f5afcb3c53fc3e199d34cc17be2a060c4d4c0bdf215
  designer_said: verify_person/case.registered: confirmed in the package, from the CR CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 70d494528d735caff69d95238dd347bfbf48da60ad5217722d6b92d0fead2543
  designer_said: verify_person/case.only_member_domain: confirmed in the package, from the CR verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: a2ae18200fbb0304182eb7fa7dad5c1a4febeffc05e7aea19d5847526b6ee5b4
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c5964292577afa2ab5bd002e3e44fcf022962b047324d314017bec6b0905c1c4
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: a9af801375c01c0fc17b003379b831652cce872d8fc1f1d438917ea0eec8d124
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0a8b7a4b90d21caebf79ebc5fc29dddf0b6ba4e6eb168dbd9b97d4a2ea7e6539
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 78be18222c7d6018d7d7c09c9b9ca5d670c0ec050d66c485d7ec60eeb7174e60
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR CR_5:workflow.retry_notice, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 13d4c5d9445237c6b25f8abc0386228d726670694092cc44fb71194001bdcc0f
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0d75ec15efdd7639815f53455d506bfac227db1bcec82b00f0817299f71c5dc7
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR CR_5:workflow.confirm_non_delivery, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 37638bcd92147195e0fe4306a7d4669f0cc867b8b9e49ecb492db24738441cfb
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: af27e4ea58a80fef9f501dc5c07341a63ab9bffbce2306135d759907e16e6037
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_6:forget_contact/case.notice_waits, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: eafaec891c11df2c1e382fb4b0ba27b7846ecb8bfaa316c2fa01bb373d39df64
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_6:forget_contact/case.notice_failed, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: dd5ed28cbea494dc7f3bd557829187d7fdff6b8fca6b8add6e3dd3cb17750108
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_6:forget_contact/case.notice_uncertain, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: bd12f1b7a016ec95e0b729bb5d00929ea3a208446ad16c8dcfb51c5cce971283
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_6:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c580254207ab8b3f37abf8c7fae2ad72669ed758a1bc6613c9b3d9180a57c8fe
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_6:forget_contact/case.changed_email, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: fb38376fa054d38aee2d91fa1d3f437737c3369618c8f2a74df196b1cbb2db60
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 116c40cfc4d25abb2c71ffee7b3e45c575e97928248484242a85ee39a72ed281
  designer_said: accept_kyc/case.administrator_accepts: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: ff19439723b107debdd2a9592f9eeb5f565269faafd9c5aa99b12416e92ed8dc
  designer_said: accept_kyc/case.person_may_not_accept: confirmed in the package, from the CR CR_5:workflow.accept_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 63273af3c52868f876f88a23e73a9835fc04094c5f56d44db7a2af9d820e7264
  designer_said: forget_contact/case.kyc_accepted: confirmed in the package, from the CR CR_6:forget_contact/case.kyc_accepted, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: e3cc24727d0fe368214ac6a69f6568518d716ff263f61dc12656fe2273c140ef
  designer_said: verify_person/case.kyc_accepted: confirmed in the package, from the CR CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5d933f13fabd97fcd02f805184681ecbb66d5c9c4845f6e807932b77e184eeae
  designer_said: reject_kyc/case.administrator_rejects: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: dbf91e409db1239af48f119a2a3f8d5e2e5e999544b20e5a4ee01ece1bfb3799
  designer_said: reject_kyc/case.person_may_not_reject: confirmed in the package, from the CR CR_5:workflow.reject_kyc, CR_5:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: a14d23d86c88d6a1c5fe6b1c91b675e511436c9d90c7cdb8bf7be2f7195764b1
  designer_said: verify_person/case.kyc_rejected: confirmed in the package, from the CR CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 9148ad9b3df32b3a85f23e5f35859ab2a7a7044b47f8ebb7d449b5916b9aba12
  designer_said: forget_contact/case.kyc_rejected: confirmed in the package, from the CR CR_6:forget_contact/case.kyc_rejected, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 6a83be058bdfc39b8b1ca6149be95dcaf0928e85e57e1e33d63f73fe02c53309
  designer_said: give_pseudonym/case.kyc_accepted: confirmed in the package, from the CR CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 75e23b393d633562cbc873b27eaa0cf773133a86e1516d713aaa6e0af27dbe43
  designer_said: give_pseudonym/case.person_may_not_ask: confirmed in the package, from the CR CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 58f20512072287b7568b5283dfc5c2efafeb1717da02c1bef57cefa0a5790b88
  designer_said: request_wallet_notice/case.user_enrolled: confirmed in the package, from the CR CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4f295ee5ac0fc65dde9a5e6df363274b56cbaec56d26a13fdd6e4ad467ed4f54
  designer_said: request_wallet_notice/case.person_may_not_request: confirmed in the package, from the CR CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b8ffae5124bc3c659b1b37597d7df5682c531718662fb3d45aa9734ff299b0b6
  designer_said: complete_wallet_notice/case.notice_sent: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: ae341a14b54b56b22ded245791f2f8e79dd7bf028f766d93f9373c2f4d140759
  designer_said: complete_wallet_notice/case.person_may_not_complete: confirmed in the package, from the CR CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 53706bc4c1a0d24e9c729242c9ad1dc4c621af43fe55aa798f1ebaf20d647b61
  designer_said: give_address/case.wallet_notice_pending: confirmed in the package, from the CR CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 91b809abd2d994442bca516f0612e628dd5d38893a36cfe5c153aa7985203837
  designer_said: give_pseudonym/case.wallet_holder: confirmed in the package, from the CR CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 3a49082738456690693e0b8d44c1a036f675ea82e9f37aa2de9fa52a26d7cbe2
  designer_said: forget_contact/case.wallet_holder: confirmed in the package, from the CR CR_6:forget_contact/case.wallet_holder, CR_6:forget_contact/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 862dd20f8f8471f8eab87da54f8b8b61c7e10009b38d1af790633476573ebd95
  designer_said: vouch_for_shopper/case.wallet_holder: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: d1efe0c5256546ab110e7e946a7fc78f0741e34d2e2d32d8f824ea0a2c651bfe
  designer_said: vouch_for_shopper/case.only_web_shop: confirmed in the package, from the CR CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c4b038e023d2d5b59c41d70f9943e221aa3a23896f7efd4d4829cca07d8a753b
  designer_said: ask_web_wallet_to_forget/case.asks_again: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/case.asks_again, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4d51a58d681ec05c8844828176369f5899eecdf99a04a6413f476df02138c997
  designer_said: ask_web_wallet_to_forget/case.still_registered: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/case.still_registered, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4a402b7ffcebf3564658a181f751b3557a7d02283a422f46bb39f63c66837feb
  designer_said: ask_web_wallet_to_forget/case.other_member: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/case.other_member, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 516377776987049dd6324c0017a327d338bcd4866924d0993da971780dde3286
  designer_said: ask_web_wallet_to_forget/case.person_may_not_ask: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/case.person_may_not_ask, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f4cc6ad27d0d7cf24945ee99c920a40a1538c60c3429fd29da14d50ea4e86145
  designer_said: ask_web_shop_to_forget/case.asks_again: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/case.asks_again, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 32e91eb911cff3a8fc6f9e95c553db77400154e15fe0c67726a171e7d3c1fda6
  designer_said: ask_web_shop_to_forget/case.still_registered: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/case.still_registered, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 31d41bc6433b58c79462d1e26a8a91f84928af415dbc6a7a85e3235e6490cd80
  designer_said: ask_web_shop_to_forget/case.other_member: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/case.other_member, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 957771381eeae08c3a04b824660bdb293fc81ee4efb732dab71d04a185d8db5b
  designer_said: ask_web_shop_to_forget/case.person_may_not_ask: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/case.person_may_not_ask, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 3c9542379e25909d6a4c3c250b2b2daf1d350d831f735eca659c57df3ee43dac
  designer_said: settle_forget_request/case.settles: confirmed in the package, from the CR CR_6:settle_forget_request/case.settles, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 74e9213d47d9fde70abe82b1d57086e25de27697de1b8ce64589c0b4991af7e8
  designer_said: settle_forget_request/case.settles_overdue: confirmed in the package, from the CR CR_6:settle_forget_request/case.settles_overdue, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 31e6e4312c32ba38c313d3225f675922c18155f8d8df8b614d1d011764b84d03
  designer_said: settle_forget_request/case.settled_once: confirmed in the package, from the CR CR_6:settle_forget_request/case.settled_once, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 68074d13c0d93c8d3c0a8d0b9f251545f4b30dfb74cde2e7ebbe9438bb20a995
  designer_said: settle_forget_request/case.person_may_not_settle: confirmed in the package, from the CR CR_6:settle_forget_request/case.person_may_not_settle, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: cf2f32b0820b04732b733e3cf1c934b8cdabef1f80f5f98602dfe2844ae04dd9
  designer_said: mark_forget_request_overdue/case.marks: confirmed in the package, from the CR CR_6:mark_forget_request_overdue/case.marks, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: fe2dc88fba5f39d5fdba846741fc2176712b9c4c942d051cccb5490eaca34bfe
  designer_said: mark_forget_request_overdue/case.already_settled: confirmed in the package, from the CR CR_6:mark_forget_request_overdue/case.already_settled, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 14c0f2664b28a6a11474f58d4bc11a496c83c3f88dbd588f68145d4247a5e053
  designer_said: mark_forget_request_overdue/case.person_may_not_mark: confirmed in the package, from the CR CR_6:mark_forget_request_overdue/case.person_may_not_mark, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4a0212132fe1c87e729d085ef4c8cc2a2394a654ca7c6a0c9a2339ad4f2b2c41
  designer_said: list_forget_requests/case.administrator_lists: confirmed in the package, from the CR CR_6:list_forget_requests/case.administrator_lists, CR_6:list_forget_requests/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: ef341d73e3e7cf32fd2f7af7c1bd31016ad6af858282fe78f7165bf5d7263542
  designer_said: list_forget_requests/case.person_may_not_list: confirmed in the package, from the CR CR_6:list_forget_requests/case.person_may_not_list, CR_6:list_forget_requests/testing.defaults, CR_6:testing.cast
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: bf7b4b948a15adf52bc3bf6188cdf522d1b9b391d4f0f6df4b38cb986d7f7b3f
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.changes_email (decision), change_contact_email/case.email_taken (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.unnamed_caller (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_member_domain (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), accept_kyc/case.administrator_accepts (decision), accept_kyc/case.person_may_not_accept (decision), forget_contact/case.kyc_accepted (decision), verify_person/case.kyc_accepted (decision), reject_kyc/case.administrator_rejects (decision), reject_kyc/case.person_may_not_reject (decision), verify_person/case.kyc_rejected (decision), forget_contact/case.kyc_rejected (decision), give_pseudonym/case.kyc_accepted (decision), give_pseudonym/case.person_may_not_ask (decision), request_wallet_notice/case.user_enrolled (decision), request_wallet_notice/case.person_may_not_request (decision), complete_wallet_notice/case.notice_sent (decision), complete_wallet_notice/case.person_may_not_complete (decision), give_address/case.wallet_notice_pending (decision), give_pseudonym/case.wallet_holder (decision), forget_contact/case.wallet_holder (decision), vouch_for_shopper/case.wallet_holder (decision), vouch_for_shopper/case.only_web_shop (decision), ask_web_wallet_to_forget/case.asks_again (decision), ask_web_wallet_to_forget/case.still_registered (decision), ask_web_wallet_to_forget/case.other_member (decision), ask_web_wallet_to_forget/case.person_may_not_ask (decision), ask_web_shop_to_forget/case.asks_again (decision), ask_web_shop_to_forget/case.still_registered (decision), ask_web_shop_to_forget/case.other_member (decision), ask_web_shop_to_forget/case.person_may_not_ask (decision), settle_forget_request/case.settles (decision), settle_forget_request/case.settles_overdue (decision), settle_forget_request/case.settled_once (decision), settle_forget_request/case.person_may_not_settle (decision), mark_forget_request_overdue/case.marks (decision), mark_forget_request_overdue/case.already_settled (decision), mark_forget_request_overdue/case.person_may_not_mark (decision), list_forget_requests/case.administrator_lists (decision), list_forget_requests/case.person_may_not_list (decision): confirmed in the package, from the CR CR_1:complete_registration/case.gomer_notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.notice_sent, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:complete_registration/case.person_may_not_complete, CR_1:testing.after_notice, CR_1:complete_registration/testing.defaults; CR_1:fail_notice/case.administrator_may_not_fail, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:fail_notice/case.notice_not_sent, CR_1:testing.after_notice, CR_1:fail_notice/testing.defaults; CR_1:give_address/case.administrator_may_not_ask, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.notice_settled, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:give_address/case.pending_notice, CR_1:testing.after_notice, CR_1:give_address/testing.defaults; CR_1:mark_notice_uncertain/case.administrator_may_not_mark, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:mark_notice_uncertain/case.answer_lost, CR_1:testing.after_notice, CR_1:mark_notice_uncertain/testing.defaults; CR_1:register_contact/case.address_free_after_forget, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.inherits_nothing, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:register_contact/case.registration_email_stays_taken, CR_1:testing.after_notice, CR_1:register_contact/testing.defaults; CR_1:verify_person/case.notice_waits, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.registered, CR_1:testing.after_notice, CR_1:verify_person/testing.defaults; CR_2:complete_wallet_notice/case.notice_sent, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:complete_wallet_notice/case.person_may_not_complete, CR_2:testing.after_kyc, CR_2:complete_wallet_notice/testing.defaults; CR_2:give_address/case.wallet_notice_pending, CR_2:testing.after_kyc, CR_2:give_address/testing.defaults; CR_2:give_pseudonym/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.person_may_not_ask, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:give_pseudonym/case.wallet_holder, CR_2:testing.after_kyc, CR_2:give_pseudonym/testing.defaults; CR_2:request_wallet_notice/case.person_may_not_request, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:request_wallet_notice/case.user_enrolled, CR_2:testing.after_kyc, CR_2:request_wallet_notice/testing.defaults; CR_2:verify_person/case.kyc_accepted, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_2:verify_person/case.kyc_rejected, CR_2:testing.after_kyc, CR_2:verify_person/testing.defaults; CR_3:vouch_for_shopper/case.only_web_shop, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; CR_3:vouch_for_shopper/case.wallet_holder, CR_3:testing.wallet_holder, CR_3:vouch_for_shopper/testing.defaults; CR_5:workflow.accept_kyc, CR_5:scope.change; CR_5:workflow.change_contact_email, CR_5:scope.change; CR_5:workflow.confirm_non_delivery, CR_5:scope.change; CR_5:workflow.forget_contact, CR_5:scope.change; CR_5:workflow.reject_kyc, CR_5:scope.change; CR_5:workflow.retry_notice, CR_5:scope.change; CR_5:workflow.view_contact, CR_5:scope.change; CR_6:ask_web_shop_to_forget/case.asks_again, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_shop_to_forget/case.other_member, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_shop_to_forget/case.person_may_not_ask, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_shop_to_forget/case.still_registered, CR_6:ask_web_shop_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_wallet_to_forget/case.asks_again, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_wallet_to_forget/case.other_member, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_wallet_to_forget/case.person_may_not_ask, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast; CR_6:ask_web_wallet_to_forget/case.still_registered, CR_6:ask_web_wallet_to_forget/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.administrator_forgets, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.changed_email, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.kyc_accepted, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.kyc_rejected, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.notice_failed, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.notice_uncertain, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.notice_waits, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.person_forgets, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:forget_contact/case.wallet_holder, CR_6:forget_contact/testing.defaults, CR_6:testing.cast; CR_6:list_forget_requests/case.administrator_lists, CR_6:list_forget_requests/testing.defaults, CR_6:testing.cast; CR_6:list_forget_requests/case.person_may_not_list, CR_6:list_forget_requests/testing.defaults, CR_6:testing.cast; CR_6:mark_forget_request_overdue/case.already_settled, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast; CR_6:mark_forget_request_overdue/case.marks, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast; CR_6:mark_forget_request_overdue/case.person_may_not_mark, CR_6:mark_forget_request_overdue/testing.defaults, CR_6:testing.cast; CR_6:policy.forget_frees; CR_6:settle_forget_request/case.person_may_not_settle, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast; CR_6:settle_forget_request/case.settled_once, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast; CR_6:settle_forget_request/case.settles, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast; CR_6:settle_forget_request/case.settles_overdue, CR_6:settle_forget_request/testing.defaults, CR_6:testing.cast; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.only_member_domain, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR CR_1:workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: listener.notice_sent: confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: listener.no_address: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: listener.notice_refused: confirmed in the package, from the CR CR_1:workflow.fail_notice, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: listener.pseudonym: confirmed in the package, from the CR CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: listener.user_enrolled: confirmed in the package, from the CR CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 9bebe41938438b7b2d8e406986199813ec4d401167f6b4496859c7b85d745ebd
  designer_said: listener.wallet_notice_sent: confirmed in the package, from the CR CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: c2e7ac53362a9140ddc75e5109c8f9d29d3659b5afd97dca7f0f576d0068df1a
  designer_said: listener.shopper: confirmed in the package, from the CR CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: b62d15f09b670565ec394359dbf24f88b0848983d7bfb1d0509f0ea996caa8a2
  designer_said: listener.forgotten_to_web_wallet: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/input.start, CR_6:event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: b547c92ce796970ff981937e3a90a80a61eed5ab034925dfed0ab74dd581dd95
  designer_said: listener.late_enrollment: confirmed in the package, from the CR CR_6:ask_web_wallet_to_forget/input.start, CR_6:policy.late_enrollment
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 166fb38633626dcfcb9b987764f54a1bc9fbea78efcd3915b56d28c0cde4d58e
  designer_said: listener.web_wallet_settled: confirmed in the package, from the CR CR_6:settle_forget_request/input.start, CR_6:policy.forget_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 29f07fc75dcc0ab4eafd37abff63788ba44bcedcdaf8811c01f37cc849bfc932
  designer_said: listener.forgotten_to_web_shop: confirmed in the package, from the CR CR_6:ask_web_shop_to_forget/input.start, CR_6:event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: eb6883874a28c54540b451380e507168c735572bd89fd8d1333ef160cd582b74
  designer_said: listener.web_shop_settled: confirmed in the package, from the CR CR_6:settle_forget_request/input.start, CR_6:policy.forget_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: dccbcbe52c3e4c43bfd947c326b19f61a3ec08eacaef8877f6de71bfef57874b
  designer_said: listener.address (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision), listener.pseudonym (decision), listener.user_enrolled (decision), listener.wallet_notice_sent (decision), listener.shopper (decision), listener.forgotten_to_web_wallet (decision), listener.late_enrollment (decision), listener.web_wallet_settled (decision), listener.forgotten_to_web_shop (decision), listener.web_shop_settled (decision): confirmed in the package, from the CR CR_1:workflow.complete_registration, CR_1:policy.settles_once; CR_1:workflow.fail_notice, CR_1:policy.settles_once; CR_1:workflow.give_address; CR_1:workflow.mark_notice_uncertain, CR_1:policy.settles_once; CR_2:workflow.complete_wallet_notice, CR_2:policy.wallet_notice; CR_2:workflow.give_pseudonym, CR_2:policy.pseudonym; CR_2:workflow.request_wallet_notice, CR_2:policy.wallet_replies; CR_3:workflow.vouch_for_shopper, CR_3:policy.shop_reaches; CR_6:ask_web_shop_to_forget/input.start, CR_6:event.contact_forgotten; CR_6:ask_web_wallet_to_forget/input.start, CR_6:event.contact_forgotten; CR_6:ask_web_wallet_to_forget/input.start, CR_6:policy.late_enrollment; CR_6:settle_forget_request/input.start, CR_6:policy.forget_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 6
  answer_digest: 43c2a5ca2e03cc415d8be76c68f2f7243b8b4108d2a08679a48240ac3733325d
  designer_said: deadline.notice: confirmed in the package, from the CR CR_1:fail_notice/input.start, CR_1:setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 6
  answer_digest: 77a853fb633c959c9dbf90ae4677da81cd4aa087411ce87c47d991edc5ea5225
  designer_said: deadline.forget_wait: confirmed in the package, from the CR CR_6:setting.forget_wait, CR_6:policy.forget_wait, CR_6:mark_forget_request_overdue/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 6
  answer_digest: e112a44c2634d56f71f0e77e03a42ff226dcf77bc1f0c6fdfe02a0454315b9a2
  designer_said: deadline.notice (decision), deadline.forget_wait (decision): confirmed in the package, from the CR CR_1:fail_notice/input.start, CR_1:setting.notice_deadline; CR_6:setting.forget_wait, CR_6:policy.forget_wait, CR_6:mark_forget_request_overdue/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 6
  answer_digest: 481f36b21484187cc3acbd3e08b88e1299b5f251b98909414d56d207d06018dc
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_6:record.contact.first_name, CR_6:policy.forget_frees; CR_6:transition.forget_any, CR_6:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 6
  answer_digest: 0d095e6063d367151350a80882e16f74ed138ea55fc5b23a9fbd2aea0f022595
  designer_said: lifecycle.forget_request (decision), record.forget_request (decision): confirmed in the package, from the CR CR_6:record.forget_request.forget_request_id, CR_6:record.forget_request.contact, CR_6:record.forget_request.member, CR_6:record.forget_request.stage, CR_6:term.forget_request, CR_6:privacy.forget_request; CR_6:transition.ask_web_wallet, CR_6:transition.ask_web_shop, CR_6:transition.settle, CR_6:transition.overdue
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 6
  answer_digest: bae3dacae7e72eb0dbde85d5be9fad19e7e0cf42c47053b302cd0dae3758200b
  designer_said: lifecycle.contact (decision), record.contact (decision), lifecycle.forget_request (decision), record.forget_request (decision): confirmed in the package, from the CR CR_6:record.contact.first_name, CR_6:policy.forget_frees; CR_6:record.forget_request.forget_request_id, CR_6:record.forget_request.contact, CR_6:record.forget_request.member, CR_6:record.forget_request.stage, CR_6:term.forget_request, CR_6:privacy.forget_request; CR_6:transition.ask_web_wallet, CR_6:transition.ask_web_shop, CR_6:transition.settle, CR_6:transition.overdue; CR_6:transition.forget_any, CR_6:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 6
  answer_digest: b2f4f8d399f33a584f37dabd9f8c8b8eda70320bea9b9a314b99fe2fd944f411
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 6
  answer_digest: 438771b86eac54e6ee1fb7add67b358654020c5f0ec1faa28631e4e020fb0ebc
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_6:policy.forget_reaches_members, CR_6:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: term.contact: confirmed in the package, from the CR term.contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: term.first_name: confirmed in the package, from the CR register_contact/first_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: term.middle_name: confirmed in the package, from the CR register_contact/middle_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: term.last_name: confirmed in the package, from the CR register_contact/last_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: term.current_email: confirmed in the package, from the CR term.current_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: term.registration_email: confirmed in the package, from the CR term.registration_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: term.web_wallet: confirmed in the package, from the CR register_contact/web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 77f42280f63155e4a4432659697fcb05f41aa8c0f048f936b5dd61a50309ad32
  designer_said: term.stage: confirmed in the package, from the CR CR_6:term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 70f8e640d8f444e1a2e0c51bb061110321ab5bf80c10f0b8c30bd2d2f1cbcf3f
  designer_said: term.forget: confirmed in the package, from the CR CR_6:term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: term.kyc: confirmed in the package, from the CR term.kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: term.verify: confirmed in the package, from the CR term.verify
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: term.notice: confirmed in the package, from the CR CR_1:term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: term.reference: confirmed in the package, from the CR CR_1:term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: term.kyc_grounds: confirmed in the package, from the CR CR_2:term.kyc_grounds
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: dcebf1ca14a398c133b1d569cb391ccada29d1ba98e648043b54de58ae60399b
  designer_said: term.pseudonym: confirmed in the package, from the CR CR_2:term.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: f395ab80931ec40e65296616fac8887900aed0176da0086dd3a5637c33b8d5a0
  designer_said: term.wallet_holder: confirmed in the package, from the CR CR_2:term.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: d31797985c494df9130cdfab64d5ac6dd514fe3bfffff69972ddebb163f974e6
  designer_said: term.forget_request: confirmed in the package, from the CR CR_6:term.forget_request
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 600a16e6e62b5d417ebc2acb5d15db5603f97789e686caa6ff790679c55931cb
  designer_said: term.member: confirmed in the package, from the CR CR_6:term.member
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 6
  answer_digest: 1ef26e884744008de3a0875e8f3e7f2121a5cd34ab89a53151247ecd50f364c9
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision), term.notice (decision), term.reference (decision), term.kyc_grounds (decision), term.pseudonym (decision), term.wallet_holder (decision), term.forget_request (decision), term.member (decision): confirmed in the package, from the CR CR_1:term.notice; CR_1:term.reference; CR_2:term.kyc_grounds; CR_2:term.pseudonym; CR_2:term.wallet_holder; CR_6:term.forget; CR_6:term.forget_request; CR_6:term.member; CR_6:term.stage; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.kyc; term.registration_email; term.verify; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
