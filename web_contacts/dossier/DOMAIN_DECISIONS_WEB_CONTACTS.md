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
  answer_digest: c59d013b7ae7a510df19f400e53f1f9f96d63a81840d7106a2b101c2e360fe8e
  designer_said: profile.problem: confirmed in the package, from the CR purpose.summary, purpose.registration, purpose.outcomes, purpose.events_now, purpose.upkeep, purpose.fields_up_front, purpose.one_database, purpose.single_source, purpose.cast, scope.later, policy.asks_notice, scope.first_response, policy.upkeep_from_registered, policy.email_proof
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d4a54b64b75951096d55ec8e4e563c8535165dd205379e67702dc98f765ab95c
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: ae0e4fe857507e264b917cde5194cdcee88ce5f48e4879620176dd3bf9ab4b7f
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3475407ed8967f97c4cf65fc91567315f779cb54b2449b975403ea2ba3c636c2
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: db930d55c1479c1ea41495b59c3d3bea208f4f3516e48bf5e199dfb6a2b6bcf7
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 4845dc3258c56331690f4baf24c55b4cbbad33c7b2584d04af2873ce312295e0
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 61196a8b2a9a7a23367f3093da6c54cdab4afa4892bb366a18c3c62d8f1ebf70
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a32f159a05c1993ea8715d862039a73b9f1c957ab41094dbcd68145e1121fb27
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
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
  answer_digest: 5768ac85db5911d8e0b331088947185ecb9063513c04bd9d94d040fdb5e56496
  designer_said: profile.authority: confirmed in the package, from the CR scope.authority, scope.owner_principal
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
  answer_digest: 2743e8dd1ec3e95d3428644480c8669c77d79630f1e5595a288f9fd355addc73
  designer_said: actor.person: confirmed in the package, from the CR actor.person, policy.roles, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 913b4cff8ce495aff82adef64dd7c7b2d5701605165a326b70b9454f1e6c4fb9
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator, policy.roles, policy.found_by_email, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: f59c0ac5935e3e4815744ed10adf895a148b10bee5473ad56d068fa3bcae97f9
  designer_said: actor.web_fun: confirmed in the package, from the CR actor.web_fun, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 7d71c4c1413a90d4b87597a85d3d8e51d2894878d041b7ce4757170ae397cd1f
  designer_said: actor.web_mail_client: confirmed in the package, from the CR actor.web_mail_client, privacy.other_members, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: d31b2e5c8306dc0520aa5ae56dc8b895f907451718794e393f3a197150fb06fa
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.web_fun (decision), actor.web_mail_client (decision): confirmed in the package, from the CR actor.contacts_administrator, policy.roles, policy.found_by_email, policy.sign_in, policy.trust_sign_in; actor.person, policy.roles, policy.sign_in, policy.trust_sign_in; actor.web_fun, policy.roles, policy.members, policy.trust_members; actor.web_mail_client, privacy.other_members, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: e40e47fd91cb0db0b6d30f82d1fd285e2945e49d5a91409cb46629e9fe190959
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 3f76f90e8eb597c612f32b456d6b460d12f9f3572e22187598e549c820ef6c7a
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: db8e2c3ef564efbdab9b06d2ce0f410352393e6a70e2459f47b138d688c6075e
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 5d3fcacb8ccc33f25400d7988ee3dc92ad6a6829492df423fa26e0191c913d70
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: c229f8549cb86e8fcc4be3f7dd59e38e2dfc79095309a975e3c25268affd2ada
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: d72ba2939ada17f2e231a686142b001fe01c16abe0f2e6df010c14a580d3861e
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 61ffe10aa4e07555d901bcb5f0af782f2699c6ef71c5c5831494a075a93f3c41
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 89c90963056521a7ea5baaf6e0bcd517c2ac5f3d1e386f211e97f23ceb11fc7f
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0ae9cd30f61c1389e0be72db557aaac838b9d61399ad7916484c8c7685d0a60a
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: c3de00e3d30a8697f2b8d9d6208e116b2208d10846fbfe083cc82735d8dcecbf
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7efa1753dad054a4115936ee0471d8b59a5cd0d3089264196e9cc967fbb33ebb
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8b4357e95244277672ca59d202d82d90ad0c42b922a9aeabe430d0dcbd64f5fd
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 582d16ead25dfac887e4954f177784e8e3ab292519ce9da88604f581990e70f1
  designer_said: workflow.give_address: confirmed in the package, from the CR workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: f1a35c43e2ba1542b5018c698132c1e604cbc8a648c3e6920e5de0236881d873
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 11ce89f56db43fd0d8a45b3e8beee3104d0feae466f9bc5c9c147e2495023529
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: b5b685ea1c461eddd935421a7fe8087e372187e1e09ed3a70d958cb68f8a1ee7
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 0168988892b357df96779b7f31442e9c75709f94cf80b2406ac06310cbadcf9a
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: a79063877807767a5dac5097e7b6a07f0ec216b59137a62dcb98d4baaf9a15d5
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 2d934fb840523d1cd7e602671e58c8675fc603f6f66c782295f4bde86f375d90
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 246a6e4f60925bb170bea97f199748ed93dd99e9b14166cb1ee2203d7e02de91
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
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
  answer_digest: 33376f1148a3b2515f4cade2411bb0a999ac2dac05b3b883daddbd83b1691804
  designer_said: profile.federations: confirmed in the package, from the CR scope.authority, scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: d43d92111a434a56d33d57bb88e195eea2bebdb0274f53101fa12765b0f01a52
  designer_said: profile.federations: confirmed in the package, from the CR scope.authority, scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 0
  answer_digest: a818af2d2ef37f061277876825e6b743bde716fe4fdae95161bfad03f435d84d
  designer_said: separation.own_contact: confirmed in the package, from the CR policy.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 0
  answer_digest: 15ac90d9580d70081e9e81e3c6c487c98fcfd557de7493d8a214f090bc2892f0
  designer_said: separation.own_contact: confirmed in the package, from the CR policy.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 436ef33ba8d48b897c54a2b93939ddc26df4a8fa0e44eaf5f68ad46a94f0aa35
  designer_said: disclosure.own_details: confirmed in the package, from the CR privacy.own_details
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 466190ff4763d50096a971a49cd9dd364d2fc077616c5707e52c3cd1a33d88bb
  designer_said: disclosure.staff_details: confirmed in the package, from the CR privacy.staff_details
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: ffd3f50d3b1836a1b6af5ee40ab9ca8dc4a82c1c3902ffe9a05ba09604cf801d
  designer_said: disclosure.mail_details: confirmed in the package, from the CR privacy.mail_details, privacy.address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 6f1bab09d8be732c9544c55146da02de077ca581a546987eb6bbe00032a74ed4
  designer_said: disclosure.own_registration: confirmed in the package, from the CR privacy.own_registration, register_contact/rule.already_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: b2cc49f6acf3b38971aabc599da86d429fac9290885a795d2fe3fe4f0f15ff57
  designer_said: disclosure.address_in_use: confirmed in the package, from the CR privacy.address_in_use, confirm_contact_email/rule.email_taken
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 7562e24d745b0ff23665e4a522d671c649d9dca391e7bc85c73789c34e9f93b8
  designer_said: disclosure.own_details (decision), disclosure.staff_details (decision), disclosure.mail_details (decision), disclosure.own_registration (decision), disclosure.address_in_use (decision): confirmed in the package, from the CR privacy.address_in_use, confirm_contact_email/rule.email_taken; privacy.mail_details, privacy.address; privacy.own_details; privacy.own_registration, register_contact/rule.already_registered; privacy.staff_details
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 86cddc70d163cf7d484248020301590ec49d68fdc8147a0a2d2fdabaecb1b378
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 90aea3de018f190ee859b0c1cf4c6f9f0dcbeeb06ffa678178cca86d5d3a5cde
  designer_said: workflow.list_contacts: confirmed in the package, from the CR policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 09207a267898c2cb22db9dd065c0ab5f823b7beb1ac95460c38dcfa54903d493
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 320dc4177447a9a8d54c6dffaf0aaa80a80102284a676495369f301026c63e38
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 5ccadbc55a9e3f0ab25aaab27c1b7083544e12aaf39569678a0f9fa944980de9
  designer_said: workflow.forget_contact: confirmed in the package, from the CR policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 22136d0abfd05954c7110da17d1aca241d84e102dd57015799b07cb8804f9715
  designer_said: workflow.verify_person: confirmed in the package, from the CR purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: da4120d355f63a7f63be78e1aa7bae522d31d4c375b249cf52a570f6c535ef8a
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 9a275bd0afe03e663cb1ad1457356996656bfd1090ca994afa79291f428af222
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: workflow.give_address: confirmed in the package, from the CR workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: edab8721ef2c6ea9e7febfc78dba390b8dff712a275304302d0c050fb971e9e0
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision): confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, forget_contact/step.delete, policy.forget_frees, workflow.forget_contact, event.contact_forgotten, policy.check_order, forget_contact/input.start, forget_contact/contact, forget_contact/rule.permission, forget_contact/end.forgotten, forget_contact/step.every_stage, forget_contact/step.pending_notice, policy.not_authorized, policy.reference, transition.forget_any, policy.roles, policy.found_by_email; policy.upkeep_refusal, list_contacts/step.list, workflow.list_contacts, event.contacts_listed, policy.check_order, list_contacts/input.start, list_contacts/stage, list_contacts/rule.permission, list_contacts/end.listed, list_contacts/step.every_stage, policy.not_authorized, policy.reference, policy.notice_stages, policy.roles; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; purpose.single_source, actor.web_fun, policy.registration_service, verify_person/step.answer, policy.upkeep_refusal, workflow.verify_person, event.person_verified, policy.check_order, verify_person/input.start, verify_person/current_email, verify_person/rule.permission, verify_person/end.verified, policy.roles; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.give_address, give_address/input.start, give_address/contact, give_address/rule.permission, give_address/end.given, give_address/end.not_pending, policy.not_authorized, policy.reference, privacy.address, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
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
  answer_digest: a12551859bf4f1527ef6c2f79fcc512cb5d282bc96c8e71036a6745b7c931eee
  designer_said: register_contact/rule.valid_email: confirmed in the package, from the CR register_contact/current_email, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: ac279679dc7255fb9ef38c9eac8215eb5d32416928f95d4718ef8e8f075da053
  designer_said: change_contact_email/rule.valid_email: confirmed in the package, from the CR change_contact_email/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 38b4387daa4bbbf3ac70be1ed9895e01200380ce20bfec4ead4563f854971df2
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
  answer_digest: 54146d9f0d21657bebaccfe51f920b7e3d6293e5542bf089e2934b5608c29681
  designer_said: event.new_email_waiting: confirmed in the package, from the CR event.new_email_waiting
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 3fa73f7c218e95eff5eec2cd78a979c5c3bc595f09a4dcaeba533f5a5d53545a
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
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: event.registration_completed: confirmed in the package, from the CR event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 560b20d57230e362514cfd812aa99e63616f1108e1cb802d482e4b38ad394402
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.new_email_waiting (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision): confirmed in the package, from the CR event.address_given; event.contact_email_changed; event.contact_forgotten; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.new_email_waiting; event.non_delivery_confirmed; event.notice_failed; event.notice_retried; event.notice_uncertain; event.person_verified; event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cec550be66bda2ba4f263b35a7c279d735e009f16e5ce59527429c274076e8b8
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ee9ffcfc6149aad42d7bde9de73de533fe6114c400c754b6d27ca2c9d18f934f
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 68f0519f38096df79f1ba72f24dbf48ad94ce4aa38669a1a0f68f4bb982aef4f
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 01c084b1d0d568c69713d63fcb0b4e3cda14658edcf63fda68f0fed68ccb0c13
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
  answer_digest: dd04373b320ea91a8b8e779b9b2b5781e6ab9549eefe07dbed7291b5b5e1c541
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 67b81fddb9faca162c288ea9310ad4134704e6bc6b54a6a2bdbc3a2275c02138
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4ddb5b274b04c7de649c63734a674045f6f2a307914c1a9ffe0801eef8948f36
  designer_said: register_contact/case.administrator_registers: confirmed in the package, from the CR register_contact/case.administrator_registers, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9dec70604858b50741b2a08f4914f2737c7a3a8eb992a7de80d05d114291bf3a
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c3e7124b25d7f1e4f11c7727b72abf925119d30debcf8299b3ca1dfdf4cf529f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ffcd5e5d89ff88b3c57883d79f9f747c0129aba1ba1fc489b63244bed13fb3a6
  designer_said: view_contact/case.unknown_contact: confirmed in the package, from the CR view_contact/case.unknown_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cfd44ad5f9bfe79a6f0e3a6c89288c2f7fd757ad5c38a06ed5acfe78d3c4c487
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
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
  answer_digest: 48396ae07be83870907b5a10b408ecbfceecfa6d536569b503637a098de639b7
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 95413f0e31b173ba4dfbc25aaedeea967a4bfdd1b8f126dafb3f236b3ab61d52
  designer_said: change_contact_email/case.new_address_waits: confirmed in the package, from the CR change_contact_email/case.new_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4f69c417c212948a0cc537c82603a8ae99987dc2875f3f09ec687facb91d6c6b
  designer_said: change_contact_email/case.taken_address_waits: confirmed in the package, from the CR change_contact_email/case.taken_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f2dd40edfa29bf804cec6690dcdc5419b1b875357e612ea2b1badac121589982
  designer_said: change_contact_email/case.another_request: confirmed in the package, from the CR change_contact_email/case.another_request, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7f736a8d9d94ec102fd598b57f51350674fa5fb4f9d82289ecc85c1d2981a915
  designer_said: change_contact_email/case.free_address_waits: confirmed in the package, from the CR register_contact/case.waiting_address_is_free, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a610fceed5b4b788c6a33bf08e78055b8e0c05cc37218aaf39833ce58c6f1e72
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1768f4a6407844201590b9020769027602d3858f8eb6045a4f830de8740a0c0c
  designer_said: change_contact_email/case.wrong_stage: confirmed in the package, from the CR change_contact_email/case.wrong_stage, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 59d33d010a4349e7a316291b97970237aced7d8973a9b11044bc58257cf1a42c
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 94e4bb9086291703265e51b0d0da41ca62a7d8530ae5c60574aaef034b9b92ce
  designer_said: change_contact_email/case.another_contact: confirmed in the package, from the CR change_contact_email/case.another_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4db50eb22647991c1e097bd38dfbb5c508e927879f5e5e111ea21432e41550a2
  designer_said: change_contact_email/case.unknown_contact: confirmed in the package, from the CR change_contact_email/case.unknown_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e1570c24d1cc8ff1670be393d16ba7232dc730179f9ba1ddec10000526ad9519
  designer_said: confirm_contact_email/case.confirms: confirmed in the package, from the CR confirm_contact_email/case.confirms, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: efac1f377efccc6573016a2f99b58f1aa12e3032b4a8d32fbb5d87f40450d7bf
  designer_said: confirm_contact_email/case.stranger: confirmed in the package, from the CR confirm_contact_email/case.stranger, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4bb262290352601faba91a7a95a0ef9b65a4d45c7dbe0500489fb5d72479fe47
  designer_said: confirm_contact_email/case.old_address: confirmed in the package, from the CR confirm_contact_email/case.old_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f81e2b19d0a685b2d8d77671c42355531a74f4334250e37962a8b4f40b7f4521
  designer_said: confirm_contact_email/case.nothing_waits: confirmed in the package, from the CR confirm_contact_email/case.nothing_waits, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c5dff12bb79ed20721baa5592f36d51d04bf26618e2a21fd7106895e1baf6b1e
  designer_said: confirm_contact_email/case.works_once: confirmed in the package, from the CR confirm_contact_email/case.works_once, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0767a66d48ee7eaafea35eda5506697df9dba95ab1a5789be48c514e258cd621
  designer_said: confirm_contact_email/case.last_request_counts: confirmed in the package, from the CR confirm_contact_email/case.last_request_counts, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 486cbc6915ec467e76ff623a24ff9ac8fb48b2361a33eaf9f4bdeb916fdfcabc
  designer_said: confirm_contact_email/case.taken_address: confirmed in the package, from the CR confirm_contact_email/case.taken_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 474bf2e70e446c7a3d045ca69c7ae4cdf77c93ef6196743dbbc4c24ae499b36d
  designer_said: change_contact_email/case.first_address_again: confirmed in the package, from the CR confirm_contact_email/case.back_to_the_first, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a37438b702bd1843e1670a92b7c11cd7c83d3fe7092b81fc4264957a03470da6
  designer_said: confirm_contact_email/case.back_to_the_first: confirmed in the package, from the CR confirm_contact_email/case.back_to_the_first, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6d569d09f112b56e21544fd09bdf82a6b181a6a9fea0a659ada3457f5be46d88
  designer_said: confirm_contact_email/case.unknown_contact: confirmed in the package, from the CR confirm_contact_email/case.unknown_contact, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 61af0cd7590df389cf164e0dc0def82ee82d87fe28820d61157013f68b9a7852
  designer_said: confirm_contact_email/case.unnamed_caller: confirmed in the package, from the CR confirm_contact_email/case.unnamed_caller, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ed770309f027fc0b01538926f8bbd102d91bfe1f258b0287e6a6205221fbe770
  designer_said: view_contact/case.waiting_address_opens_nothing: confirmed in the package, from the CR view_contact/case.waiting_address_opens_nothing, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 10ee1f6b96c3bba1e9bb1a68265a833fdd0b25d9ca251cc6f7b5e18adeac1e02
  designer_said: register_contact/case.waiting_address_is_free: confirmed in the package, from the CR register_contact/case.waiting_address_is_free, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5b9cfb8607237680fe15d8729ef839233f10ac8bfe6ded5d220da301ecb449fb
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 37e046ef4af022820af25ef67298d52bbd168f304d7c1b466560b7496d435ac6
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR forget_contact/case.person_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ffce7fdd3641dc3ac8bbc2ea3970de2412f0bc21903748f670c6db3cf00fba1b
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: df4a3665612ce074f15f31cd2b14e47d28d9e36608f9b21cd78f99764fe480c6
  designer_said: forget_contact/case.unknown_contact: confirmed in the package, from the CR forget_contact/case.unknown_contact, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1438d0d0001ae63597c9a5033ba2d18741a72dd4f679a18a5dbfbb7f2bd87ef5
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fcee6d26cca435d39460d70246830021c1203a0b419d37d0c0b1fb42ae05a931
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR forget_contact/case.administrator_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ad9f499130ce5a8e95e0c8510e9e627dffd8387c9eeb880c50135ca153c1a859
  designer_said: verify_person/case.registered: confirmed in the package, from the CR verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 492eb108d751756a25c0765d0525dc93d5dce7c2b138dd66b22784229819a89c
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 17c93525bf33b560225484436403d2b29b7b720c082c703a827d7a88ed942904
  designer_said: verify_person/case.only_web_fun: confirmed in the package, from the CR verify_person/case.only_web_fun, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 99f22c4904c3b2bb78e50c386c7a694d559535d4b013d6ea75ee4bdaf78784e3
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR complete_registration/case.notice_sent, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR complete_registration/case.gomer_notice_sent, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d244e224e96c07a4872f8930d93c036b0d7271d0ad1475f58e0695ab2fdd8355
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR complete_registration/case.person_may_not_complete, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR fail_notice/case.notice_not_sent, testing.after_notice, fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR fail_notice/case.administrator_may_not_fail, testing.after_notice, fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR mark_notice_uncertain/case.answer_lost, testing.after_notice, mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bab6162651b053b12a50b1a2ff87327ed96b774a8aaea64787ddf73ea164530c
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR retry_notice/case.administrator_retries, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2732a107fd0048c83e84d550747c9d57f191bd172241f92c1d58ad12eb445974
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR retry_notice/case.person_may_not_retry, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 11fc44237f6c71f8fc813ab19a5fc34636ac84858db6e285e941243b86814308
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR retry_notice/case.pending_not_retried, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 48e736de375a2aa548526cb682e60f37d0a38eae7099feeb29158eb5c6a1d0dc
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR confirm_non_delivery/case.administrator_confirms, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 81f89192e67f910653fcd6ba639b3a6c8759a82fbd387381bea49acc1e18d1bd
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR confirm_non_delivery/case.person_may_not_confirm, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR give_address/case.pending_notice, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR give_address/case.notice_settled, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR give_address/case.administrator_may_not_ask, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ff35dfb7b3153c150ee2af24f724ee6fb3e6ac2101654068d169e4bed57f473c
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR verify_person/case.notice_waits, testing.after_notice, verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR mark_notice_uncertain/case.administrator_may_not_mark, testing.after_notice, mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 69ed041cb693c65f86cb13786f0a58c624c256ed6176967545cec4977c783464
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR forget_contact/case.notice_waits, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1302137175df5bcb783d6bc9f5458ca7df1b59a82b0cab7d05310c0c8fee8d87
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR forget_contact/case.notice_failed, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 02ea1d9f139f824fc0a45eeb9370b0b79bc1a6a7a4f16bbf2ad9020b6eba355c
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR forget_contact/case.notice_uncertain, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f85d8ed1ed57c5ed4d461061b2ff7b492da39aa3a93fe5b4d8fcbedd5e35f57c
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR give_address/case.forgotten_person, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a4cf5b57b0f7af2a47b97885ac1b20459b26efad087a05bc400bff847862f0bf
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR forget_contact/case.changed_email, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 887fa8c3197579829c86b48551f553a7eb760ca68ae39a959a3fded288ef2baf
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR register_contact/case.inherits_nothing, testing.after_notice, register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4074a9bffb5065719b2da793edd218ab0972db8a70abfbe10a9c549fa96fe22a
  designer_said: register_contact/case.taken_address_of_another: confirmed in the package, from the CR register_contact/case.taken_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bf21b4eaac07251968e150c05d14b215d22a335762818c9eb6d142cb2e72db58
  designer_said: register_contact/case.free_address_of_another: confirmed in the package, from the CR register_contact/case.free_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b789ce66ef0c9cabd2cbd70a06e48c4f68e311fda782a754a516f362855073e7
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), register_contact/case.administrator_registers (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unknown_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.new_address_waits (decision), change_contact_email/case.taken_address_waits (decision), change_contact_email/case.another_request (decision), change_contact_email/case.free_address_waits (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.wrong_stage (decision), change_contact_email/case.unnamed_caller (decision), change_contact_email/case.another_contact (decision), change_contact_email/case.unknown_contact (decision), confirm_contact_email/case.confirms (decision), confirm_contact_email/case.stranger (decision), confirm_contact_email/case.old_address (decision), confirm_contact_email/case.nothing_waits (decision), confirm_contact_email/case.works_once (decision), confirm_contact_email/case.last_request_counts (decision), confirm_contact_email/case.taken_address (decision), change_contact_email/case.first_address_again (decision), confirm_contact_email/case.back_to_the_first (decision), confirm_contact_email/case.unknown_contact (decision), confirm_contact_email/case.unnamed_caller (decision), view_contact/case.waiting_address_opens_nothing (decision), register_contact/case.waiting_address_is_free (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), forget_contact/case.unknown_contact (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_web_fun (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), register_contact/case.taken_address_of_another (decision), register_contact/case.free_address_of_another (decision): confirmed in the package, from the CR change_contact_email/case.another_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.another_request, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.new_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.taken_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.unknown_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, policy.found_by_email; change_contact_email/case.wrong_stage, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; complete_registration/case.gomer_notice_sent, testing.after_notice, complete_registration/testing.defaults; complete_registration/case.notice_sent, testing.after_notice, complete_registration/testing.defaults; complete_registration/case.person_may_not_complete, testing.after_notice, complete_registration/testing.defaults; confirm_contact_email/case.back_to_the_first, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; confirm_contact_email/case.back_to_the_first, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.confirms, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.last_request_counts, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.nothing_waits, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.old_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.stranger, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.taken_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.unknown_contact, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.unnamed_caller, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.works_once, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_non_delivery/case.administrator_confirms, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email; confirm_non_delivery/case.person_may_not_confirm, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email; fail_notice/case.administrator_may_not_fail, testing.after_notice, fail_notice/testing.defaults; fail_notice/case.notice_not_sent, testing.after_notice, fail_notice/testing.defaults; forget_contact/case.administrator_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, testing.after_notice, policy.found_by_email; forget_contact/case.changed_email, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.notice_failed, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.notice_uncertain, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.notice_waits, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.person_forgets, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, testing.after_notice, policy.found_by_email; forget_contact/case.unknown_contact, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, policy.found_by_email; give_address/case.administrator_may_not_ask, testing.after_notice, give_address/testing.defaults; give_address/case.forgotten_person, testing.after_notice, give_address/testing.defaults; give_address/case.notice_settled, testing.after_notice, give_address/testing.defaults; give_address/case.pending_notice, testing.after_notice, give_address/testing.defaults; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; mark_notice_uncertain/case.administrator_may_not_mark, testing.after_notice, mark_notice_uncertain/testing.defaults; mark_notice_uncertain/case.answer_lost, testing.after_notice, mark_notice_uncertain/testing.defaults; register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice; register_contact/case.administrator_registers, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.free_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.inherits_nothing, testing.after_notice, register_contact/testing.defaults; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice; register_contact/case.taken_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.waiting_address_is_free, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; register_contact/case.waiting_address_is_free, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; retry_notice/case.administrator_retries, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; retry_notice/case.pending_not_retried, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; retry_notice/case.person_may_not_retry, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.notice_waits, testing.after_notice, verify_person/testing.defaults; verify_person/case.only_web_fun, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation, testing.after_notice; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.unknown_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.waiting_address_opens_nothing, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 60195de73b71c30ff8b95883d39ee6cc171875c5d7525b94efa02bf2ce9a5b09
  designer_said: listener.registration: confirmed in the package, from the CR workflow.verify_person, policy.registration_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: e740038cc21fd1b3542a1d2910c13c601d9f0d2b957731d031ac6adcd1c7495f
  designer_said: listener.notice_sent: confirmed in the package, from the CR workflow.complete_registration, policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: c3d9428937850411d5d3b986e89163fe1602b51f6bb162f0ea25abc4b272006b
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR workflow.fail_notice, policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 7dca1fccc906c427bf78345d47e96b5bb9d2df580d37dab1677d228e45649fe3
  designer_said: listener.no_address: confirmed in the package, from the CR workflow.fail_notice, policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 79470b1498109ab14240c8899584f80564897fea50bb3727261d3dc02bf6135b
  designer_said: listener.notice_refused: confirmed in the package, from the CR workflow.fail_notice, policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 584667dcd2020daefeec0fd4624cb1da35e58df0abb44d057c9ab8401590c581
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, policy.settles_once
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: e31a8a868ed94e86944b5a6e1ee7f15af3e77bd4abb6e34177e80666a6e4619b
  designer_said: listener.address (decision), listener.registration (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision): confirmed in the package, from the CR workflow.complete_registration, policy.settles_once; workflow.fail_notice, policy.settles_once; workflow.give_address; workflow.mark_notice_uncertain, policy.settles_once; workflow.verify_person, policy.registration_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 43c2a5ca2e03cc415d8be76c68f2f7243b8b4108d2a08679a48240ac3733325d
  designer_said: deadline.notice: confirmed in the package, from the CR fail_notice/input.start, setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: b274164c9e4707a27c63f29ca2db7f647f756541a53824af9e06d54fe0e350bb
  designer_said: deadline.notice: confirmed in the package, from the CR fail_notice/input.start, setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: b83100c67c72a79d9641dcc1538339be27c091563ffa1ff5a96e4211230bfd9d
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.waiting_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared, policy.own_record, policy.email_proof, policy.waiting_email, privacy.protected_fields; record.contact.stage, transition.forget_any, transition.await_notice, transition.change_email, transition.confirm_email, policy.notice_stages, policy.upkeep_from_registered, workflow.change_contact_email, workflow.confirm_contact_email, workflow.verify_person, verify_person/step.registered_only, transition.complete, transition.fail, transition.uncertain, transition.retry, transition.confirm
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: d309c2350158893c00da5e74c45746bedaecbeb68f75aec8891acc702be3b551
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR policy.one_record, record.contact.contact_id, record.contact.first_name, record.contact.middle_name, record.contact.last_name, record.contact.current_email, record.contact.waiting_email, record.contact.registration_email, record.contact.web_wallet, record.contact.stage, record.contact.kyc_grounds, record.contact.wallet_address, policy.email_taken, policy.email_key, policy.no_other_change, policy.email_prepared, policy.own_record, policy.email_proof, policy.waiting_email, privacy.protected_fields; record.contact.stage, transition.forget_any, transition.await_notice, transition.change_email, transition.confirm_email, policy.notice_stages, policy.upkeep_from_registered, workflow.change_contact_email, workflow.confirm_contact_email, workflow.verify_person, verify_person/step.registered_only, transition.complete, transition.fail, transition.uncertain, transition.retry, transition.confirm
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
  answer_digest: 177d621d78807f5391a0f80a70d1ae876372f3e551c1190e920cec0b8012c7a3
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries, policy.on_refusal, policy.not_authorized
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 2e15101f9d9e9525302c6bdfacb186bddfecfeb36483e1ba82f9b92c692126f3
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries, policy.on_refusal, policy.not_authorized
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
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: service.address: confirmed in the package, from the CR scope.address_service, workflow.give_address, privacy.address, setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 21478d291c7a48d84d2a90b1f342d577860cf5451c0b98fb97140dd955e9752c
  designer_said: service.registration: confirmed in the package, from the CR policy.registration_service, workflow.verify_person, verify_person/step.answer, setting.registration_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: e4071b14cdcb24eabd77ab872543e6ee1dff72c3d3761df9c0b3d80f26725908
  designer_said: service.address (decision), service.registration (decision): confirmed in the package, from the CR policy.registration_service, workflow.verify_person, verify_person/step.answer, setting.registration_wait; scope.address_service, workflow.give_address, privacy.address, setting.address_wait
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
  answer_digest: 0335e4c96784ca6f4ebab7f0824d048d360cf2b93c8a878e6add95b7a16b62a4
  designer_said: term.waiting_email: confirmed in the package, from the CR term.waiting_email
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
  answer_digest: d1491366030fec73049aac2d508f317b4e7c3326fe68893c2bc774571f3ce40f
  designer_said: term.stage: confirmed in the package, from the CR record.contact.stage, term.stage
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
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: term.notice: confirmed in the package, from the CR term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: term.reference: confirmed in the package, from the CR term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 88aa81a245dd458b55fbee3f592ba9e0f24c3e6139b83d42f1b7dab107d63f06
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.waiting_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision), term.notice (decision), term.reference (decision): confirmed in the package, from the CR record.contact.stage, term.stage; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.forget; term.kyc; term.notice; term.reference; term.registration_email; term.verify; term.waiting_email; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 1
  answer_digest: 384b43dad42b21de77c310cb210dba9ad1a75695c27d96307a824e5d50f3eff9
  designer_said: profile.problem: confirmed in the package, from the CR CR_1:scope.change, CR_1:scope.later, CR_1:policy.enroll, CR_1:policy.forget_reaches_members, CR_1:purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: d4a54b64b75951096d55ec8e4e563c8535165dd205379e67702dc98f765ab95c
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ae0e4fe857507e264b917cde5194cdcee88ce5f48e4879620176dd3bf9ab4b7f
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 3475407ed8967f97c4cf65fc91567315f779cb54b2449b975403ea2ba3c636c2
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: db930d55c1479c1ea41495b59c3d3bea208f4f3516e48bf5e199dfb6a2b6bcf7
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: e6c02bfa1ca1f4ef5a237514f10ec249cfcf906f642a41934d14b56121b28b9a
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 61196a8b2a9a7a23367f3093da6c54cdab4afa4892bb366a18c3c62d8f1ebf70
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ca83e93e07bcb65e61fcbb915722bf8e42dd80a8a1009ea425f99b19d920f5ad
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 416c43bd767ffd91da125f267c108d83d315a2968024988ef495310ea085092e
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: bda87da81c51be4322a20dd03f4d6760f2c82be77a4b34549b89fdaa2c1ecd79
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: f845786fe77347d8bc9290622aa19d3754efad637eef699825acfb1f74a3bda9
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ec5c43d36302e2198b96bfcb8a7a814189c52516ae55fb4bf8bf5a704080ac9b
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ae25b8131fd1cc044a174bf7fb0d6987a6209cffee3293e9c208954397552901
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: bcbdf35a3160aaf664ec0d14658a7a5df573de0002442698654d9109cfd99afc
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: cc38e53d15ac568173e72eda2ab3ab3169d9542cc072edf1ea02e41904c0638f
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: dfe3b80ecdbfd916ad518ae2e222fee901397187fddf752feea4a374c6c4c7c3
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages; CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers; CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers; CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees; CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice; CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers; CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages; CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests; CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 2743e8dd1ec3e95d3428644480c8669c77d79630f1e5595a288f9fd355addc73
  designer_said: actor.person: confirmed in the package, from the CR actor.person, policy.roles, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 913b4cff8ce495aff82adef64dd7c7b2d5701605165a326b70b9454f1e6c4fb9
  designer_said: actor.contacts_administrator: confirmed in the package, from the CR actor.contacts_administrator, policy.roles, policy.found_by_email, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: f59c0ac5935e3e4815744ed10adf895a148b10bee5473ad56d068fa3bcae97f9
  designer_said: actor.web_fun: confirmed in the package, from the CR actor.web_fun, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 7d71c4c1413a90d4b87597a85d3d8e51d2894878d041b7ce4757170ae397cd1f
  designer_said: actor.web_mail_client: confirmed in the package, from the CR actor.web_mail_client, privacy.other_members, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 5c48c665a0c497498c647f5f389b01ce663ba8990ef9ca9cee36935fed06257a
  designer_said: actor.web_wallet: confirmed in the package, from the CR CR_1:actor.web_wallet, CR_1:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 93f76502a9064618c306d8445e84ca6d6c089edd07947efd3c413f67fa1b045e
  designer_said: actor.web_shop: confirmed in the package, from the CR CR_1:actor.web_shop, CR_1:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: cd3f4be8999b37943585bf6eae07b1d9ca6e53db51b0962db20d2e1d0ce7f3d7
  designer_said: actor.person (decision), actor.contacts_administrator (decision), actor.web_fun (decision), actor.web_mail_client (decision), actor.web_wallet (decision), actor.web_shop (decision): confirmed in the package, from the CR CR_1:actor.web_shop, CR_1:policy.shop_reaches; CR_1:actor.web_wallet, CR_1:privacy.member_requests; actor.contacts_administrator, policy.roles, policy.found_by_email, policy.sign_in, policy.trust_sign_in; actor.person, policy.roles, policy.sign_in, policy.trust_sign_in; actor.web_fun, policy.roles, policy.members, policy.trust_members; actor.web_mail_client, privacy.other_members, policy.roles, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: e40e47fd91cb0db0b6d30f82d1fd285e2945e49d5a91409cb46629e9fe190959
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 3f76f90e8eb597c612f32b456d6b460d12f9f3572e22187598e549c820ef6c7a
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: db8e2c3ef564efbdab9b06d2ce0f410352393e6a70e2459f47b138d688c6075e
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 5d3fcacb8ccc33f25400d7988ee3dc92ad6a6829492df423fa26e0191c913d70
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c229f8549cb86e8fcc4be3f7dd59e38e2dfc79095309a975e3c25268affd2ada
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: d72ba2939ada17f2e231a686142b001fe01c16abe0f2e6df010c14a580d3861e
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 61ffe10aa4e07555d901bcb5f0af782f2699c6ef71c5c5831494a075a93f3c41
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 89c90963056521a7ea5baaf6e0bcd517c2ac5f3d1e386f211e97f23ceb11fc7f
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 0ae9cd30f61c1389e0be72db557aaac838b9d61399ad7916484c8c7685d0a60a
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c3de00e3d30a8697f2b8d9d6208e116b2208d10846fbfe083cc82735d8dcecbf
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 7efa1753dad054a4115936ee0471d8b59a5cd0d3089264196e9cc967fbb33ebb
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8b4357e95244277672ca59d202d82d90ad0c42b922a9aeabe430d0dcbd64f5fd
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 582d16ead25dfac887e4954f177784e8e3ab292519ce9da88604f581990e70f1
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a8b18428aae27b0e36e113c2e185f5de8571cf9e8916edfa23826aff062b3998
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 63b833d631b9628262a7590fb5f86183e87a092972ce5ba6285ac90acd9511a1
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 5de9bdbd60391327493f0b2eb64b1661e6cd0782ff1e3881591bd3a0286dfc0f
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 2744645ce44dccbebc7113711f270b27c0529f21caa747ed57fe07b046cd1772
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 92a1837193fab367b164191894e2436c95aa02a48b266c9529c6806c8e8cb32f
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: d018c2162a48aa2e4fe8cac7a732faa6f04419ed0aa7d3557f46f05a02910995
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a7b637ad11d78c048cfab97803370df1644a2bd695a2f350faa1ab3c2d610bd3
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 5fba31e2906c429aa38ac4602ea6bf7a520acce517b9d0256fdcfccbfe517307
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 9ce99847490766f81437db32f8837b2b158aa0b5aa8d125c7a5f380375346cc4
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c7c8e3b0a4b2b901aced10cabee7d33ae1f8ff56f28a919b764c2c453cd2cb5e
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: fc862035529ae241d9f81986e449c61c25fdfa6c62fced86e79ca4c00fb4ac0a
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 0e82e03ac8f7555be00f375168438064774fc4004f016e491cdfc2bd31c7e843
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages; CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers; CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers; CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees; CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice; CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers; CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages; CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests; CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 11ce89f56db43fd0d8a45b3e8beee3104d0feae466f9bc5c9c147e2495023529
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: b5b685ea1c461eddd935421a7fe8087e372187e1e09ed3a70d958cb68f8a1ee7
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 0168988892b357df96779b7f31442e9c75709f94cf80b2406ac06310cbadcf9a
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: a79063877807767a5dac5097e7b6a07f0ec216b59137a62dcb98d4baaf9a15d5
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: c1eeab2f2dd2fd3b91ab5b5697b32eb71043edc41aaa3b3950d49c43b3f7e68d
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 15c747519876a3adc40466f5820b055bb2642b10bb1dd8d4f14a532a8981f34a
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: f4298ea3e86c8dabeb9ac5ec45498b84202e515fc0ea522025e2cb0fa5054b48
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: f662269a85f1cd568bb245cbc6b6fe3b5724b9db1784e99402f0497c86c6f3e8
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: b924612b814e2d01cfd6395b02f7b6f42e53e90b7c283c9b15950a84a9e6cf86
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 4b1e2d2049fb37512045037db19244a20072813e0fb9a99f12a1c9f146e40f32
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 02c5bb14b117e475b4ab89f19207b738486d9befb34282b6be62001f63206304
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 2da20076ef5910e49130225c37655a1c81e01c924711a4077b63179c1526c2b9
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages; CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers; CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers; CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees; CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice; CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers; CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages; CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests; CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 88c64e1a6bc40887c0ee413f39385ac6f3acdc953cb1af5e37fab179098ae2d5
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: a0ed5b9ac17158bd622adbab3fd2442edb6534e9e565936c2f3d15462a3aff8f
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 1
  answer_digest: a818af2d2ef37f061277876825e6b743bde716fe4fdae95161bfad03f435d84d
  designer_said: separation.own_contact: confirmed in the package, from the CR policy.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 1
  answer_digest: 98e6b204b14fe255eba507b3ea8e6013997ba81f67967d349d2c9420662f7194
  designer_said: separation.own_kyc: confirmed in the package, from the CR CR_1:policy.own_kyc, CR_1:accept_kyc/rule.own_record, CR_1:reject_kyc/rule.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 1
  answer_digest: 153d0c0d69d45b5cacaa660452aa948953a063f5be7bec3531319c43c500ae8f
  designer_said: separation.own_contact (decision), separation.own_kyc (decision): confirmed in the package, from the CR CR_1:policy.own_kyc, CR_1:accept_kyc/rule.own_record, CR_1:reject_kyc/rule.own_record; policy.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: workflow.register_contact: confirmed in the package, from the CR register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 86cddc70d163cf7d484248020301590ec49d68fdc8147a0a2d2fdabaecb1b378
  designer_said: workflow.view_contact: confirmed in the package, from the CR policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: workflow.list_contacts: confirmed in the package, from the CR CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 09207a267898c2cb22db9dd065c0ab5f823b7beb1ac95460c38dcfa54903d493
  designer_said: workflow.change_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 320dc4177447a9a8d54c6dffaf0aaa80a80102284a676495369f301026c63e38
  designer_said: workflow.confirm_contact_email: confirmed in the package, from the CR policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 7ba309a2d3d3164e2603b7c8a5ca9e735d8d8c0e59cda63eef1465d938e487bf
  designer_said: workflow.forget_contact: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 3062cf576c673dafbaf1f7c59943e059d758acff13026972ccd7d1f1d2b4502d
  designer_said: workflow.verify_person: confirmed in the package, from the CR CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: workflow.complete_registration: confirmed in the package, from the CR workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: workflow.fail_notice: confirmed in the package, from the CR workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: workflow.mark_notice_uncertain: confirmed in the package, from the CR workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: da4120d355f63a7f63be78e1aa7bae522d31d4c375b249cf52a570f6c535ef8a
  designer_said: workflow.retry_notice: confirmed in the package, from the CR workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 9a275bd0afe03e663cb1ad1457356996656bfd1090ca994afa79291f428af222
  designer_said: workflow.confirm_non_delivery: confirmed in the package, from the CR workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: workflow.give_address: confirmed in the package, from the CR CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: a0e2dd6acae58e8e66b416df046d99b1ec0e31c86adce0f2902e3cfb09bab29e
  designer_said: workflow.accept_kyc: confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 7f6f77cd96988aabcb6d77f6ff563cfc57396d1f073b9393f04e952d88c26fcc
  designer_said: workflow.reject_kyc: confirmed in the package, from the CR CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: workflow.give_pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: workflow.request_wallet_notice: confirmed in the package, from the CR CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: workflow.complete_wallet_notice: confirmed in the package, from the CR CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: c68062c2e49fbd1d6851aece355d28c19cc4bcaf074596c1c4f0edd356ed98c4
  designer_said: workflow.vouch_for_shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 965fb9b6270fc1aec99c0bf30a0a12d0dbe839c02c37edb5eff32b9e9e0656e6
  designer_said: workflow.ask_web_wallet_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 4a777f1f13592f64e923c5aead53c22b86a2cdb30c74b87c9975b5a6c8200809
  designer_said: workflow.ask_web_shop_to_forget: confirmed in the package, from the CR CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 5bcd871d5152d470ed5155272d5da38f0436b10f5f884399b5f406e7ab74de24
  designer_said: workflow.settle_forget_request: confirmed in the package, from the CR CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 34a47a61c66d06db504dadcd6b418059b4b220d3747c05b8cef9f4374dc811a9
  designer_said: workflow.mark_forget_request_overdue: confirmed in the package, from the CR CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b33b0cae187ad323b0156e6fdad87fe544af5d6acfd9c3986e95d820cc7a9ab1
  designer_said: workflow.list_forget_requests: confirmed in the package, from the CR CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: f335d0ea90cae9d9a45d5c1f895d4f4d7c092353e4d587fb01695c23a9c101cc
  designer_said: workflow.register_contact (decision), workflow.view_contact (decision), workflow.list_contacts (decision), workflow.change_contact_email (decision), workflow.confirm_contact_email (decision), workflow.forget_contact (decision), workflow.verify_person (decision), workflow.complete_registration (decision), workflow.fail_notice (decision), workflow.mark_notice_uncertain (decision), workflow.retry_notice (decision), workflow.confirm_non_delivery (decision), workflow.give_address (decision), workflow.accept_kyc (decision), workflow.reject_kyc (decision), workflow.give_pseudonym (decision), workflow.request_wallet_notice (decision), workflow.complete_wallet_notice (decision), workflow.vouch_for_shopper (decision), workflow.ask_web_wallet_to_forget (decision), workflow.ask_web_shop_to_forget (decision), workflow.settle_forget_request (decision), workflow.mark_forget_request_overdue (decision), workflow.list_forget_requests (decision): confirmed in the package, from the CR CR_1:workflow.accept_kyc, CR_1:accept_kyc/input.start, CR_1:accept_kyc/contact, CR_1:accept_kyc/kyc_grounds, CR_1:accept_kyc/rule.permission, CR_1:accept_kyc/end.accepted, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:policy.enroll, CR_1:transition.accept, CR_1:policy.new_stages; CR_1:workflow.ask_web_shop_to_forget, CR_1:ask_web_shop_to_forget/input.start, CR_1:ask_web_shop_to_forget/contact, CR_1:ask_web_shop_to_forget/member, CR_1:ask_web_shop_to_forget/rule.permission, CR_1:ask_web_shop_to_forget/step.find_contact, CR_1:ask_web_shop_to_forget/step.ask, CR_1:ask_web_shop_to_forget/end.asked, CR_1:ask_web_shop_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers; CR_1:workflow.ask_web_wallet_to_forget, CR_1:ask_web_wallet_to_forget/input.start, CR_1:ask_web_wallet_to_forget/contact, CR_1:ask_web_wallet_to_forget/member, CR_1:ask_web_wallet_to_forget/rule.permission, CR_1:ask_web_wallet_to_forget/step.find_contact, CR_1:ask_web_wallet_to_forget/step.ask, CR_1:ask_web_wallet_to_forget/end.asked, CR_1:ask_web_wallet_to_forget/end.not_forgotten, CR_1:policy.forget_reaches_members, CR_1:policy.late_enrollment, CR_1:policy.who_answers; CR_1:workflow.complete_wallet_notice, CR_1:complete_wallet_notice/input.start, CR_1:complete_wallet_notice/contact, CR_1:complete_wallet_notice/rule.permission, CR_1:complete_wallet_notice/end.sent, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_holder; CR_1:workflow.forget_contact, CR_1:forget_contact/step.every_stage, CR_1:forget_contact/step.erase, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered, CR_1:policy.forget_reaches_members, CR_1:transition.forget_any, CR_1:forget_contact/end.forgotten, CR_1:policy.forget_frees; CR_1:workflow.give_address, CR_1:give_address/step.wallet_notice, CR_1:policy.not_authorized, CR_1:policy.wallet_notice; CR_1:workflow.give_pseudonym, CR_1:give_pseudonym/input.start, CR_1:give_pseudonym/current_email, CR_1:give_pseudonym/rule.permission, CR_1:give_pseudonym/step.find, CR_1:give_pseudonym/end.given, CR_1:policy.not_authorized, CR_1:policy.pseudonym, CR_1:privacy.pseudonym; CR_1:workflow.list_contacts, CR_1:list_contacts/step.every_stage, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.list_forget_requests, CR_1:list_forget_requests/input.start, CR_1:list_forget_requests/member, CR_1:list_forget_requests/rule.permission, CR_1:list_forget_requests/step.list, CR_1:list_forget_requests/end.listed, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.mark_forget_request_overdue, CR_1:mark_forget_request_overdue/input.start, CR_1:mark_forget_request_overdue/forget_request, CR_1:mark_forget_request_overdue/rule.permission, CR_1:mark_forget_request_overdue/step.mark, CR_1:mark_forget_request_overdue/end.overdue, CR_1:mark_forget_request_overdue/end.not_asked, CR_1:policy.forget_wait, CR_1:policy.who_answers; CR_1:workflow.reject_kyc, CR_1:reject_kyc/input.start, CR_1:reject_kyc/contact, CR_1:reject_kyc/kyc_grounds, CR_1:reject_kyc/rule.permission, CR_1:reject_kyc/end.rejected, CR_1:policy.not_authorized, CR_1:policy.kyc_outside, CR_1:transition.reject, CR_1:policy.new_stages; CR_1:workflow.request_wallet_notice, CR_1:request_wallet_notice/input.start, CR_1:request_wallet_notice/contact, CR_1:request_wallet_notice/rule.permission, CR_1:request_wallet_notice/end.requested, CR_1:policy.not_authorized, CR_1:policy.wallet_notice, CR_1:transition.wallet_notice, CR_1:privacy.member_requests; CR_1:workflow.settle_forget_request, CR_1:settle_forget_request/input.start, CR_1:settle_forget_request/forget_request, CR_1:settle_forget_request/rule.permission, CR_1:settle_forget_request/step.settle, CR_1:settle_forget_request/end.settled, CR_1:settle_forget_request/end.not_waiting, CR_1:policy.forget_wait, CR_1:policy.who_answers, CR_1:actor.contacts_administrator; CR_1:workflow.verify_person, CR_1:verify_person/step.after_kyc, CR_1:policy.not_authorized, CR_1:policy.counts_as_registered; CR_1:workflow.vouch_for_shopper, CR_1:vouch_for_shopper/input.start, CR_1:vouch_for_shopper/current_email, CR_1:vouch_for_shopper/rule.permission, CR_1:vouch_for_shopper/step.find, CR_1:vouch_for_shopper/end.vouched, CR_1:policy.not_authorized, CR_1:policy.own_reference, CR_1:privacy.vouch; policy.upkeep_refusal, change_contact_email/step.wait, change_contact_email/step.tells_nothing, policy.email_proof, policy.waiting_email, workflow.change_contact_email, event.new_email_waiting, policy.check_order, change_contact_email/input.start, change_contact_email/contact, change_contact_email/waiting_email, change_contact_email/rule.permission, change_contact_email/rule.valid_email, change_contact_email/rule.stage, change_contact_email/end.waiting, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, confirm_contact_email/step.replace, policy.email_taken, policy.email_proof, policy.waiting_email, workflow.confirm_contact_email, event.contact_email_changed, policy.check_order, confirm_contact_email/input.start, confirm_contact_email/contact, confirm_contact_email/rule.permission, confirm_contact_email/rule.stage, confirm_contact_email/rule.email_taken, confirm_contact_email/end.changed, policy.roles, policy.found_by_email, policy.upkeep_from_registered; policy.upkeep_refusal, view_contact/step.show, workflow.view_contact, event.contact_viewed, policy.check_order, view_contact/input.start, view_contact/contact, view_contact/rule.permission, view_contact/end.viewed, policy.roles, policy.found_by_email; register_contact/input.start, register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/current_email, register_contact/web_wallet, register_contact/input.prepare, policy.email_prepared, register_contact/rule.already_registered, register_contact/step.save, policy.check_order, register_contact/rule.permission, register_contact/end.registered, register_contact/end.registered_with_wallet, workflow.register_contact, event.contact_registered, register_contact/rule.required_entries, register_contact/rule.valid_names, register_contact/rule.valid_email, register_contact/step.awaits_notice, policy.not_authorized, policy.reference, policy.asks_notice, policy.mail_reaches, transition.await_notice, policy.roles, register_contact/rule.own_address; workflow.complete_registration, complete_registration/input.start, complete_registration/contact, complete_registration/rule.permission, complete_registration/end.completed, policy.not_authorized, policy.reference, policy.settles_once, transition.complete, policy.roles; workflow.confirm_non_delivery, confirm_non_delivery/input.start, confirm_non_delivery/contact, confirm_non_delivery/rule.permission, confirm_non_delivery/end.confirmed, policy.not_authorized, policy.reference, transition.confirm, policy.roles, policy.found_by_email; workflow.fail_notice, fail_notice/input.start, fail_notice/contact, fail_notice/rule.permission, fail_notice/end.failed, policy.not_authorized, policy.reference, policy.settles_once, transition.fail, setting.notice_deadline, policy.roles; workflow.mark_notice_uncertain, mark_notice_uncertain/input.start, mark_notice_uncertain/contact, mark_notice_uncertain/rule.permission, mark_notice_uncertain/end.uncertain, policy.not_authorized, policy.reference, policy.settles_once, transition.uncertain, policy.roles; workflow.retry_notice, retry_notice/input.start, retry_notice/contact, retry_notice/rule.permission, retry_notice/end.retried, retry_notice/end.not_failed, policy.not_authorized, policy.reference, transition.retry, policy.roles, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 113726ded97ca3d08dacebf069075ca2d39ac054baeb2dd981f911796206a696
  designer_said: register_contact/rule.required_entries: confirmed in the package, from the CR register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 36731a8c4acef37327664c6aa0191da54c505fc22bc3101ed00ee8d4d5813a43
  designer_said: register_contact/rule.valid_names: confirmed in the package, from the CR register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: a12551859bf4f1527ef6c2f79fcc512cb5d282bc96c8e71036a6745b7c931eee
  designer_said: register_contact/rule.valid_email: confirmed in the package, from the CR register_contact/current_email, register_contact/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: ac279679dc7255fb9ef38c9eac8215eb5d32416928f95d4718ef8e8f075da053
  designer_said: change_contact_email/rule.valid_email: confirmed in the package, from the CR change_contact_email/rule.valid_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 972f1faf32d87c6de152524597cdb197b19634d788f2e3a6d42ac53ecba15dbb
  designer_said: ask_web_wallet_to_forget/rule.only_web_wallet: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/rule.only_web_wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: cd69023520cf7a02a409f3b9fe5649fe7114a052b48f085eaec2cb2ebd0e25c1
  designer_said: ask_web_shop_to_forget/rule.only_web_shop: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/rule.only_web_shop
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 7d0cc628995f6d49498ff08a3b3f242bf309f1c50de3c8a05e20ad6e926b818a
  designer_said: register_contact/rule.required_entries (decision), register_contact/rule.valid_names (decision), register_contact/rule.valid_email (decision), change_contact_email/rule.valid_email (decision), ask_web_wallet_to_forget/rule.only_web_wallet (decision), ask_web_shop_to_forget/rule.only_web_shop (decision): confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/rule.only_web_shop; CR_1:ask_web_wallet_to_forget/rule.only_web_wallet; change_contact_email/rule.valid_email; register_contact/current_email, register_contact/rule.valid_email; register_contact/first_name, register_contact/current_email, register_contact/input.prepare, policy.email_prepared, register_contact/rule.required_entries; register_contact/first_name, register_contact/middle_name, register_contact/last_name, register_contact/rule.valid_names, setting.longest_name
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
  answer_digest: 54146d9f0d21657bebaccfe51f920b7e3d6293e5542bf089e2934b5608c29681
  designer_said: event.new_email_waiting: confirmed in the package, from the CR event.new_email_waiting
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 3fa73f7c218e95eff5eec2cd78a979c5c3bc595f09a4dcaeba533f5a5d53545a
  designer_said: event.contact_email_changed: confirmed in the package, from the CR event.contact_email_changed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 194bb2fc35de41f87deb7155a30aeab6615fc1e2dc063d539cffb016d926632d
  designer_said: event.contact_forgotten: confirmed in the package, from the CR CR_1:event.contact_forgotten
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
  designer_said: event.registration_completed: confirmed in the package, from the CR event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: event.notice_failed: confirmed in the package, from the CR event.notice_failed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: event.notice_uncertain: confirmed in the package, from the CR event.notice_uncertain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: event.notice_retried: confirmed in the package, from the CR event.notice_retried
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: event.non_delivery_confirmed: confirmed in the package, from the CR event.non_delivery_confirmed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: event.address_given: confirmed in the package, from the CR event.address_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: event.kyc_accepted: confirmed in the package, from the CR CR_1:event.kyc_accepted
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: event.kyc_rejected: confirmed in the package, from the CR CR_1:event.kyc_rejected
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: event.pseudonym_given: confirmed in the package, from the CR CR_1:event.pseudonym_given
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: event.wallet_notice_requested: confirmed in the package, from the CR CR_1:event.wallet_notice_requested
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: event.wallet_notice_sent: confirmed in the package, from the CR CR_1:event.wallet_notice_sent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 0f3f50a5e6593027d592e621529ea136969b9ce4c09cd2884807a96f670bbdd6
  designer_said: event.shopper_vouched_for: confirmed in the package, from the CR CR_1:event.shopper_vouched_for
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: c5a30f3dd5ffe54254b94a7ec84f937feb48f325b9a089c98bf7b65c9b2a5733
  designer_said: event.web_wallet_asked: confirmed in the package, from the CR CR_1:event.web_wallet_asked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: cf18053f419c6bf213f258f1b6a03f23633c76f0435789f3757cf72b80302cf2
  designer_said: event.web_shop_asked: confirmed in the package, from the CR CR_1:event.web_shop_asked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: a3ffe2c5d319eca29570a7bdc2052e305c28ccf582b24b57889fe98a097ad74f
  designer_said: event.forget_request_settled: confirmed in the package, from the CR CR_1:event.forget_request_settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: ab32fc2e75a8b9a01cfad50a2650af5073e3280b4b774e861bea5beba5397d2d
  designer_said: event.forget_request_overdue: confirmed in the package, from the CR CR_1:event.forget_request_overdue
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 0c59e7cc3d3a597b46e81ff43813602b7c3e2fec5f4c5a06e92117270c48644a
  designer_said: event.forget_requests_listed: confirmed in the package, from the CR CR_1:event.forget_requests_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 981c53cf62720bdb49abd5b0aeb3392b612bc0380e704cbadb81f408e0bc8d68
  designer_said: event.contact_registered (decision), event.contact_viewed (decision), event.contacts_listed (decision), event.new_email_waiting (decision), event.contact_email_changed (decision), event.contact_forgotten (decision), event.person_verified (decision), event.registration_completed (decision), event.notice_failed (decision), event.notice_uncertain (decision), event.notice_retried (decision), event.non_delivery_confirmed (decision), event.address_given (decision), event.kyc_accepted (decision), event.kyc_rejected (decision), event.pseudonym_given (decision), event.wallet_notice_requested (decision), event.wallet_notice_sent (decision), event.shopper_vouched_for (decision), event.web_wallet_asked (decision), event.web_shop_asked (decision), event.forget_request_settled (decision), event.forget_request_overdue (decision), event.forget_requests_listed (decision): confirmed in the package, from the CR CR_1:event.contact_forgotten; CR_1:event.forget_request_overdue; CR_1:event.forget_request_settled; CR_1:event.forget_requests_listed; CR_1:event.kyc_accepted; CR_1:event.kyc_rejected; CR_1:event.pseudonym_given; CR_1:event.shopper_vouched_for; CR_1:event.wallet_notice_requested; CR_1:event.wallet_notice_sent; CR_1:event.web_shop_asked; CR_1:event.web_wallet_asked; event.address_given; event.contact_email_changed; event.contact_registered, register_contact/step.save; event.contact_viewed; event.contacts_listed; event.new_email_waiting; event.non_delivery_confirmed; event.notice_failed; event.notice_retried; event.notice_uncertain; event.person_verified; event.registration_completed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cec550be66bda2ba4f263b35a7c279d735e009f16e5ce59527429c274076e8b8
  designer_said: register_contact/case.wants_wallet: confirmed in the package, from the CR register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ee9ffcfc6149aad42d7bde9de73de533fe6114c400c754b6d27ca2c9d18f934f
  designer_said: register_contact/case.wallet_left_out: confirmed in the package, from the CR register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 68f0519f38096df79f1ba72f24dbf48ad94ce4aa38669a1a0f68f4bb982aef4f
  designer_said: register_contact/case.one_name: confirmed in the package, from the CR register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 01c084b1d0d568c69713d63fcb0b4e3cda14658edcf63fda68f0fed68ccb0c13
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
  answer_digest: dd04373b320ea91a8b8e779b9b2b5781e6ab9549eefe07dbed7291b5b5e1c541
  designer_said: register_contact/case.wants_no_wallet: confirmed in the package, from the CR register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 67b81fddb9faca162c288ea9310ad4134704e6bc6b54a6a2bdbc3a2275c02138
  designer_said: register_contact/case.unnamed_caller: confirmed in the package, from the CR register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4ddb5b274b04c7de649c63734a674045f6f2a307914c1a9ffe0801eef8948f36
  designer_said: register_contact/case.administrator_registers: confirmed in the package, from the CR register_contact/case.administrator_registers, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9dec70604858b50741b2a08f4914f2737c7a3a8eb992a7de80d05d114291bf3a
  designer_said: view_contact/case.own_contact: confirmed in the package, from the CR view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c3e7124b25d7f1e4f11c7727b72abf925119d30debcf8299b3ca1dfdf4cf529f
  designer_said: view_contact/case.another_contact: confirmed in the package, from the CR view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ffcd5e5d89ff88b3c57883d79f9f747c0129aba1ba1fc489b63244bed13fb3a6
  designer_said: view_contact/case.unknown_contact: confirmed in the package, from the CR view_contact/case.unknown_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cfd44ad5f9bfe79a6f0e3a6c89288c2f7fd757ad5c38a06ed5acfe78d3c4c487
  designer_said: view_contact/case.unnamed_caller: confirmed in the package, from the CR view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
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
  answer_digest: 48396ae07be83870907b5a10b408ecbfceecfa6d536569b503637a098de639b7
  designer_said: list_contacts/case.person_may_not_list: confirmed in the package, from the CR list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 95413f0e31b173ba4dfbc25aaedeea967a4bfdd1b8f126dafb3f236b3ab61d52
  designer_said: change_contact_email/case.new_address_waits: confirmed in the package, from the CR change_contact_email/case.new_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4f69c417c212948a0cc537c82603a8ae99987dc2875f3f09ec687facb91d6c6b
  designer_said: change_contact_email/case.taken_address_waits: confirmed in the package, from the CR change_contact_email/case.taken_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f2dd40edfa29bf804cec6690dcdc5419b1b875357e612ea2b1badac121589982
  designer_said: change_contact_email/case.another_request: confirmed in the package, from the CR change_contact_email/case.another_request, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 7f736a8d9d94ec102fd598b57f51350674fa5fb4f9d82289ecc85c1d2981a915
  designer_said: change_contact_email/case.free_address_waits: confirmed in the package, from the CR register_contact/case.waiting_address_is_free, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a610fceed5b4b788c6a33bf08e78055b8e0c05cc37218aaf39833ce58c6f1e72
  designer_said: change_contact_email/case.invalid_email: confirmed in the package, from the CR change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1768f4a6407844201590b9020769027602d3858f8eb6045a4f830de8740a0c0c
  designer_said: change_contact_email/case.wrong_stage: confirmed in the package, from the CR change_contact_email/case.wrong_stage, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 59d33d010a4349e7a316291b97970237aced7d8973a9b11044bc58257cf1a42c
  designer_said: change_contact_email/case.unnamed_caller: confirmed in the package, from the CR change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 94e4bb9086291703265e51b0d0da41ca62a7d8530ae5c60574aaef034b9b92ce
  designer_said: change_contact_email/case.another_contact: confirmed in the package, from the CR change_contact_email/case.another_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4db50eb22647991c1e097bd38dfbb5c508e927879f5e5e111ea21432e41550a2
  designer_said: change_contact_email/case.unknown_contact: confirmed in the package, from the CR change_contact_email/case.unknown_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e1570c24d1cc8ff1670be393d16ba7232dc730179f9ba1ddec10000526ad9519
  designer_said: confirm_contact_email/case.confirms: confirmed in the package, from the CR confirm_contact_email/case.confirms, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: efac1f377efccc6573016a2f99b58f1aa12e3032b4a8d32fbb5d87f40450d7bf
  designer_said: confirm_contact_email/case.stranger: confirmed in the package, from the CR confirm_contact_email/case.stranger, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4bb262290352601faba91a7a95a0ef9b65a4d45c7dbe0500489fb5d72479fe47
  designer_said: confirm_contact_email/case.old_address: confirmed in the package, from the CR confirm_contact_email/case.old_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f81e2b19d0a685b2d8d77671c42355531a74f4334250e37962a8b4f40b7f4521
  designer_said: confirm_contact_email/case.nothing_waits: confirmed in the package, from the CR confirm_contact_email/case.nothing_waits, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c5dff12bb79ed20721baa5592f36d51d04bf26618e2a21fd7106895e1baf6b1e
  designer_said: confirm_contact_email/case.works_once: confirmed in the package, from the CR confirm_contact_email/case.works_once, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0767a66d48ee7eaafea35eda5506697df9dba95ab1a5789be48c514e258cd621
  designer_said: confirm_contact_email/case.last_request_counts: confirmed in the package, from the CR confirm_contact_email/case.last_request_counts, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 486cbc6915ec467e76ff623a24ff9ac8fb48b2361a33eaf9f4bdeb916fdfcabc
  designer_said: confirm_contact_email/case.taken_address: confirmed in the package, from the CR confirm_contact_email/case.taken_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 474bf2e70e446c7a3d045ca69c7ae4cdf77c93ef6196743dbbc4c24ae499b36d
  designer_said: change_contact_email/case.first_address_again: confirmed in the package, from the CR confirm_contact_email/case.back_to_the_first, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a37438b702bd1843e1670a92b7c11cd7c83d3fe7092b81fc4264957a03470da6
  designer_said: confirm_contact_email/case.back_to_the_first: confirmed in the package, from the CR confirm_contact_email/case.back_to_the_first, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 6d569d09f112b56e21544fd09bdf82a6b181a6a9fea0a659ada3457f5be46d88
  designer_said: confirm_contact_email/case.unknown_contact: confirmed in the package, from the CR confirm_contact_email/case.unknown_contact, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 61af0cd7590df389cf164e0dc0def82ee82d87fe28820d61157013f68b9a7852
  designer_said: confirm_contact_email/case.unnamed_caller: confirmed in the package, from the CR confirm_contact_email/case.unnamed_caller, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ed770309f027fc0b01538926f8bbd102d91bfe1f258b0287e6a6205221fbe770
  designer_said: view_contact/case.waiting_address_opens_nothing: confirmed in the package, from the CR view_contact/case.waiting_address_opens_nothing, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 10ee1f6b96c3bba1e9bb1a68265a833fdd0b25d9ca251cc6f7b5e18adeac1e02
  designer_said: register_contact/case.waiting_address_is_free: confirmed in the package, from the CR register_contact/case.waiting_address_is_free, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5b9cfb8607237680fe15d8729ef839233f10ac8bfe6ded5d220da301ecb449fb
  designer_said: register_contact/case.registration_email_stays_taken: confirmed in the package, from the CR register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 6d93eef2a9280310e6b963c8b40cf954344caea2885ced322cc6c4c59fa7633e
  designer_said: forget_contact/case.person_forgets: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.person_forgets, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ffce7fdd3641dc3ac8bbc2ea3970de2412f0bc21903748f670c6db3cf00fba1b
  designer_said: forget_contact/case.unnamed_caller: confirmed in the package, from the CR forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: df4a3665612ce074f15f31cd2b14e47d28d9e36608f9b21cd78f99764fe480c6
  designer_said: forget_contact/case.unknown_contact: confirmed in the package, from the CR forget_contact/case.unknown_contact, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1438d0d0001ae63597c9a5033ba2d18741a72dd4f679a18a5dbfbb7f2bd87ef5
  designer_said: register_contact/case.address_free_after_forget: confirmed in the package, from the CR register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5e817b984d9217dca173aaf56e9054496a3d436714aaaeb7652ae033bfe2fe26
  designer_said: forget_contact/case.administrator_forgets: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.administrator_forgets, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ad9f499130ce5a8e95e0c8510e9e627dffd8387c9eeb880c50135ca153c1a859
  designer_said: verify_person/case.registered: confirmed in the package, from the CR verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation, testing.after_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 492eb108d751756a25c0765d0525dc93d5dce7c2b138dd66b22784229819a89c
  designer_said: verify_person/case.not_registered: confirmed in the package, from the CR verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 17c93525bf33b560225484436403d2b29b7b720c082c703a827d7a88ed942904
  designer_said: verify_person/case.only_web_fun: confirmed in the package, from the CR verify_person/case.only_web_fun, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 99f22c4904c3b2bb78e50c386c7a694d559535d4b013d6ea75ee4bdaf78784e3
  designer_said: verify_person/case.blank_address: confirmed in the package, from the CR verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: afdd6a65449ebbeac46596e2fc8dc0f008a2ab92bbe51d48d7c3d014cbf9cbc0
  designer_said: complete_registration/case.notice_sent: confirmed in the package, from the CR complete_registration/case.notice_sent, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b7df7b4f88289ee45798d0d14f24a1203af16d319cb830985c4b5102ab4b846d
  designer_said: complete_registration/case.gomer_notice_sent: confirmed in the package, from the CR complete_registration/case.gomer_notice_sent, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d244e224e96c07a4872f8930d93c036b0d7271d0ad1475f58e0695ab2fdd8355
  designer_said: complete_registration/case.person_may_not_complete: confirmed in the package, from the CR complete_registration/case.person_may_not_complete, testing.after_notice, complete_registration/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4fc803e7af5c026385ea5e64ce7fe77a78a959e98620ffc0209816085fea18f2
  designer_said: fail_notice/case.notice_not_sent: confirmed in the package, from the CR fail_notice/case.notice_not_sent, testing.after_notice, fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5b3ad3669f4fe1e013c21fd1328a360294b127b06f648682a39b7c15e82cdc0a
  designer_said: fail_notice/case.administrator_may_not_fail: confirmed in the package, from the CR fail_notice/case.administrator_may_not_fail, testing.after_notice, fail_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3c98550295a43061062e29c70b4b487c3af65a0ef59186ad4782d05fefd9c5cb
  designer_said: mark_notice_uncertain/case.answer_lost: confirmed in the package, from the CR mark_notice_uncertain/case.answer_lost, testing.after_notice, mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bab6162651b053b12a50b1a2ff87327ed96b774a8aaea64787ddf73ea164530c
  designer_said: retry_notice/case.administrator_retries: confirmed in the package, from the CR retry_notice/case.administrator_retries, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2732a107fd0048c83e84d550747c9d57f191bd172241f92c1d58ad12eb445974
  designer_said: retry_notice/case.person_may_not_retry: confirmed in the package, from the CR retry_notice/case.person_may_not_retry, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 11fc44237f6c71f8fc813ab19a5fc34636ac84858db6e285e941243b86814308
  designer_said: retry_notice/case.pending_not_retried: confirmed in the package, from the CR retry_notice/case.pending_not_retried, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 48e736de375a2aa548526cb682e60f37d0a38eae7099feeb29158eb5c6a1d0dc
  designer_said: confirm_non_delivery/case.administrator_confirms: confirmed in the package, from the CR confirm_non_delivery/case.administrator_confirms, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 81f89192e67f910653fcd6ba639b3a6c8759a82fbd387381bea49acc1e18d1bd
  designer_said: confirm_non_delivery/case.person_may_not_confirm: confirmed in the package, from the CR confirm_non_delivery/case.person_may_not_confirm, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fcda1a0ebe4d2a6c9a250b3e0033da3a954c076517a1d072c5eb6e7ae07247d1
  designer_said: give_address/case.pending_notice: confirmed in the package, from the CR give_address/case.pending_notice, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8e07c926a910a166c021e334aff642dae2e3a4cdff2e39361c6021159cb3c521
  designer_said: give_address/case.notice_settled: confirmed in the package, from the CR give_address/case.notice_settled, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 95606ad73d6006ee65ea66759a288530e9093a7827e22bbbfac724006b4105ff
  designer_said: give_address/case.administrator_may_not_ask: confirmed in the package, from the CR give_address/case.administrator_may_not_ask, testing.after_notice, give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ff35dfb7b3153c150ee2af24f724ee6fb3e6ac2101654068d169e4bed57f473c
  designer_said: verify_person/case.notice_waits: confirmed in the package, from the CR verify_person/case.notice_waits, testing.after_notice, verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 766cb068591c0e11333675fd470723377b1821a92fad8d78e3dcad2a13e3c07c
  designer_said: mark_notice_uncertain/case.administrator_may_not_mark: confirmed in the package, from the CR mark_notice_uncertain/case.administrator_may_not_mark, testing.after_notice, mark_notice_uncertain/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 570f4b2d67b63ddd48fa185667c2f012b7eeff1b5cc63aba4f05e46613a710a0
  designer_said: forget_contact/case.notice_waits: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_waits, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0fe3f12a0a98ada6a8bb5923f406eed9876f6d004de1c897e0523b7d5c250202
  designer_said: forget_contact/case.notice_failed: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_failed, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4be1a07961f5cac0d109fee4588ffef804d2364ae49cb03241e236be5ca3db0b
  designer_said: forget_contact/case.notice_uncertain: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_uncertain, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bd12f1b7a016ec95e0b729bb5d00929ea3a208446ad16c8dcfb51c5cce971283
  designer_said: give_address/case.forgotten_person: confirmed in the package, from the CR CR_1:policy.forget_frees
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9d08321fb5e8cd6e9ab301d722ead88aff57f2d27498512a692c1757472e4f02
  designer_said: forget_contact/case.changed_email: confirmed in the package, from the CR CR_1:workflow.forget_contact, CR_1:forget_contact/case.changed_email, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 887fa8c3197579829c86b48551f553a7eb760ca68ae39a959a3fded288ef2baf
  designer_said: register_contact/case.inherits_nothing: confirmed in the package, from the CR register_contact/case.inherits_nothing, testing.after_notice, register_contact/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4074a9bffb5065719b2da793edd218ab0972db8a70abfbe10a9c549fa96fe22a
  designer_said: register_contact/case.taken_address_of_another: confirmed in the package, from the CR register_contact/case.taken_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bf21b4eaac07251968e150c05d14b215d22a335762818c9eb6d142cb2e72db58
  designer_said: register_contact/case.free_address_of_another: confirmed in the package, from the CR register_contact/case.free_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b133b2af79e48764cffa54d7ed87b0b717d36335627f1e027c480655b74e1bcd
  designer_said: accept_kyc/case.administrator_accepts: confirmed in the package, from the CR CR_1:accept_kyc/case.administrator_accepts, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8cea41db4005c9f2a0a89630701a5f60c56828078d30f42179612ddd42653a95
  designer_said: accept_kyc/case.person_may_not_accept: confirmed in the package, from the CR CR_1:accept_kyc/case.person_may_not_accept, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8e25222c446a95665ed1eccf82f4704b2f26eed5612913a4c7a260b69da80a8b
  designer_said: accept_kyc/case.own_kyc: confirmed in the package, from the CR CR_1:accept_kyc/case.own_kyc, CR_1:accept_kyc/rule.own_record, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 941f6dc8843534afd3210566f12cff1ea0b32b41bf800d021482f4eb02b79093
  designer_said: change_contact_email/case.administrators_address_waits: confirmed in the package, from the CR CR_1:policy.own_kyc, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0b9f4e5396c3008874c316f754093639e46eca8cfd38973a03732ccf5a97841e
  designer_said: accept_kyc/case.waiting_address_decides_nothing: confirmed in the package, from the CR CR_1:policy.own_kyc, CR_1:workflow.accept_kyc, CR_1:accept_kyc/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 81fb407c19ceed7381f696a3eb46363e01e3118b45b0b394822022db033f57cb
  designer_said: confirm_contact_email/case.after_kyc: confirmed in the package, from the CR CR_1:workflow.confirm_contact_email, CR_1:confirm_contact_email/case.after_kyc, CR_1:confirm_contact_email/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 21c52d0307c07efd45a65d5dc238d046aed1aac353a317044d77ababfad0e827
  designer_said: forget_contact/case.kyc_accepted: confirmed in the package, from the CR CR_1:forget_contact/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 47c5d5d51b1af4568ac2aa27a48aa5572cd0d32883393355b4c0117e6c6d572c
  designer_said: verify_person/case.kyc_accepted: confirmed in the package, from the CR CR_1:verify_person/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0b2e2851598d4f618197a7174ef88757798b7d1d0bb637ea896b5085c2de813f
  designer_said: reject_kyc/case.administrator_rejects: confirmed in the package, from the CR CR_1:reject_kyc/case.administrator_rejects, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 003ba4357c4548dbc9fb6dcf4f3165eb8e04caf2dbd2b3a85b73caf1e8db59c9
  designer_said: reject_kyc/case.person_may_not_reject: confirmed in the package, from the CR CR_1:reject_kyc/case.person_may_not_reject, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f6b0e55f502497943bba03a7b6c369034aaa18aec100c2f6bb00a3b8072da342
  designer_said: reject_kyc/case.own_kyc: confirmed in the package, from the CR CR_1:reject_kyc/case.own_kyc, CR_1:reject_kyc/rule.own_record, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: dcd9b5819b58fef70610de9c7b8717fcbd2bd799e5a78f6a7fafe87145438e2a
  designer_said: verify_person/case.kyc_rejected: confirmed in the package, from the CR CR_1:verify_person/case.kyc_rejected, CR_1:testing.after_kyc, CR_1:verify_person/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 383bd15df019c82597e8a43f0ea4d43c82b586e568b2203149dd901fb73b858b
  designer_said: forget_contact/case.kyc_rejected: confirmed in the package, from the CR CR_1:forget_contact/case.kyc_rejected, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4a3b494f2586b88be64f9c6305cbf425612b5a1bd5d5d84284d308526f4481d3
  designer_said: give_pseudonym/case.kyc_accepted: confirmed in the package, from the CR CR_1:give_pseudonym/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5c618bedb2e37aa1844c98b4a5331f18d0d3df52b8064975056cb80d9addc553
  designer_said: give_pseudonym/case.person_may_not_ask: confirmed in the package, from the CR CR_1:give_pseudonym/case.person_may_not_ask, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 58f20512072287b7568b5283dfc5c2efafeb1717da02c1bef57cefa0a5790b88
  designer_said: request_wallet_notice/case.user_enrolled: confirmed in the package, from the CR CR_1:request_wallet_notice/case.user_enrolled, CR_1:testing.after_kyc, CR_1:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 005ee6ba3662e9f749b5c435203e9c1bb5f02f0e99bf902e823385c839614aaa
  designer_said: request_wallet_notice/case.person_may_not_request: confirmed in the package, from the CR CR_1:request_wallet_notice/case.person_may_not_request, CR_1:testing.after_kyc, CR_1:request_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b8ffae5124bc3c659b1b37597d7df5682c531718662fb3d45aa9734ff299b0b6
  designer_said: complete_wallet_notice/case.notice_sent: confirmed in the package, from the CR CR_1:complete_wallet_notice/case.notice_sent, CR_1:testing.after_kyc, CR_1:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bc74c60d67960d674b4f570babe0f9753a87261c82bae94a4d858bb438fa2ed3
  designer_said: complete_wallet_notice/case.person_may_not_complete: confirmed in the package, from the CR CR_1:complete_wallet_notice/case.person_may_not_complete, CR_1:testing.after_kyc, CR_1:complete_wallet_notice/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 53706bc4c1a0d24e9c729242c9ad1dc4c621af43fe55aa798f1ebaf20d647b61
  designer_said: give_address/case.wallet_notice_pending: confirmed in the package, from the CR CR_1:give_address/case.wallet_notice_pending, CR_1:testing.after_kyc, CR_1:give_address/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 477a01f7135aed6087cc16a8234ceba37e758d9e58bcaa76e03f605a4e10870f
  designer_said: give_pseudonym/case.wallet_holder: confirmed in the package, from the CR CR_1:give_pseudonym/case.wallet_holder, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2935d642b4b2dafeb53c569a697bdbe9394dd144015bfe5b93bce2aff12229b4
  designer_said: forget_contact/case.wallet_holder: confirmed in the package, from the CR CR_1:forget_contact/case.wallet_holder, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9ef9fd0d13070a3b0a44e5853ef3d6d451b5bee4381f9f121c8a9af4bdb7ef25
  designer_said: vouch_for_shopper/case.wallet_holder: confirmed in the package, from the CR CR_1:vouch_for_shopper/case.wallet_holder, CR_1:testing.after_kyc, CR_1:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9d493e0b8b6993b1e9521c36a4cdf3554e342676f7af2040927349597ba47bef
  designer_said: vouch_for_shopper/case.only_web_shop: confirmed in the package, from the CR CR_1:vouch_for_shopper/case.only_web_shop, CR_1:testing.after_kyc, CR_1:vouch_for_shopper/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c4b038e023d2d5b59c41d70f9943e221aa3a23896f7efd4d4829cca07d8a753b
  designer_said: ask_web_wallet_to_forget/case.asks_again: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/case.asks_again, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4d51a58d681ec05c8844828176369f5899eecdf99a04a6413f476df02138c997
  designer_said: ask_web_wallet_to_forget/case.still_registered: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/case.still_registered, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4a402b7ffcebf3564658a181f751b3557a7d02283a422f46bb39f63c66837feb
  designer_said: ask_web_wallet_to_forget/case.other_member: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/case.other_member, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 516377776987049dd6324c0017a327d338bcd4866924d0993da971780dde3286
  designer_said: ask_web_wallet_to_forget/case.person_may_not_ask: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/case.person_may_not_ask, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f4cc6ad27d0d7cf24945ee99c920a40a1538c60c3429fd29da14d50ea4e86145
  designer_said: ask_web_shop_to_forget/case.asks_again: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/case.asks_again, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 32e91eb911cff3a8fc6f9e95c553db77400154e15fe0c67726a171e7d3c1fda6
  designer_said: ask_web_shop_to_forget/case.still_registered: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/case.still_registered, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 31d41bc6433b58c79462d1e26a8a91f84928af415dbc6a7a85e3235e6490cd80
  designer_said: ask_web_shop_to_forget/case.other_member: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/case.other_member, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 957771381eeae08c3a04b824660bdb293fc81ee4efb732dab71d04a185d8db5b
  designer_said: ask_web_shop_to_forget/case.person_may_not_ask: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/case.person_may_not_ask, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3c9542379e25909d6a4c3c250b2b2daf1d350d831f735eca659c57df3ee43dac
  designer_said: settle_forget_request/case.settles: confirmed in the package, from the CR CR_1:settle_forget_request/case.settles, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cb6c4e979d7f4aab033112a34c068bf34164c97062d112e47cc35baefed38d68
  designer_said: settle_forget_request/case.member_settles: confirmed in the package, from the CR CR_1:settle_forget_request/case.member_settles, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 74e9213d47d9fde70abe82b1d57086e25de27697de1b8ce64589c0b4991af7e8
  designer_said: settle_forget_request/case.settles_overdue: confirmed in the package, from the CR CR_1:settle_forget_request/case.settles_overdue, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 31e6e4312c32ba38c313d3225f675922c18155f8d8df8b614d1d011764b84d03
  designer_said: settle_forget_request/case.settled_once: confirmed in the package, from the CR CR_1:settle_forget_request/case.settled_once, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 68074d13c0d93c8d3c0a8d0b9f251545f4b30dfb74cde2e7ebbe9438bb20a995
  designer_said: settle_forget_request/case.person_may_not_settle: confirmed in the package, from the CR CR_1:settle_forget_request/case.person_may_not_settle, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cf2f32b0820b04732b733e3cf1c934b8cdabef1f80f5f98602dfe2844ae04dd9
  designer_said: mark_forget_request_overdue/case.marks: confirmed in the package, from the CR CR_1:mark_forget_request_overdue/case.marks, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fe2dc88fba5f39d5fdba846741fc2176712b9c4c942d051cccb5490eaca34bfe
  designer_said: mark_forget_request_overdue/case.already_settled: confirmed in the package, from the CR CR_1:mark_forget_request_overdue/case.already_settled, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 14c0f2664b28a6a11474f58d4bc11a496c83c3f88dbd588f68145d4247a5e053
  designer_said: mark_forget_request_overdue/case.person_may_not_mark: confirmed in the package, from the CR CR_1:mark_forget_request_overdue/case.person_may_not_mark, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4a0212132fe1c87e729d085ef4c8cc2a2394a654ca7c6a0c9a2339ad4f2b2c41
  designer_said: list_forget_requests/case.administrator_lists: confirmed in the package, from the CR CR_1:list_forget_requests/case.administrator_lists, CR_1:list_forget_requests/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ef341d73e3e7cf32fd2f7af7c1bd31016ad6af858282fe78f7165bf5d7263542
  designer_said: list_forget_requests/case.person_may_not_list: confirmed in the package, from the CR CR_1:list_forget_requests/case.person_may_not_list, CR_1:list_forget_requests/testing.defaults, CR_1:testing.after_kyc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e7858e1b166ee16ff31c691fff2302a3381ecab898053def9c65edb5dda55191
  designer_said: register_contact/case.wants_wallet (decision), register_contact/case.wallet_left_out (decision), register_contact/case.one_name (decision), register_contact/case.already_registered (decision), register_contact/case.first_name_required (decision), register_contact/case.invalid_email (decision), register_contact/case.name_symbols (decision), register_contact/case.wants_no_wallet (decision), register_contact/case.unnamed_caller (decision), register_contact/case.administrator_registers (decision), view_contact/case.own_contact (decision), view_contact/case.another_contact (decision), view_contact/case.unknown_contact (decision), view_contact/case.unnamed_caller (decision), list_contacts/case.administrator_lists (decision), list_contacts/case.person_may_not_list (decision), change_contact_email/case.new_address_waits (decision), change_contact_email/case.taken_address_waits (decision), change_contact_email/case.another_request (decision), change_contact_email/case.free_address_waits (decision), change_contact_email/case.invalid_email (decision), change_contact_email/case.wrong_stage (decision), change_contact_email/case.unnamed_caller (decision), change_contact_email/case.another_contact (decision), change_contact_email/case.unknown_contact (decision), confirm_contact_email/case.confirms (decision), confirm_contact_email/case.stranger (decision), confirm_contact_email/case.old_address (decision), confirm_contact_email/case.nothing_waits (decision), confirm_contact_email/case.works_once (decision), confirm_contact_email/case.last_request_counts (decision), confirm_contact_email/case.taken_address (decision), change_contact_email/case.first_address_again (decision), confirm_contact_email/case.back_to_the_first (decision), confirm_contact_email/case.unknown_contact (decision), confirm_contact_email/case.unnamed_caller (decision), view_contact/case.waiting_address_opens_nothing (decision), register_contact/case.waiting_address_is_free (decision), register_contact/case.registration_email_stays_taken (decision), forget_contact/case.person_forgets (decision), forget_contact/case.unnamed_caller (decision), forget_contact/case.unknown_contact (decision), register_contact/case.address_free_after_forget (decision), forget_contact/case.administrator_forgets (decision), verify_person/case.registered (decision), verify_person/case.not_registered (decision), verify_person/case.only_web_fun (decision), verify_person/case.blank_address (decision), complete_registration/case.notice_sent (decision), complete_registration/case.gomer_notice_sent (decision), complete_registration/case.person_may_not_complete (decision), fail_notice/case.notice_not_sent (decision), fail_notice/case.administrator_may_not_fail (decision), mark_notice_uncertain/case.answer_lost (decision), retry_notice/case.administrator_retries (decision), retry_notice/case.person_may_not_retry (decision), retry_notice/case.pending_not_retried (decision), confirm_non_delivery/case.administrator_confirms (decision), confirm_non_delivery/case.person_may_not_confirm (decision), give_address/case.pending_notice (decision), give_address/case.notice_settled (decision), give_address/case.administrator_may_not_ask (decision), verify_person/case.notice_waits (decision), mark_notice_uncertain/case.administrator_may_not_mark (decision), forget_contact/case.notice_waits (decision), forget_contact/case.notice_failed (decision), forget_contact/case.notice_uncertain (decision), give_address/case.forgotten_person (decision), forget_contact/case.changed_email (decision), register_contact/case.inherits_nothing (decision), register_contact/case.taken_address_of_another (decision), register_contact/case.free_address_of_another (decision), accept_kyc/case.administrator_accepts (decision), accept_kyc/case.person_may_not_accept (decision), accept_kyc/case.own_kyc (decision), change_contact_email/case.administrators_address_waits (decision), accept_kyc/case.waiting_address_decides_nothing (decision), confirm_contact_email/case.after_kyc (decision), forget_contact/case.kyc_accepted (decision), verify_person/case.kyc_accepted (decision), reject_kyc/case.administrator_rejects (decision), reject_kyc/case.person_may_not_reject (decision), reject_kyc/case.own_kyc (decision), verify_person/case.kyc_rejected (decision), forget_contact/case.kyc_rejected (decision), give_pseudonym/case.kyc_accepted (decision), give_pseudonym/case.person_may_not_ask (decision), request_wallet_notice/case.user_enrolled (decision), request_wallet_notice/case.person_may_not_request (decision), complete_wallet_notice/case.notice_sent (decision), complete_wallet_notice/case.person_may_not_complete (decision), give_address/case.wallet_notice_pending (decision), give_pseudonym/case.wallet_holder (decision), forget_contact/case.wallet_holder (decision), vouch_for_shopper/case.wallet_holder (decision), vouch_for_shopper/case.only_web_shop (decision), ask_web_wallet_to_forget/case.asks_again (decision), ask_web_wallet_to_forget/case.still_registered (decision), ask_web_wallet_to_forget/case.other_member (decision), ask_web_wallet_to_forget/case.person_may_not_ask (decision), ask_web_shop_to_forget/case.asks_again (decision), ask_web_shop_to_forget/case.still_registered (decision), ask_web_shop_to_forget/case.other_member (decision), ask_web_shop_to_forget/case.person_may_not_ask (decision), settle_forget_request/case.settles (decision), settle_forget_request/case.member_settles (decision), settle_forget_request/case.settles_overdue (decision), settle_forget_request/case.settled_once (decision), settle_forget_request/case.person_may_not_settle (decision), mark_forget_request_overdue/case.marks (decision), mark_forget_request_overdue/case.already_settled (decision), mark_forget_request_overdue/case.person_may_not_mark (decision), list_forget_requests/case.administrator_lists (decision), list_forget_requests/case.person_may_not_list (decision): confirmed in the package, from the CR CR_1:accept_kyc/case.administrator_accepts, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc; CR_1:accept_kyc/case.own_kyc, CR_1:accept_kyc/rule.own_record, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc; CR_1:accept_kyc/case.person_may_not_accept, CR_1:testing.after_kyc, CR_1:accept_kyc/testing.defaults, CR_1:workflow.accept_kyc; CR_1:ask_web_shop_to_forget/case.asks_again, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_shop_to_forget/case.other_member, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_shop_to_forget/case.person_may_not_ask, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_shop_to_forget/case.still_registered, CR_1:ask_web_shop_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_wallet_to_forget/case.asks_again, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_wallet_to_forget/case.other_member, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_wallet_to_forget/case.person_may_not_ask, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:ask_web_wallet_to_forget/case.still_registered, CR_1:ask_web_wallet_to_forget/testing.defaults, CR_1:testing.after_kyc; CR_1:complete_wallet_notice/case.notice_sent, CR_1:testing.after_kyc, CR_1:complete_wallet_notice/testing.defaults; CR_1:complete_wallet_notice/case.person_may_not_complete, CR_1:testing.after_kyc, CR_1:complete_wallet_notice/testing.defaults; CR_1:forget_contact/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact; CR_1:forget_contact/case.kyc_rejected, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact; CR_1:forget_contact/case.wallet_holder, CR_1:testing.after_kyc, CR_1:forget_contact/testing.defaults, CR_1:workflow.forget_contact; CR_1:give_address/case.wallet_notice_pending, CR_1:testing.after_kyc, CR_1:give_address/testing.defaults; CR_1:give_pseudonym/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults; CR_1:give_pseudonym/case.person_may_not_ask, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults; CR_1:give_pseudonym/case.wallet_holder, CR_1:testing.after_kyc, CR_1:give_pseudonym/testing.defaults; CR_1:list_forget_requests/case.administrator_lists, CR_1:list_forget_requests/testing.defaults, CR_1:testing.after_kyc; CR_1:list_forget_requests/case.person_may_not_list, CR_1:list_forget_requests/testing.defaults, CR_1:testing.after_kyc; CR_1:mark_forget_request_overdue/case.already_settled, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc; CR_1:mark_forget_request_overdue/case.marks, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc; CR_1:mark_forget_request_overdue/case.person_may_not_mark, CR_1:mark_forget_request_overdue/testing.defaults, CR_1:testing.after_kyc; CR_1:policy.forget_frees; CR_1:policy.own_kyc, CR_1:testing.after_kyc; CR_1:policy.own_kyc, CR_1:workflow.accept_kyc, CR_1:accept_kyc/testing.defaults, CR_1:testing.after_kyc; CR_1:reject_kyc/case.administrator_rejects, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc; CR_1:reject_kyc/case.own_kyc, CR_1:reject_kyc/rule.own_record, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc; CR_1:reject_kyc/case.person_may_not_reject, CR_1:testing.after_kyc, CR_1:reject_kyc/testing.defaults, CR_1:workflow.reject_kyc; CR_1:request_wallet_notice/case.person_may_not_request, CR_1:testing.after_kyc, CR_1:request_wallet_notice/testing.defaults; CR_1:request_wallet_notice/case.user_enrolled, CR_1:testing.after_kyc, CR_1:request_wallet_notice/testing.defaults; CR_1:settle_forget_request/case.member_settles, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc; CR_1:settle_forget_request/case.person_may_not_settle, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc; CR_1:settle_forget_request/case.settled_once, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc; CR_1:settle_forget_request/case.settles, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc; CR_1:settle_forget_request/case.settles_overdue, CR_1:settle_forget_request/testing.defaults, CR_1:testing.after_kyc; CR_1:verify_person/case.kyc_accepted, CR_1:testing.after_kyc, CR_1:verify_person/testing.defaults; CR_1:verify_person/case.kyc_rejected, CR_1:testing.after_kyc, CR_1:verify_person/testing.defaults; CR_1:vouch_for_shopper/case.only_web_shop, CR_1:testing.after_kyc, CR_1:vouch_for_shopper/testing.defaults; CR_1:vouch_for_shopper/case.wallet_holder, CR_1:testing.after_kyc, CR_1:vouch_for_shopper/testing.defaults; CR_1:workflow.confirm_contact_email, CR_1:confirm_contact_email/case.after_kyc, CR_1:confirm_contact_email/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.administrator_forgets, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.changed_email, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_failed, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_uncertain, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.notice_waits, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; CR_1:workflow.forget_contact, CR_1:forget_contact/case.person_forgets, CR_1:forget_contact/testing.defaults, CR_1:testing.after_kyc; change_contact_email/case.another_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.another_request, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.invalid_email, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.new_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.taken_address_waits, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.unknown_contact, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; change_contact_email/case.unnamed_caller, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, policy.found_by_email; change_contact_email/case.wrong_stage, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation, testing.after_notice, policy.found_by_email; complete_registration/case.gomer_notice_sent, testing.after_notice, complete_registration/testing.defaults; complete_registration/case.notice_sent, testing.after_notice, complete_registration/testing.defaults; complete_registration/case.person_may_not_complete, testing.after_notice, complete_registration/testing.defaults; confirm_contact_email/case.back_to_the_first, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; confirm_contact_email/case.back_to_the_first, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.confirms, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.last_request_counts, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.nothing_waits, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.old_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.stranger, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.taken_address, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.unknown_contact, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.unnamed_caller, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_contact_email/case.works_once, testing.cast, confirm_contact_email/testing.defaults, confirm_contact_email/testing.notation, testing.after_notice, policy.found_by_email; confirm_non_delivery/case.administrator_confirms, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email; confirm_non_delivery/case.person_may_not_confirm, testing.after_notice, confirm_non_delivery/testing.defaults, policy.found_by_email; fail_notice/case.administrator_may_not_fail, testing.after_notice, fail_notice/testing.defaults; fail_notice/case.notice_not_sent, testing.after_notice, fail_notice/testing.defaults; forget_contact/case.unknown_contact, testing.after_notice, forget_contact/testing.defaults, policy.found_by_email; forget_contact/case.unnamed_caller, testing.cast, forget_contact/testing.defaults, forget_contact/testing.notation, policy.found_by_email; give_address/case.administrator_may_not_ask, testing.after_notice, give_address/testing.defaults; give_address/case.notice_settled, testing.after_notice, give_address/testing.defaults; give_address/case.pending_notice, testing.after_notice, give_address/testing.defaults; list_contacts/case.administrator_lists, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; list_contacts/case.person_may_not_list, testing.cast, list_contacts/testing.defaults, list_contacts/testing.notation; mark_notice_uncertain/case.administrator_may_not_mark, testing.after_notice, mark_notice_uncertain/testing.defaults; mark_notice_uncertain/case.answer_lost, testing.after_notice, mark_notice_uncertain/testing.defaults; register_contact/case.address_free_after_forget, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice; register_contact/case.administrator_registers, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.already_registered, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.first_name_required, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.free_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.inherits_nothing, testing.after_notice, register_contact/testing.defaults; register_contact/case.invalid_email, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.name_symbols, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.one_name, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.registration_email_stays_taken, testing.cast, register_contact/testing.defaults, register_contact/testing.notation, testing.after_notice; register_contact/case.taken_address_of_another, register_contact/rule.own_address, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.unnamed_caller, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.waiting_address_is_free, testing.cast, change_contact_email/testing.defaults, change_contact_email/testing.notation; register_contact/case.waiting_address_is_free, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wallet_left_out, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_no_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; register_contact/case.wants_wallet, testing.cast, register_contact/testing.defaults, register_contact/testing.notation; retry_notice/case.administrator_retries, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; retry_notice/case.pending_not_retried, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; retry_notice/case.person_may_not_retry, testing.after_notice, retry_notice/testing.defaults, policy.found_by_email; verify_person/case.blank_address, verify_person/step.answer, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.not_registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.notice_waits, testing.after_notice, verify_person/testing.defaults; verify_person/case.only_web_fun, testing.cast, verify_person/testing.defaults, verify_person/testing.notation; verify_person/case.registered, testing.cast, verify_person/testing.defaults, verify_person/testing.notation, testing.after_notice; view_contact/case.another_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.own_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.unknown_contact, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.unnamed_caller, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email; view_contact/case.waiting_address_opens_nothing, testing.cast, view_contact/testing.defaults, view_contact/testing.notation, policy.found_by_email
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: listener.address: confirmed in the package, from the CR workflow.give_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 60195de73b71c30ff8b95883d39ee6cc171875c5d7525b94efa02bf2ce9a5b09
  designer_said: listener.registration: confirmed in the package, from the CR workflow.verify_person, policy.registration_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: ee41ee9687f397a9004f815a05cb6129daebc78b4824d487410ee6f3969f06b1
  designer_said: listener.notice_sent: confirmed in the package, from the CR CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5203bd3f5b9c320e17abba8d6fd263c829918291348262a0118f2c179f4085f5
  designer_said: listener.notice_not_sent: confirmed in the package, from the CR CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 9971c9dfc076cdc341df0d134f0d659e520cc77eb0749f1e1d53745494e3df70
  designer_said: listener.no_address: confirmed in the package, from the CR CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 00247a3917ac46efef8789b518a723335b536ba9cb675449a4575f193f9615fb
  designer_said: listener.notice_refused: confirmed in the package, from the CR CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: acc0ff4cf7dcc87a27f6210fed8b087225cbc10fbddf8111e171bfa6b46ada44
  designer_said: listener.notice_uncertain: confirmed in the package, from the CR CR_1:policy.new_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: listener.pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:policy.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: listener.user_enrolled: confirmed in the package, from the CR CR_1:workflow.request_wallet_notice, CR_1:policy.wallet_replies
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: f6931442e0fe6c038a0b3d80f743e289b2f69d946a22ce78ab23420be8dd6b71
  designer_said: listener.wallet_notice_sent: confirmed in the package, from the CR CR_1:workflow.complete_wallet_notice, CR_1:policy.wallet_notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: c2e7ac53362a9140ddc75e5109c8f9d29d3659b5afd97dca7f0f576d0068df1a
  designer_said: listener.shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:policy.shop_reaches
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: b62d15f09b670565ec394359dbf24f88b0848983d7bfb1d0509f0ea996caa8a2
  designer_said: listener.forgotten_to_web_wallet: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/input.start, CR_1:event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: b547c92ce796970ff981937e3a90a80a61eed5ab034925dfed0ab74dd581dd95
  designer_said: listener.late_enrollment: confirmed in the package, from the CR CR_1:ask_web_wallet_to_forget/input.start, CR_1:policy.late_enrollment
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 731634134d01ee859bcd95477deff692a5cd25b1a3d5b732aec8ace60e8ed5fb
  designer_said: listener.web_wallet_settled: confirmed in the package, from the CR CR_1:settle_forget_request/input.start, CR_1:policy.forget_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 29f07fc75dcc0ab4eafd37abff63788ba44bcedcdaf8811c01f37cc849bfc932
  designer_said: listener.forgotten_to_web_shop: confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/input.start, CR_1:event.contact_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: c74ef07a0f0a6b92ac33a306c9cf83c33315a7a0bba713103cd263860d843625
  designer_said: listener.web_shop_settled: confirmed in the package, from the CR CR_1:settle_forget_request/input.start, CR_1:policy.forget_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 3c83934eed4ee512a321afd4b228d9d2d31e0652415c8e5e0def7cb290e4313b
  designer_said: listener.address (decision), listener.registration (decision), listener.notice_sent (decision), listener.notice_not_sent (decision), listener.no_address (decision), listener.notice_refused (decision), listener.notice_uncertain (decision), listener.pseudonym (decision), listener.user_enrolled (decision), listener.wallet_notice_sent (decision), listener.shopper (decision), listener.forgotten_to_web_wallet (decision), listener.late_enrollment (decision), listener.web_wallet_settled (decision), listener.forgotten_to_web_shop (decision), listener.web_shop_settled (decision): confirmed in the package, from the CR CR_1:ask_web_shop_to_forget/input.start, CR_1:event.contact_forgotten; CR_1:ask_web_wallet_to_forget/input.start, CR_1:event.contact_forgotten; CR_1:ask_web_wallet_to_forget/input.start, CR_1:policy.late_enrollment; CR_1:policy.new_stages; CR_1:settle_forget_request/input.start, CR_1:policy.forget_wait; CR_1:workflow.complete_wallet_notice, CR_1:policy.wallet_notice; CR_1:workflow.give_pseudonym, CR_1:policy.pseudonym; CR_1:workflow.request_wallet_notice, CR_1:policy.wallet_replies; CR_1:workflow.vouch_for_shopper, CR_1:policy.shop_reaches; workflow.give_address; workflow.verify_person, policy.registration_service
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: 43c2a5ca2e03cc415d8be76c68f2f7243b8b4108d2a08679a48240ac3733325d
  designer_said: deadline.notice: confirmed in the package, from the CR fail_notice/input.start, setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: 77a853fb633c959c9dbf90ae4677da81cd4aa087411ce87c47d991edc5ea5225
  designer_said: deadline.forget_wait: confirmed in the package, from the CR CR_1:setting.forget_wait, CR_1:policy.forget_wait, CR_1:mark_forget_request_overdue/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: e112a44c2634d56f71f0e77e03a42ff226dcf77bc1f0c6fdfe02a0454315b9a2
  designer_said: deadline.notice (decision), deadline.forget_wait (decision): confirmed in the package, from the CR CR_1:setting.forget_wait, CR_1:policy.forget_wait, CR_1:mark_forget_request_overdue/input.start; fail_notice/input.start, setting.notice_deadline
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 4ce940a40c16b5f51dd525f981848247b2b8737a44ad4385172e9bc7fc193047
  designer_said: lifecycle.contact (decision), record.contact (decision): confirmed in the package, from the CR CR_1:policy.new_stages, CR_1:policy.counts_as_registered, CR_1:transition.accept, CR_1:transition.reject, CR_1:transition.wallet_notice, CR_1:transition.wallet_holder, CR_1:transition.forget_any, CR_1:policy.forget_frees; CR_1:record.contact.first_name, CR_1:policy.forget_frees, CR_1:privacy.protected_fields
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 0d095e6063d367151350a80882e16f74ed138ea55fc5b23a9fbd2aea0f022595
  designer_said: lifecycle.forget_request (decision), record.forget_request (decision): confirmed in the package, from the CR CR_1:record.forget_request.forget_request_id, CR_1:record.forget_request.contact, CR_1:record.forget_request.member, CR_1:record.forget_request.stage, CR_1:term.forget_request, CR_1:privacy.forget_request; CR_1:transition.ask_web_wallet, CR_1:transition.ask_web_shop, CR_1:transition.settle, CR_1:transition.overdue
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 3ca811d04509191853b20900c2dd6371e9d77dbac942bd2ac3eda5a02350f9ca
  designer_said: lifecycle.contact (decision), record.contact (decision), lifecycle.forget_request (decision), record.forget_request (decision): confirmed in the package, from the CR CR_1:policy.new_stages, CR_1:policy.counts_as_registered, CR_1:transition.accept, CR_1:transition.reject, CR_1:transition.wallet_notice, CR_1:transition.wallet_holder, CR_1:transition.forget_any, CR_1:policy.forget_frees; CR_1:record.contact.first_name, CR_1:policy.forget_frees, CR_1:privacy.protected_fields; CR_1:record.forget_request.forget_request_id, CR_1:record.forget_request.contact, CR_1:record.forget_request.member, CR_1:record.forget_request.stage, CR_1:term.forget_request, CR_1:privacy.forget_request; CR_1:transition.ask_web_wallet, CR_1:transition.ask_web_shop, CR_1:transition.settle, CR_1:transition.overdue
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: b7ee22bc45f6f8b1a23a1ecfe61a9113d044202ad2a3afec33fdf63c5975a6fe
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:policy.wallet_replies, CR_1:policy.not_authorized, CR_1:privacy.vouch, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 9ead419be2a5ef51b84e8c3c9a9abc34e4c48308da0c6db9a23079ffd3434540
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:policy.wallet_replies, CR_1:policy.not_authorized, CR_1:privacy.vouch, CR_1:policy.forget_reaches_members, CR_1:policy.who_answers
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: service.address: confirmed in the package, from the CR scope.address_service, workflow.give_address, privacy.address, setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 21478d291c7a48d84d2a90b1f342d577860cf5451c0b98fb97140dd955e9752c
  designer_said: service.registration: confirmed in the package, from the CR policy.registration_service, workflow.verify_person, verify_person/step.answer, setting.registration_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: c64bd8ccf52870bc76c5f00673bd319ca05d03f3908e49c914c63468fe692695
  designer_said: service.pseudonym: confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:policy.pseudonym, CR_1:privacy.pseudonym, CR_1:setting.pseudonym_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: fb910b257fdadab8ca01d50dec5e06029b3d2c57f10d68edc50a6b8167398372
  designer_said: service.shopper: confirmed in the package, from the CR CR_1:workflow.vouch_for_shopper, CR_1:policy.shop_reaches, CR_1:policy.own_reference, CR_1:setting.shopper_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: fc107a606a1cab3792b547d697ce1685bedb9445ea30f9300a3fbe333565c994
  designer_said: service.address (decision), service.registration (decision), service.pseudonym (decision), service.shopper (decision): confirmed in the package, from the CR CR_1:workflow.give_pseudonym, CR_1:policy.pseudonym, CR_1:privacy.pseudonym, CR_1:setting.pseudonym_wait; CR_1:workflow.vouch_for_shopper, CR_1:policy.shop_reaches, CR_1:policy.own_reference, CR_1:setting.shopper_wait; policy.registration_service, workflow.verify_person, verify_person/step.answer, setting.registration_wait; scope.address_service, workflow.give_address, privacy.address, setting.address_wait
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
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
  answer_digest: 0335e4c96784ca6f4ebab7f0824d048d360cf2b93c8a878e6add95b7a16b62a4
  designer_said: term.waiting_email: confirmed in the package, from the CR term.waiting_email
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
  answer_digest: 77f42280f63155e4a4432659697fcb05f41aa8c0f048f936b5dd61a50309ad32
  designer_said: term.stage: confirmed in the package, from the CR CR_1:term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 70f8e640d8f444e1a2e0c51bb061110321ab5bf80c10f0b8c30bd2d2f1cbcf3f
  designer_said: term.forget: confirmed in the package, from the CR CR_1:term.forget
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
  designer_said: term.notice: confirmed in the package, from the CR term.notice
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: term.reference: confirmed in the package, from the CR term.reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: term.kyc_grounds: confirmed in the package, from the CR CR_1:term.kyc_grounds
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: dcebf1ca14a398c133b1d569cb391ccada29d1ba98e648043b54de58ae60399b
  designer_said: term.pseudonym: confirmed in the package, from the CR CR_1:term.pseudonym
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: f395ab80931ec40e65296616fac8887900aed0176da0086dd3a5637c33b8d5a0
  designer_said: term.wallet_holder: confirmed in the package, from the CR CR_1:term.wallet_holder
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: d31797985c494df9130cdfab64d5ac6dd514fe3bfffff69972ddebb163f974e6
  designer_said: term.forget_request: confirmed in the package, from the CR CR_1:term.forget_request
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 600a16e6e62b5d417ebc2acb5d15db5603f97789e686caa6ff790679c55931cb
  designer_said: term.member: confirmed in the package, from the CR CR_1:term.member
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 174b4cb43b96acf17c1aabfa3cb5608803014912e38f6e3c22782cadeaf6f868
  designer_said: term.contact (decision), term.first_name (decision), term.middle_name (decision), term.last_name (decision), term.current_email (decision), term.waiting_email (decision), term.registration_email (decision), term.web_wallet (decision), term.stage (decision), term.forget (decision), term.kyc (decision), term.wallet_address (decision), term.verify (decision), term.notice (decision), term.reference (decision), term.kyc_grounds (decision), term.pseudonym (decision), term.wallet_holder (decision), term.forget_request (decision), term.member (decision): confirmed in the package, from the CR CR_1:term.forget; CR_1:term.forget_request; CR_1:term.kyc_grounds; CR_1:term.member; CR_1:term.pseudonym; CR_1:term.stage; CR_1:term.wallet_holder; register_contact/first_name; register_contact/last_name; register_contact/middle_name; register_contact/web_wallet; term.contact; term.current_email; term.kyc; term.notice; term.reference; term.registration_email; term.verify; term.waiting_email; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
