# DOMAIN_DECISIONS_WEB_WALLET

identity: `web_wallet::DOMAIN_DECISIONS_WEB_WALLET` · ledger `web_wallet::DOMAIN_LEDGER_WEB_WALLET`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 784755e69bf0333d7917c638fce57d7130f35482162727304e9b5c2a4c711c64
  designer_said: profile.domain: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 688aeba56bcf7db7f65538882a70441a631ec1331a024c75171744f8fe7e81f1
  designer_said: profile.problem: confirmed in the package, from the CR purpose.summary, purpose.registered_people, purpose.financial_identity, privacy.no_profile, purpose.user_id, privacy.reference_in_identity, purpose.three_kinds, policy.no_authority_from_ids, privacy.pseudonym, scope.later, scope.person
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: workflow.enroll_user: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a445ca1afa0a302d829d1cb97de4fcfd9ce1262cc066bdf59d57035c297cfa4b
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: workflow.list_wallets: confirmed in the package, from the CR list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 606fb9aff0df2946b1c7fdfba114e9189aea6b18b5b9bdcf88c451d17a472d16
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 691f4e2f16af5e851b8e066be2db6026d957de79341573172c6a5484df554786
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3f9a35a841387f279ae3b6fd47507ae2e528bba0353ef6aa487532e702624c34
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 945340238bdc4c4a8631e397101f95b0170497647aaa863014f401eafa8a052f
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 6ba7a6678ae5c70b49cbdbe3a2db1b5855b7ab5ee1d4f6a55b51427d3a427647
  designer_said: workflow.forget_user: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: b600fda2f7a5790c91252428326766288efe78339161657cbb6b25c6e4719d3d
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity; workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids; workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 4b2081b18c0a50c2dc36aae2584ef46f37819178f4c3bebfe7ba00af0d615de3
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: ae3bd268b40521a4ba0d2918528019e0bb0023251dafebef602c4a3473704437
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 837767a47aae61d599d6a5bc0e3d3df793d6a0e655c64e9e91bc4faf349fccbe
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 13faa96127dd48d5bedc5b619a014ab52f2016b9d01f39bf2c23de1037746aee
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: 18f4239b09843954106d4e2aeb7a0390d3850e26f9bb49e48bfcdd865009e41b
  designer_said: profile.owner: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: bb62682aa3f7d16e2f5e7b2b1f5f4f39d085fc996efd9c2b175ad53323057225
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
  answer_digest: ad1272c258e9897a94ccb8b62de668f3c50a8c48547ef403ebdba15c1159c74a
  designer_said: actor.web_contacts: confirmed in the package, from the CR actor.web_contacts, actor.wallet_operator, enroll_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 2bf72acc6728bf42747c8c65a2a5d6bde71629579ed20859cf5f7ba015b7b20d
  designer_said: actor.wallet_operator: confirmed in the package, from the CR actor.wallet_operator, actor.web_contacts, enroll_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 3cf406f49fefdedeb5428e1d4cda788f66cd1ad85142eb329fef5b20df69397f
  designer_said: actor.person: confirmed in the package, from the CR actor.person, scope.person, privacy.own_wallets
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 00abf281f8d95d152d76039a4e755e3ee50b1224c150b13cb57a4149e6ea0f85
  designer_said: actor.web_contacts (decision), actor.wallet_operator (decision), actor.person (decision): confirmed in the package, from the CR actor.person, scope.person, privacy.own_wallets; actor.wallet_operator, actor.web_contacts, enroll_user/input.start; actor.web_contacts, actor.wallet_operator, enroll_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 3ee75f5d519b24b9f7d2010f7d5333b41defa1095625a13028d9f3e25d4c3d69
  designer_said: workflow.enroll_user: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: b661d0d357e0f0b5584cfb31926f16d3631eff89a819c791c99a2306de9c1241
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8763d63c499f2442aa76f86a5b3f9d175fa8a734ef16c913a90fba0d81355b92
  designer_said: workflow.list_wallets: confirmed in the package, from the CR list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: d02ba4df52bd42a37a819dde1d7bf8c5694402cdbf560c6e33dfbdaca9105b5a
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 973edbbd94d8abb1c8fd4a629b92353865883a0797287f221b4fb524c954ee58
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: af5cf4dd65f469048a96a79ccd6c0b6ddcf4ba2c34039ba79573da50e4f497d4
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 10b23c20740dc0306ead813e906d32a77f2a3b94f44b0d2ebd5a4fe1ac565099
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 42b47c9b98cb274ce6d9c322c6afca3bea140f8b0069501946d27e32389bf069
  designer_said: workflow.forget_user: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: f06dde5c98100381bbbf59f0f1ba29faa483ade269df19357a12a8272b64d058
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity; workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids; workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: workflow.enroll_user: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 71cf80a666d6a0adfba942a238447c955a7583aed5a34765abc37b17ee8e60db
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: workflow.list_wallets: confirmed in the package, from the CR list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d56c4317c6598733379ed84f5b22b45c2c5a44a90b0a3f2c483d20276911aa6e
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: bd34d50f40e61e50f59c366343a5f2025bfe2cac00f2a654118da31504bb98ce
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: ff3e8422d89b6ecc2fe851132b6a8d3e0b3a7e1dac72f9f35e17e146ed4be0f8
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: f3b58db31db7faa41e86fc9979c94aba6130cc8b0ddd3b2614d700a86e3b6f74
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 1a9064b74955a8e7b757ff170628e5730ee05a72f6c3c1ce81794719f5a1937b
  designer_said: workflow.forget_user: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: c230e58fdd56ef152635aeb9d85cf2828f5df723d8f82046f7f1b2b0ab4eee1e
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity; workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids; workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 9a8dbef3e2eaa861223ac9261ae513fea194abbbaddc7f6534af9fc93d74e19c
  designer_said: subdomain.identity: confirmed in the package, from the CR scope.subdomains
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: de58baa102e2b4411fed23d3f05277a434d11345924eadc346d2ba4ccc30089a
  designer_said: subdomain.wallet: confirmed in the package, from the CR scope.subdomains
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: ea06d71dca25ba107779887590a7a7964691b1bdc5267652b98fdc26548b8189
  designer_said: subdomain.identity (decision), subdomain.wallet (decision): confirmed in the package, from the CR scope.subdomains
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 5b101738874d497fa99edb3b32cf5c886bd1ac1f327ccea16328d6f12dfff5c4
  designer_said: profile.federations: confirmed in the package, from the CR scope.authority, scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: dc9f2f6352bac88a09c7070171e3ff82dc20c61dc6fa5f6269dc4210e5b369c9
  designer_said: profile.federations: confirmed in the package, from the CR scope.authority, scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: workflow.enroll_user: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 768be55224374cd63bb8ac81a046d4e6a6968e9c07dea6b216ad3c8bdfeb50e9
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: workflow.list_wallets: confirmed in the package, from the CR list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 1f13102521680d23705440fcfb40b20557de0347a07c728c2a9033a08d22fa93
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 6a113552202d3ca39b24f1ff36a5aa0db667b37b41ca21aa70089b8db181ab30
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 544bd12e1130eb98521b23def843141bf247a375d304231d0cf31dd50974fa7b
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0a97546c6334400592e35e3a025f3c9e43d26ddacd563552b951e4bfbf68962c
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 75cc3b3ec7b81ae6ba7b47149665479b5aa095983afabf3ac0f1d30f4b598b40
  designer_said: workflow.forget_user: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0188d33b72d6792be7eb5adf396fda5863f2063b51587b2d047d336cb2613b44
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened, open_wallet/step.find_user, open_wallet/end.user_unknown; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened, open_btc_wallet/step.find_user, open_btc_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened, open_eth_wallet/step.find_user, open_eth_wallet/end.user_unknown, privacy.reference_in_identity; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened, open_usd_wallet/step.find_user, open_usd_wallet/end.user_unknown, privacy.reference_in_identity; workflow.forget_user, forget_user/input.start, forget_user/user, forget_user/rule.permission, forget_user/step.delete, forget_user/step.wallets_stay, forget_user/step.reply, forget_user/end.forgotten, forget_user/end.not_enrolled, policy.forget, transition.forget, term.forget, policy.no_authority_from_ids; workflow.list_my_wallets, list_my_wallets/input.start, list_my_wallets/kind, list_my_wallets/rule.permission, list_my_wallets/step.list, list_my_wallets/end.listed, scope.person, privacy.own_wallets, privacy.reference_in_identity, policy.no_authority_from_ids, setting.list_size
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c4c6b64e2d68fc6fb377686c83f935799a22f21c64bfd575b80a21e2a51af497
  designer_said: open_wallet/rule.valid_kind: confirmed in the package, from the CR open_wallet/rule.valid_kind
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: ae262b69f8c48b813d869a382639d515a87cc2426fe1dfcfff20e6e256a0e3e0
  designer_said: open_eth_wallet/rule.only_eth: confirmed in the package, from the CR purpose.three_kinds, open_eth_wallet/rule.only_eth
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e5022ccc4cf6b25884528f3e06dd99aae7fb95a4d172874c5554feb072dbce80
  designer_said: open_btc_wallet/rule.only_btc: confirmed in the package, from the CR purpose.three_kinds, open_btc_wallet/rule.only_btc
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c708dc4d345c44e0befad189ea50ad585e36bf1a437df4735652001a16e31f2c
  designer_said: open_usd_wallet/rule.only_usd: confirmed in the package, from the CR purpose.three_kinds, open_usd_wallet/rule.only_usd
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e4b076eab39e7144f23e2238ae7b40d2576c27bb155c96b409bf6805f686f973
  designer_said: open_wallet/rule.valid_kind (decision), open_eth_wallet/rule.only_eth (decision), open_btc_wallet/rule.only_btc (decision), open_usd_wallet/rule.only_usd (decision): confirmed in the package, from the CR open_wallet/rule.valid_kind; purpose.three_kinds, open_btc_wallet/rule.only_btc; purpose.three_kinds, open_eth_wallet/rule.only_eth; purpose.three_kinds, open_usd_wallet/rule.only_usd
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
  answer_digest: 2c8bab17dce57e53f7c3cebdf3482e70eab07ca2bb615249739904a0a25fb623
  designer_said: event.user_enrolled: confirmed in the package, from the CR enroll_user/step.create, enroll_user/end.enrolled, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: f2cef31e0ec71d1c6f470ffadd7782e04e5528f3cbf438b7c65bbb192147e1d5
  designer_said: event.wallet_opened: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, event.wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 6d715e6c51e63a4d43b362c290a54db2452fac9103934090feeef1d258e16f77
  designer_said: event.wallets_listed: confirmed in the package, from the CR event.wallets_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 77f56e52149f43733f668c7cf8fa87abd36314179bef2474de9b2e5ccd91a58e
  designer_said: event.eth_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.eth_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 3ae328f35a325725654b090b9b7c60ea9b17b29b5006b457c13de5af72d170cd
  designer_said: event.btc_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.btc_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 60df464dc23a5b3ba5339e2ea204278cd570f529481c1a65728c94dbda0f2f1f
  designer_said: event.usd_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.usd_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 5a5c8aeef6ccb696f4f63e3d1517d3a298e7c0004876e60b8d183beb585b9789
  designer_said: event.my_wallets_listed: confirmed in the package, from the CR event.my_wallets_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: c7c70005f66ec1c2eef63c21f629a0bbc4cf58d7f7b0dcef706d9e476b6a0ef3
  designer_said: event.user_forgotten: confirmed in the package, from the CR event.user_forgotten
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 55295f2514b970c076c9644435c9b2b96768780d7acb0add747a511d3cc28ec2
  designer_said: event.user_enrolled (decision), event.wallet_opened (decision), event.wallets_listed (decision), event.eth_wallet_opened (decision), event.btc_wallet_opened (decision), event.usd_wallet_opened (decision), event.my_wallets_listed (decision), event.user_forgotten (decision): confirmed in the package, from the CR enroll_user/step.create, enroll_user/end.enrolled, event.user_enrolled; event.my_wallets_listed; event.user_forgotten; event.wallets_listed; purpose.three_kinds, event.btc_wallet_opened; purpose.three_kinds, event.eth_wallet_opened; purpose.three_kinds, event.usd_wallet_opened; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, event.wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: enroll_user/case.enrolls: confirmed in the package, from the CR enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9d3a2fcc969784310cd7a8f6c4f66b04e9d62fd57714cb806ec1886bf9f0ba4c
  designer_said: enroll_user/case.enrolled_once: confirmed in the package, from the CR enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: enroll_user/case.only_web_contacts: confirmed in the package, from the CR enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 664b6f123630d35341df14a04713d389a40877dd0d8bb073f1e8f0f22c5780dd
  designer_said: open_wallet/case.another_wallet: confirmed in the package, from the CR open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9cf26fa81abd354ee80c45c832148a33b94bb58e70791f4611ce983eb74f4f14
  designer_said: open_wallet/case.only_operator: confirmed in the package, from the CR open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 39d052b1841242418c8c20b252735f19d6da8dd3c84fd45cebca13da1a88411a
  designer_said: list_wallets/case.operator_lists: confirmed in the package, from the CR list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8f7dcec4a6e23c21a41ad60f286144e036951493d47a75a8f341327f8d5ce48a
  designer_said: list_wallets/case.only_operator: confirmed in the package, from the CR list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: edc2a8af1421f4dd6d05a6b18623e644f06ab5b1af973c79ad3cbc34c8886d8b
  designer_said: open_wallet/case.unknown_kind: confirmed in the package, from the CR open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: da381e14307dab12c6df7def5eb9a40c75f43df7ff5221a13c857c30cae78779
  designer_said: open_eth_wallet/case.opens: confirmed in the package, from the CR open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1dfbc57f6456a2224f3431b4cb0af5e6bda7c76f2740d4794272489e7c549d5f
  designer_said: open_btc_wallet/case.opens: confirmed in the package, from the CR open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fae443b8bb5c0d1e9fc147a5f04f2712a6dbf867c83f9394b7bd112d21942cab
  designer_said: open_usd_wallet/case.opens: confirmed in the package, from the CR open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a3c07fe73dc63bb66030a0eec1b25ed3d96d627ce8656ae9432b551696a39984
  designer_said: open_eth_wallet/case.only_operator: confirmed in the package, from the CR open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ae4140394d2eeb0babf945b073dca5a0bbf8c0c1f2a2c076815389e6fd48b105
  designer_said: open_btc_wallet/case.only_operator: confirmed in the package, from the CR open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 826f6142dd5c1e9f7ccba4e3d3e077b2d80c6c1069aeb1ce92ee0f598306ac4a
  designer_said: open_usd_wallet/case.only_operator: confirmed in the package, from the CR open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8b839d4c3138c95347bbe2541009a540d8bb83da5610798a59621eb27273d3f1
  designer_said: open_eth_wallet/case.other_kind: confirmed in the package, from the CR open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c08db0151415492c8ee8c11a7a7c33f068dfec730cd46f6c2ec6afd4a3a4bfb3
  designer_said: open_btc_wallet/case.other_kind: confirmed in the package, from the CR open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a1c0ca0dd7746acb227a16ad59bcab20f5cd21f0239b24dd1b587e62f422fd59
  designer_said: open_usd_wallet/case.other_kind: confirmed in the package, from the CR open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: dd8b9e7f3bc9f10561fdbe9285b756af86d547eb8860cd85e411519acdcf148b
  designer_said: list_my_wallets/case.own_wallets: confirmed in the package, from the CR list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1af79744431684c9a3ea47e32ec85f30c1d65417c90bb1196140b87778bce14d
  designer_said: list_my_wallets/case.no_wallet: confirmed in the package, from the CR list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 31be67a280f0336e76d1088d4a804c07e436bd15c4ff907e1b0e72ee2eb759bb
  designer_said: list_my_wallets/case.operator_refused: confirmed in the package, from the CR list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d193e3bafea2afec9bd364518174ac35407643dcbd82fd1b141f14de0f6cea1d
  designer_said: forget_user/case.forgets: confirmed in the package, from the CR forget_user/case.forgets, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: df61df6c376e7f5a2f5a3265b2a02278b87716febbe502c16b8358e2433d94a3
  designer_said: list_my_wallets/case.forgotten: confirmed in the package, from the CR list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 24d34c3560949a9477e05e852bfe0259b49546018ab493a187f0c1712088172b
  designer_said: forget_user/case.not_enrolled: confirmed in the package, from the CR forget_user/case.not_enrolled, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0e2875649a3e9a167150db330236cb416d733dc34af16240353b0af9b8e5c613
  designer_said: forget_user/case.only_web_contacts: confirmed in the package, from the CR forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 64671f568f23796cab19b850b79a2b754a023c413ee0cd903aee3ee36ab2ee5b
  designer_said: open_wallet/case.unknown_user: confirmed in the package, from the CR open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d86c1c2b581fe78b0499cf29239bfedc0bea42e03f032c423944c4d10aa95fec
  designer_said: open_eth_wallet/case.unknown_user: confirmed in the package, from the CR open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d7312306bdce88bc60b2894562032e4e514788078675860ab77eed28ea5e69af
  designer_said: open_btc_wallet/case.unknown_user: confirmed in the package, from the CR open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 98f577c15096c819eb055373e650ef8f1b1e13acaab54735bd9968eff8150fae
  designer_said: open_usd_wallet/case.unknown_user: confirmed in the package, from the CR open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 95d01ea405d498fa5d1b78513cc3bd1d7426f2d24d772b950918d07a50e13a16
  designer_said: enroll_user/case.enrolls (decision), enroll_user/case.enrolled_once (decision), enroll_user/case.only_web_contacts (decision), open_wallet/case.another_wallet (decision), open_wallet/case.only_operator (decision), list_wallets/case.operator_lists (decision), list_wallets/case.only_operator (decision), open_wallet/case.unknown_kind (decision), open_eth_wallet/case.opens (decision), open_btc_wallet/case.opens (decision), open_usd_wallet/case.opens (decision), open_eth_wallet/case.only_operator (decision), open_btc_wallet/case.only_operator (decision), open_usd_wallet/case.only_operator (decision), open_eth_wallet/case.other_kind (decision), open_btc_wallet/case.other_kind (decision), open_usd_wallet/case.other_kind (decision), list_my_wallets/case.own_wallets (decision), list_my_wallets/case.no_wallet (decision), list_my_wallets/case.operator_refused (decision), forget_user/case.forgets (decision), list_my_wallets/case.forgotten (decision), forget_user/case.not_enrolled (decision), forget_user/case.only_web_contacts (decision), open_wallet/case.unknown_user (decision), open_eth_wallet/case.unknown_user (decision), open_btc_wallet/case.unknown_user (decision), open_usd_wallet/case.unknown_user (decision): confirmed in the package, from the CR enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; forget_user/case.forgets, testing.references, forget_user/testing.defaults, forget_user/testing.notation; forget_user/case.not_enrolled, testing.references, forget_user/testing.defaults, forget_user/testing.notation; forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation; list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: e52821e7837b8168d074f2c250817de8636a7af5ed09dc8a0e034ddb2f5d7e4b
  designer_said: listener.enroll_request: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 4a0f2d766b64c7fefdfc7d74fa932c1a1ccac1908ff6679cbd0d7494cae48651
  designer_said: listener.forget_request: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: d1d07d5e3dc68d060f5662a129a4ce103b8400a956eb18a23bdcb8a1bf0d8304
  designer_said: listener.open_eth: confirmed in the package, from the CR purpose.three_kinds, open_eth_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 5edfb8a6172f84aa680f0dfca49bf513d0723cb0faec33a074e71f702c9e663c
  designer_said: listener.open_btc: confirmed in the package, from the CR purpose.three_kinds, open_btc_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 4c7be8ced0b7eb1f5e3adf6fc1b1fc381c2f6a2a4bfe8df958ae8f96656baa76
  designer_said: listener.open_usd: confirmed in the package, from the CR purpose.three_kinds, open_usd_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 7d9463d9e2e3acaf964b563e6661fb1fb5e9e3ca3f9b56bd0f50268df082d742
  designer_said: listener.enroll_request (decision), listener.forget_request (decision), listener.open_eth (decision), listener.open_btc (decision), listener.open_usd (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled; purpose.three_kinds, open_btc_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_eth_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_usd_wallet/input.start, event.user_enrolled; workflow.forget_user, forget_user/input.start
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
  answer_digest: f26f4c63ff4116845cf9656ac2d9bda50d60d789f1a38f11e3aac1f296b67119
  designer_said: lifecycle.user (decision), record.user (decision): confirmed in the package, from the CR record.user.contact_reference, transition.enroll, transition.forget, policy.forget; record.user.user_id, record.user.stage, record.user.contact_reference, policy.no_other_tie, purpose.user_id, privacy.reference_in_identity, policy.one_user, policy.keyed_addresses, policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: efa4c2d8df3d8835b3a6ef49f19f8b41603ec2af297e1cbb090bd314b487e8d8
  designer_said: lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, policy.keyed_addresses, privacy.own_wallets; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, transition.open, transition.open_eth, transition.open_btc, transition.open_usd
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 05b4834b4633f2a12537e1181977a345bee33a0ad1ef7eaf5dc87b97676f3443
  designer_said: lifecycle.user (decision), record.user (decision), lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR record.user.contact_reference, transition.enroll, transition.forget, policy.forget; record.user.user_id, record.user.stage, record.user.contact_reference, policy.no_other_tie, purpose.user_id, privacy.reference_in_identity, policy.one_user, policy.keyed_addresses, policy.forget; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, policy.keyed_addresses, privacy.own_wallets; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, transition.open, transition.open_eth, transition.open_btc, transition.open_usd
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
  answer_digest: 2e49c003404b1b35c341033e184ea8319cac1ddfc567e354b9ce3d0821fa6481
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 6812c7b779543ca1333a8b1d64b5891926a7e14dd27c90ff638d6b5c6fe87815
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries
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
  answer_digest: b8d054f50c846699b9ed0420b256aaad7cc2b3a472ce0db8ca8562b177039c55
  designer_said: service.enroll: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled, actor.web_contacts, actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 0c211252cf117973be2eb0a321e3e6847bb5a4f2cf45066ca3231bc3a78b1692
  designer_said: service.forget: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start, forget_user/step.reply
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 694edac32029fde218b40f653acc615cdc048787383048914eb332baa5e17083
  designer_said: service.enroll (decision), service.forget (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled, actor.web_contacts, actor.wallet_operator; workflow.forget_user, forget_user/input.start, forget_user/step.reply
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
  answer_digest: 86ed7e363e97d29778671f0be53ce5c3f052ab4d21cc8829359f1bc0d1517017
  designer_said: term.contact_reference: confirmed in the package, from the CR term.contact_reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e0d7641f62b598c952ffcb90c3b304d589e5014af6616073389446f67e7b743f
  designer_said: term.user: confirmed in the package, from the CR term.user
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: dde138727b8c21216d2c8de73ec9d1a557b14000f272b96c3c7caddcb9badae6
  designer_said: term.user_id: confirmed in the package, from the CR term.user_id
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: fba3d995644fadbe1818f481c5f7d38c6c6bf739b6d54bb412ff19888303a5cd
  designer_said: term.enroll: confirmed in the package, from the CR term.enroll
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 748f1769de29e49ff12e9d53812fb31fdaefa1449d8b087bc3c25d6c4f784516
  designer_said: term.wallet: confirmed in the package, from the CR term.wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: f73873112e759a12cd81209542db787675bcca80005304271c1f2cfecab7c7c8
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: f43da7ae3cd6a34321c037f2ac3c26edbb26ba5c49fad8ea389ee8e722b37afb
  designer_said: term.forget: confirmed in the package, from the CR term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 381a6fe76985099ce325f7e227d4e8736b66ec80cb460a38b406c36808e82471
  designer_said: term.kind: confirmed in the package, from the CR record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, term.kind
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6851d5335781c2dffdb5160b1b2e0db66b7d3c9c227f09f37c67745895d9738d
  designer_said: term.contact_reference (decision), term.user (decision), term.user_id (decision), term.enroll (decision), term.wallet (decision), term.wallet_address (decision), term.forget (decision), term.kind (decision): confirmed in the package, from the CR record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, term.kind; term.contact_reference; term.enroll; term.forget; term.user; term.user_id; term.wallet; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 1
  answer_digest: 98eec7b13e1099c73b0846ad6d96601ae7eb58bf967323e5cb4d843d9db49aee
  designer_said: profile.authority: confirmed in the package, from the CR CR_1:scope.owner_principal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: d14f13e5c0bd059adad4be8e9f9bb618526e4b0a11f8576ff664293d59548f96
  designer_said: actor.web_contacts: confirmed in the package, from the CR CR_1:actor.web_contacts, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 93a62434f8a096015d587f4486b7562b3056cd99e8fc56afe5aff476d7ef9ed6
  designer_said: actor.wallet_operator: confirmed in the package, from the CR CR_1:actor.wallet_operator, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 35956bdeca1751cda9fcfba816ec5dca32db75ec60e606a225edb4feb5c186b4
  designer_said: actor.person: confirmed in the package, from the CR CR_1:actor.person, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: f09d443ea2cade5cc8c32424d68af8a55f3ca0d70ed3f8a37c28ede2ed5d86f4
  designer_said: actor.web_contacts (decision), actor.wallet_operator (decision), actor.person (decision): confirmed in the package, from the CR CR_1:actor.person, CR_1:scope.change; CR_1:actor.wallet_operator, CR_1:scope.change; CR_1:actor.web_contacts, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: fc61ac2b0525d8d6fca5a1f61dd1289474ab03056f0896f7afe0872732d41726
  designer_said: workflow.enroll_user: confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a0eb5532c8d46d9aff8b18c5d7031c015682b4203299a42c1a8377a3b5d95030
  designer_said: workflow.open_wallet: confirmed in the package, from the CR CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: b8b8e683dc53729e0d05b80e2e1ea776694847411b0542974d35ea4a57dbf15f
  designer_said: workflow.list_wallets: confirmed in the package, from the CR CR_1:workflow.list_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: db9f9501675d83110aeb9681f2f3201d039df49f2573a1d686085a5ec282d6ee
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR CR_1:workflow.open_eth_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 9a5198704cfac68d9ff7c1b5d80e5ec7f1ded85a9126d2eb2e99534a75887021
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR CR_1:workflow.open_btc_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 131e57a5735d4431f17e0686ef8679df8587665281e06cb6d52eae56ea250190
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR CR_1:workflow.open_usd_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 16217dbe8fb69f9c20f0bbcec1198b51f43dbaed8d72988e4122c7e4cd3b6a8e
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR CR_1:workflow.list_my_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 7c4946e0fc0b58bc6e49031fec6a73dfef818f4bc2fa0e5ad78c8119314a269d
  designer_said: workflow.forget_user: confirmed in the package, from the CR CR_1:workflow.forget_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: af534334a62da61986fe47f29df86cffcca593da4ab8cdfb21acde1ec39be298
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision): confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change; CR_1:workflow.forget_user, CR_1:scope.change; CR_1:workflow.list_my_wallets, CR_1:scope.change; CR_1:workflow.list_wallets, CR_1:scope.change; CR_1:workflow.open_btc_wallet, CR_1:scope.change; CR_1:workflow.open_eth_wallet, CR_1:scope.change; CR_1:workflow.open_usd_wallet, CR_1:scope.change; CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: enroll_user/case.enrolls: confirmed in the package, from the CR enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9d3a2fcc969784310cd7a8f6c4f66b04e9d62fd57714cb806ec1886bf9f0ba4c
  designer_said: enroll_user/case.enrolled_once: confirmed in the package, from the CR enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: enroll_user/case.only_web_contacts: confirmed in the package, from the CR enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 664b6f123630d35341df14a04713d389a40877dd0d8bb073f1e8f0f22c5780dd
  designer_said: open_wallet/case.another_wallet: confirmed in the package, from the CR open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9cf26fa81abd354ee80c45c832148a33b94bb58e70791f4611ce983eb74f4f14
  designer_said: open_wallet/case.only_operator: confirmed in the package, from the CR open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 39d052b1841242418c8c20b252735f19d6da8dd3c84fd45cebca13da1a88411a
  designer_said: list_wallets/case.operator_lists: confirmed in the package, from the CR list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8f7dcec4a6e23c21a41ad60f286144e036951493d47a75a8f341327f8d5ce48a
  designer_said: list_wallets/case.only_operator: confirmed in the package, from the CR list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: edc2a8af1421f4dd6d05a6b18623e644f06ab5b1af973c79ad3cbc34c8886d8b
  designer_said: open_wallet/case.unknown_kind: confirmed in the package, from the CR open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: da381e14307dab12c6df7def5eb9a40c75f43df7ff5221a13c857c30cae78779
  designer_said: open_eth_wallet/case.opens: confirmed in the package, from the CR open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1dfbc57f6456a2224f3431b4cb0af5e6bda7c76f2740d4794272489e7c549d5f
  designer_said: open_btc_wallet/case.opens: confirmed in the package, from the CR open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fae443b8bb5c0d1e9fc147a5f04f2712a6dbf867c83f9394b7bd112d21942cab
  designer_said: open_usd_wallet/case.opens: confirmed in the package, from the CR open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a3c07fe73dc63bb66030a0eec1b25ed3d96d627ce8656ae9432b551696a39984
  designer_said: open_eth_wallet/case.only_operator: confirmed in the package, from the CR open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ae4140394d2eeb0babf945b073dca5a0bbf8c0c1f2a2c076815389e6fd48b105
  designer_said: open_btc_wallet/case.only_operator: confirmed in the package, from the CR open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 826f6142dd5c1e9f7ccba4e3d3e077b2d80c6c1069aeb1ce92ee0f598306ac4a
  designer_said: open_usd_wallet/case.only_operator: confirmed in the package, from the CR open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8b839d4c3138c95347bbe2541009a540d8bb83da5610798a59621eb27273d3f1
  designer_said: open_eth_wallet/case.other_kind: confirmed in the package, from the CR open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c08db0151415492c8ee8c11a7a7c33f068dfec730cd46f6c2ec6afd4a3a4bfb3
  designer_said: open_btc_wallet/case.other_kind: confirmed in the package, from the CR open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a1c0ca0dd7746acb227a16ad59bcab20f5cd21f0239b24dd1b587e62f422fd59
  designer_said: open_usd_wallet/case.other_kind: confirmed in the package, from the CR open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: dd8b9e7f3bc9f10561fdbe9285b756af86d547eb8860cd85e411519acdcf148b
  designer_said: list_my_wallets/case.own_wallets: confirmed in the package, from the CR list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1af79744431684c9a3ea47e32ec85f30c1d65417c90bb1196140b87778bce14d
  designer_said: list_my_wallets/case.no_wallet: confirmed in the package, from the CR list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 31be67a280f0336e76d1088d4a804c07e436bd15c4ff907e1b0e72ee2eb759bb
  designer_said: list_my_wallets/case.operator_refused: confirmed in the package, from the CR list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d193e3bafea2afec9bd364518174ac35407643dcbd82fd1b141f14de0f6cea1d
  designer_said: forget_user/case.forgets: confirmed in the package, from the CR forget_user/case.forgets, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: df61df6c376e7f5a2f5a3265b2a02278b87716febbe502c16b8358e2433d94a3
  designer_said: list_my_wallets/case.forgotten: confirmed in the package, from the CR list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 24d34c3560949a9477e05e852bfe0259b49546018ab493a187f0c1712088172b
  designer_said: forget_user/case.not_enrolled: confirmed in the package, from the CR forget_user/case.not_enrolled, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0e2875649a3e9a167150db330236cb416d733dc34af16240353b0af9b8e5c613
  designer_said: forget_user/case.only_web_contacts: confirmed in the package, from the CR forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 64671f568f23796cab19b850b79a2b754a023c413ee0cd903aee3ee36ab2ee5b
  designer_said: open_wallet/case.unknown_user: confirmed in the package, from the CR open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d86c1c2b581fe78b0499cf29239bfedc0bea42e03f032c423944c4d10aa95fec
  designer_said: open_eth_wallet/case.unknown_user: confirmed in the package, from the CR open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d7312306bdce88bc60b2894562032e4e514788078675860ab77eed28ea5e69af
  designer_said: open_btc_wallet/case.unknown_user: confirmed in the package, from the CR open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 98f577c15096c819eb055373e650ef8f1b1e13acaab54735bd9968eff8150fae
  designer_said: open_usd_wallet/case.unknown_user: confirmed in the package, from the CR open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a569980794b764d60188a3ee245b577238cf1ce309e5a21660230bb27f579d15
  designer_said: open_wallet/case.unheld: confirmed in the package, from the CR CR_1:open_wallet/case.unheld, CR_1:actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cfd063030d612181a2d4d5e0ee4a68b94b3e1298a2c0f25b2fa186c7a6198498
  designer_said: open_wallet/case.revoked: confirmed in the package, from the CR CR_1:open_wallet/case.revoked, CR_1:actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3df1cd4be81bcf74be2014f153a9ffa8b4bc87bd2dd0adf0b5dd7fab7a6be0b5
  designer_said: enroll_user/case.enrolls (decision), enroll_user/case.enrolled_once (decision), enroll_user/case.only_web_contacts (decision), open_wallet/case.another_wallet (decision), open_wallet/case.only_operator (decision), list_wallets/case.operator_lists (decision), list_wallets/case.only_operator (decision), open_wallet/case.unknown_kind (decision), open_eth_wallet/case.opens (decision), open_btc_wallet/case.opens (decision), open_usd_wallet/case.opens (decision), open_eth_wallet/case.only_operator (decision), open_btc_wallet/case.only_operator (decision), open_usd_wallet/case.only_operator (decision), open_eth_wallet/case.other_kind (decision), open_btc_wallet/case.other_kind (decision), open_usd_wallet/case.other_kind (decision), list_my_wallets/case.own_wallets (decision), list_my_wallets/case.no_wallet (decision), list_my_wallets/case.operator_refused (decision), forget_user/case.forgets (decision), list_my_wallets/case.forgotten (decision), forget_user/case.not_enrolled (decision), forget_user/case.only_web_contacts (decision), open_wallet/case.unknown_user (decision), open_eth_wallet/case.unknown_user (decision), open_btc_wallet/case.unknown_user (decision), open_usd_wallet/case.unknown_user (decision), open_wallet/case.unheld (decision), open_wallet/case.revoked (decision): confirmed in the package, from the CR CR_1:open_wallet/case.revoked, CR_1:actor.wallet_operator; CR_1:open_wallet/case.unheld, CR_1:actor.wallet_operator; enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; forget_user/case.forgets, testing.references, forget_user/testing.defaults, forget_user/testing.notation; forget_user/case.not_enrolled, testing.references, forget_user/testing.defaults, forget_user/testing.notation; forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation; list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 2
  answer_digest: 98cdcb238e0f05b176113109575995a4ed91b3ced05dab408501c52131441d50
  designer_said: profile.problem: confirmed in the package, from the CR CR_2:purpose.same_as_before, CR_2:policy.forget, CR_2:scope.change, CR_2:scope.later
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: workflow.enroll_user: confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: a445ca1afa0a302d829d1cb97de4fcfd9ce1262cc066bdf59d57035c297cfa4b
  designer_said: workflow.open_wallet: confirmed in the package, from the CR CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: workflow.list_wallets: confirmed in the package, from the CR CR_1:workflow.list_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 606fb9aff0df2946b1c7fdfba114e9189aea6b18b5b9bdcf88c451d17a472d16
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR CR_1:workflow.open_eth_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 691f4e2f16af5e851b8e066be2db6026d957de79341573172c6a5484df554786
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR CR_1:workflow.open_btc_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 3f9a35a841387f279ae3b6fd47507ae2e528bba0353ef6aa487532e702624c34
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR CR_1:workflow.open_usd_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 945340238bdc4c4a8631e397101f95b0170497647aaa863014f401eafa8a052f
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR CR_1:workflow.list_my_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 295e9bc865cbe8595da1c05d805d26bcddcacbee92a5a443a9eb47383bd382cd
  designer_said: workflow.forget_user: confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: a37b3eebfd26b54110a3e0a039e7ec2436c8ffbfe16fa708526842b4c60984ea
  designer_said: workflow.close_wallets: confirmed in the package, from the CR CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 3951d47a88c966ae07b696f1d63ef62ecb36aee955629621c18d165db0c67010
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision), workflow.close_wallets (decision): confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change; CR_1:workflow.list_my_wallets, CR_1:scope.change; CR_1:workflow.list_wallets, CR_1:scope.change; CR_1:workflow.open_btc_wallet, CR_1:scope.change; CR_1:workflow.open_eth_wallet, CR_1:scope.change; CR_1:workflow.open_usd_wallet, CR_1:scope.change; CR_1:workflow.open_wallet, CR_1:scope.change; CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close; CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: fc61ac2b0525d8d6fca5a1f61dd1289474ab03056f0896f7afe0872732d41726
  designer_said: workflow.enroll_user: confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: a0eb5532c8d46d9aff8b18c5d7031c015682b4203299a42c1a8377a3b5d95030
  designer_said: workflow.open_wallet: confirmed in the package, from the CR CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: b8b8e683dc53729e0d05b80e2e1ea776694847411b0542974d35ea4a57dbf15f
  designer_said: workflow.list_wallets: confirmed in the package, from the CR CR_1:workflow.list_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: db9f9501675d83110aeb9681f2f3201d039df49f2573a1d686085a5ec282d6ee
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR CR_1:workflow.open_eth_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 9a5198704cfac68d9ff7c1b5d80e5ec7f1ded85a9126d2eb2e99534a75887021
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR CR_1:workflow.open_btc_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 131e57a5735d4431f17e0686ef8679df8587665281e06cb6d52eae56ea250190
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR CR_1:workflow.open_usd_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 16217dbe8fb69f9c20f0bbcec1198b51f43dbaed8d72988e4122c7e4cd3b6a8e
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR CR_1:workflow.list_my_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 7c4946e0fc0b58bc6e49031fec6a73dfef818f4bc2fa0e5ad78c8119314a269d
  designer_said: workflow.forget_user: confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: aa991256682868592bd26c7036b104352e2c2d30b3c3144cd33118b6de0db7e4
  designer_said: workflow.close_wallets: confirmed in the package, from the CR CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 08e10a2ac6ac094dc8c653b3cadd33faf3f6391acd16946cb0a1beddc1eedb68
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision), workflow.close_wallets (decision): confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change; CR_1:workflow.list_my_wallets, CR_1:scope.change; CR_1:workflow.list_wallets, CR_1:scope.change; CR_1:workflow.open_btc_wallet, CR_1:scope.change; CR_1:workflow.open_eth_wallet, CR_1:scope.change; CR_1:workflow.open_usd_wallet, CR_1:scope.change; CR_1:workflow.open_wallet, CR_1:scope.change; CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close; CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: workflow.enroll_user: confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 71cf80a666d6a0adfba942a238447c955a7583aed5a34765abc37b17ee8e60db
  designer_said: workflow.open_wallet: confirmed in the package, from the CR CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: workflow.list_wallets: confirmed in the package, from the CR CR_1:workflow.list_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: d56c4317c6598733379ed84f5b22b45c2c5a44a90b0a3f2c483d20276911aa6e
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR CR_1:workflow.open_eth_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: bd34d50f40e61e50f59c366343a5f2025bfe2cac00f2a654118da31504bb98ce
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR CR_1:workflow.open_btc_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: ff3e8422d89b6ecc2fe851132b6a8d3e0b3a7e1dac72f9f35e17e146ed4be0f8
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR CR_1:workflow.open_usd_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: f3b58db31db7faa41e86fc9979c94aba6130cc8b0ddd3b2614d700a86e3b6f74
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR CR_1:workflow.list_my_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 104e77f2b0ebc0d032ad87dcfd706133e433a0b5babe1d20b2cecf7516a577fb
  designer_said: workflow.forget_user: confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: d7f78a54b5d2ddef35b54facd1333feceaf5bbc9a9803ea5c0859d02becf0210
  designer_said: workflow.close_wallets: confirmed in the package, from the CR CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: a99dc8a26598f642c604c0e9900511e653fac7f34bdee05b577964ad3765b4dd
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision), workflow.close_wallets (decision): confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change; CR_1:workflow.list_my_wallets, CR_1:scope.change; CR_1:workflow.list_wallets, CR_1:scope.change; CR_1:workflow.open_btc_wallet, CR_1:scope.change; CR_1:workflow.open_eth_wallet, CR_1:scope.change; CR_1:workflow.open_usd_wallet, CR_1:scope.change; CR_1:workflow.open_wallet, CR_1:scope.change; CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close; CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: workflow.enroll_user: confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 768be55224374cd63bb8ac81a046d4e6a6968e9c07dea6b216ad3c8bdfeb50e9
  designer_said: workflow.open_wallet: confirmed in the package, from the CR CR_1:workflow.open_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: workflow.list_wallets: confirmed in the package, from the CR CR_1:workflow.list_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 1f13102521680d23705440fcfb40b20557de0347a07c728c2a9033a08d22fa93
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR CR_1:workflow.open_eth_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 6a113552202d3ca39b24f1ff36a5aa0db667b37b41ca21aa70089b8db181ab30
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR CR_1:workflow.open_btc_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 544bd12e1130eb98521b23def843141bf247a375d304231d0cf31dd50974fa7b
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR CR_1:workflow.open_usd_wallet, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 0a97546c6334400592e35e3a025f3c9e43d26ddacd563552b951e4bfbf68962c
  designer_said: workflow.list_my_wallets: confirmed in the package, from the CR CR_1:workflow.list_my_wallets, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 9d5bd159d30284017c697aa736b534fadaafbe1b1e0131dec2b445846f560a14
  designer_said: workflow.forget_user: confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 2d5e7e29cb57fb5f4d60c00d10d44693e4246dda51d129337f5f60a080d9b812
  designer_said: workflow.close_wallets: confirmed in the package, from the CR CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: f443ab058bcac6925bc7e0154ed972254ca921058c8508e2a04f308eea8e9c66
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision), workflow.list_my_wallets (decision), workflow.forget_user (decision), workflow.close_wallets (decision): confirmed in the package, from the CR CR_1:workflow.enroll_user, CR_1:scope.change; CR_1:workflow.list_my_wallets, CR_1:scope.change; CR_1:workflow.list_wallets, CR_1:scope.change; CR_1:workflow.open_btc_wallet, CR_1:scope.change; CR_1:workflow.open_eth_wallet, CR_1:scope.change; CR_1:workflow.open_usd_wallet, CR_1:scope.change; CR_1:workflow.open_wallet, CR_1:scope.change; CR_2:workflow.close_wallets, CR_2:close_wallets/input.start, CR_2:close_wallets/user, CR_2:close_wallets/rule.permission, CR_2:close_wallets/step.find_user, CR_2:close_wallets/step.close, CR_2:close_wallets/end.closed, CR_2:close_wallets/end.no_forgotten_user, CR_2:policy.forget, CR_2:transition.close; CR_2:workflow.forget_user, CR_2:forget_user/step.delete, CR_2:forget_user/step.wallets_stay, CR_2:forget_user/step.reply, CR_2:forget_user/end.forgotten, CR_2:forget_user/end.not_enrolled, CR_2:policy.settled, CR_2:transition.forget, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 2c8bab17dce57e53f7c3cebdf3482e70eab07ca2bb615249739904a0a25fb623
  designer_said: event.user_enrolled: confirmed in the package, from the CR enroll_user/step.create, enroll_user/end.enrolled, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: f2cef31e0ec71d1c6f470ffadd7782e04e5528f3cbf438b7c65bbb192147e1d5
  designer_said: event.wallet_opened: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, event.wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 6d715e6c51e63a4d43b362c290a54db2452fac9103934090feeef1d258e16f77
  designer_said: event.wallets_listed: confirmed in the package, from the CR event.wallets_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 77f56e52149f43733f668c7cf8fa87abd36314179bef2474de9b2e5ccd91a58e
  designer_said: event.eth_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.eth_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 3ae328f35a325725654b090b9b7c60ea9b17b29b5006b457c13de5af72d170cd
  designer_said: event.btc_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.btc_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 60df464dc23a5b3ba5339e2ea204278cd570f529481c1a65728c94dbda0f2f1f
  designer_said: event.usd_wallet_opened: confirmed in the package, from the CR purpose.three_kinds, event.usd_wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 5a5c8aeef6ccb696f4f63e3d1517d3a298e7c0004876e60b8d183beb585b9789
  designer_said: event.my_wallets_listed: confirmed in the package, from the CR event.my_wallets_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 550f279b18ae1f8788391210a1484468af04e4f91133ed72403fa660711a47b0
  designer_said: event.settled: confirmed in the package, from the CR CR_2:event.settled, CR_2:policy.settled_event
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 0976cadc477327ba80bcc7fc68d6f846eb5a664cabc627e4830cd94b22187f14
  designer_said: event.wallets_closed: confirmed in the package, from the CR CR_2:event.wallets_closed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 1b53cea8d37690ee8c2006593db6bd37a2f43583942ad2350dac51a137a3e29d
  designer_said: event.user_enrolled (decision), event.wallet_opened (decision), event.wallets_listed (decision), event.eth_wallet_opened (decision), event.btc_wallet_opened (decision), event.usd_wallet_opened (decision), event.my_wallets_listed (decision), event.settled (decision), event.wallets_closed (decision): confirmed in the package, from the CR CR_2:event.settled, CR_2:policy.settled_event; CR_2:event.wallets_closed; enroll_user/step.create, enroll_user/end.enrolled, event.user_enrolled; event.my_wallets_listed; event.wallets_listed; purpose.three_kinds, event.btc_wallet_opened; purpose.three_kinds, event.eth_wallet_opened; purpose.three_kinds, event.usd_wallet_opened; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, event.wallet_opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: enroll_user/case.enrolls: confirmed in the package, from the CR enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 9d3a2fcc969784310cd7a8f6c4f66b04e9d62fd57714cb806ec1886bf9f0ba4c
  designer_said: enroll_user/case.enrolled_once: confirmed in the package, from the CR enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: enroll_user/case.only_web_contacts: confirmed in the package, from the CR enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 664b6f123630d35341df14a04713d389a40877dd0d8bb073f1e8f0f22c5780dd
  designer_said: open_wallet/case.another_wallet: confirmed in the package, from the CR open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 9cf26fa81abd354ee80c45c832148a33b94bb58e70791f4611ce983eb74f4f14
  designer_said: open_wallet/case.only_operator: confirmed in the package, from the CR open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 39d052b1841242418c8c20b252735f19d6da8dd3c84fd45cebca13da1a88411a
  designer_said: list_wallets/case.operator_lists: confirmed in the package, from the CR list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8f7dcec4a6e23c21a41ad60f286144e036951493d47a75a8f341327f8d5ce48a
  designer_said: list_wallets/case.only_operator: confirmed in the package, from the CR list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: edc2a8af1421f4dd6d05a6b18623e644f06ab5b1af973c79ad3cbc34c8886d8b
  designer_said: open_wallet/case.unknown_kind: confirmed in the package, from the CR open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: da381e14307dab12c6df7def5eb9a40c75f43df7ff5221a13c857c30cae78779
  designer_said: open_eth_wallet/case.opens: confirmed in the package, from the CR open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1dfbc57f6456a2224f3431b4cb0af5e6bda7c76f2740d4794272489e7c549d5f
  designer_said: open_btc_wallet/case.opens: confirmed in the package, from the CR open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fae443b8bb5c0d1e9fc147a5f04f2712a6dbf867c83f9394b7bd112d21942cab
  designer_said: open_usd_wallet/case.opens: confirmed in the package, from the CR open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a3c07fe73dc63bb66030a0eec1b25ed3d96d627ce8656ae9432b551696a39984
  designer_said: open_eth_wallet/case.only_operator: confirmed in the package, from the CR open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: ae4140394d2eeb0babf945b073dca5a0bbf8c0c1f2a2c076815389e6fd48b105
  designer_said: open_btc_wallet/case.only_operator: confirmed in the package, from the CR open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 826f6142dd5c1e9f7ccba4e3d3e077b2d80c6c1069aeb1ce92ee0f598306ac4a
  designer_said: open_usd_wallet/case.only_operator: confirmed in the package, from the CR open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8b839d4c3138c95347bbe2541009a540d8bb83da5610798a59621eb27273d3f1
  designer_said: open_eth_wallet/case.other_kind: confirmed in the package, from the CR open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c08db0151415492c8ee8c11a7a7c33f068dfec730cd46f6c2ec6afd4a3a4bfb3
  designer_said: open_btc_wallet/case.other_kind: confirmed in the package, from the CR open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a1c0ca0dd7746acb227a16ad59bcab20f5cd21f0239b24dd1b587e62f422fd59
  designer_said: open_usd_wallet/case.other_kind: confirmed in the package, from the CR open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: dd8b9e7f3bc9f10561fdbe9285b756af86d547eb8860cd85e411519acdcf148b
  designer_said: list_my_wallets/case.own_wallets: confirmed in the package, from the CR list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1af79744431684c9a3ea47e32ec85f30c1d65417c90bb1196140b87778bce14d
  designer_said: list_my_wallets/case.no_wallet: confirmed in the package, from the CR list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 31be67a280f0336e76d1088d4a804c07e436bd15c4ff907e1b0e72ee2eb759bb
  designer_said: list_my_wallets/case.operator_refused: confirmed in the package, from the CR list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 76d5acd2e6240ca978d4b8cea806bb7af7ba1d560cbb301189510e51fe7d3c29
  designer_said: forget_user/case.forgets: confirmed in the package, from the CR CR_2:forget_user/case.forgets
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: df61df6c376e7f5a2f5a3265b2a02278b87716febbe502c16b8358e2433d94a3
  designer_said: list_my_wallets/case.forgotten: confirmed in the package, from the CR list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: babfff2440ab1de157c3c5bff678d0c8c48dc4724c88f6e78f75936a9bab9c2c
  designer_said: forget_user/case.not_enrolled: confirmed in the package, from the CR CR_2:forget_user/case.not_enrolled, CR_2:policy.settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 0e2875649a3e9a167150db330236cb416d733dc34af16240353b0af9b8e5c613
  designer_said: forget_user/case.only_web_contacts: confirmed in the package, from the CR forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 64671f568f23796cab19b850b79a2b754a023c413ee0cd903aee3ee36ab2ee5b
  designer_said: open_wallet/case.unknown_user: confirmed in the package, from the CR open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d86c1c2b581fe78b0499cf29239bfedc0bea42e03f032c423944c4d10aa95fec
  designer_said: open_eth_wallet/case.unknown_user: confirmed in the package, from the CR open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d7312306bdce88bc60b2894562032e4e514788078675860ab77eed28ea5e69af
  designer_said: open_btc_wallet/case.unknown_user: confirmed in the package, from the CR open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 98f577c15096c819eb055373e650ef8f1b1e13acaab54735bd9968eff8150fae
  designer_said: open_usd_wallet/case.unknown_user: confirmed in the package, from the CR open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a569980794b764d60188a3ee245b577238cf1ce309e5a21660230bb27f579d15
  designer_said: open_wallet/case.unheld: confirmed in the package, from the CR CR_1:open_wallet/case.unheld, CR_1:actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: cfd063030d612181a2d4d5e0ee4a68b94b3e1298a2c0f25b2fa186c7a6198498
  designer_said: open_wallet/case.revoked: confirmed in the package, from the CR CR_1:open_wallet/case.revoked, CR_1:actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1ad4856657d72a745f9624848274f06dff879521d505d66a6d4258fc400ac68b
  designer_said: close_wallets/case.none_left: confirmed in the package, from the CR CR_2:close_wallets/case.none_left, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5e7ee02c32c8ef7145b69ac799f3ba5737a66e1e146f98734f8ed0738b84f2bf
  designer_said: close_wallets/case.still_active: confirmed in the package, from the CR CR_2:close_wallets/case.still_active, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d9b50656f9f7960d0b723916bb87ab47513326806a518042944c0f5eed980a9b
  designer_said: close_wallets/case.only_operator: confirmed in the package, from the CR CR_2:close_wallets/case.only_operator, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 403f8f3b411dfd2130d1024abe30ece3c57f8eb814ccfb1b4b5d648195cab22d
  designer_said: close_wallets/case.none_opens_after: confirmed in the package, from the CR CR_2:close_wallets/case.none_opens_after, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation, CR_2:policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1d2a0c2c91e29906a578b216d6e7a8237792863774ccae2091d05fd05e70f081
  designer_said: enroll_user/case.enrolls (decision), enroll_user/case.enrolled_once (decision), enroll_user/case.only_web_contacts (decision), open_wallet/case.another_wallet (decision), open_wallet/case.only_operator (decision), list_wallets/case.operator_lists (decision), list_wallets/case.only_operator (decision), open_wallet/case.unknown_kind (decision), open_eth_wallet/case.opens (decision), open_btc_wallet/case.opens (decision), open_usd_wallet/case.opens (decision), open_eth_wallet/case.only_operator (decision), open_btc_wallet/case.only_operator (decision), open_usd_wallet/case.only_operator (decision), open_eth_wallet/case.other_kind (decision), open_btc_wallet/case.other_kind (decision), open_usd_wallet/case.other_kind (decision), list_my_wallets/case.own_wallets (decision), list_my_wallets/case.no_wallet (decision), list_my_wallets/case.operator_refused (decision), forget_user/case.forgets (decision), list_my_wallets/case.forgotten (decision), forget_user/case.not_enrolled (decision), forget_user/case.only_web_contacts (decision), open_wallet/case.unknown_user (decision), open_eth_wallet/case.unknown_user (decision), open_btc_wallet/case.unknown_user (decision), open_usd_wallet/case.unknown_user (decision), open_wallet/case.unheld (decision), open_wallet/case.revoked (decision), close_wallets/case.none_left (decision), close_wallets/case.still_active (decision), close_wallets/case.only_operator (decision), close_wallets/case.none_opens_after (decision): confirmed in the package, from the CR CR_1:open_wallet/case.revoked, CR_1:actor.wallet_operator; CR_1:open_wallet/case.unheld, CR_1:actor.wallet_operator; CR_2:close_wallets/case.none_left, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation; CR_2:close_wallets/case.none_opens_after, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation, CR_2:policy.forget; CR_2:close_wallets/case.only_operator, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation; CR_2:close_wallets/case.still_active, CR_2:close_wallets/testing.defaults, CR_2:close_wallets/testing.notation; CR_2:forget_user/case.forgets; CR_2:forget_user/case.not_enrolled, CR_2:policy.settled; enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; forget_user/case.only_web_contacts, testing.references, forget_user/testing.defaults, forget_user/testing.notation; list_my_wallets/case.forgotten, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.no_wallet, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.operator_refused, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_my_wallets/case.own_wallets, testing.references, list_my_wallets/testing.defaults, list_my_wallets/testing.notation; list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.unknown_user, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.unknown_user, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.unknown_user, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_user, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: e52821e7837b8168d074f2c250817de8636a7af5ed09dc8a0e034ddb2f5d7e4b
  designer_said: listener.enroll_request: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 4a0f2d766b64c7fefdfc7d74fa932c1a1ccac1908ff6679cbd0d7494cae48651
  designer_said: listener.forget_request: confirmed in the package, from the CR workflow.forget_user, forget_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: d1d07d5e3dc68d060f5662a129a4ce103b8400a956eb18a23bdcb8a1bf0d8304
  designer_said: listener.open_eth: confirmed in the package, from the CR purpose.three_kinds, open_eth_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 5edfb8a6172f84aa680f0dfca49bf513d0723cb0faec33a074e71f702c9e663c
  designer_said: listener.open_btc: confirmed in the package, from the CR purpose.three_kinds, open_btc_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 4c7be8ced0b7eb1f5e3adf6fc1b1fc381c2f6a2a4bfe8df958ae8f96656baa76
  designer_said: listener.open_usd: confirmed in the package, from the CR purpose.three_kinds, open_usd_wallet/input.start, event.user_enrolled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: bf81f5ed615460acb701827de15a05b0735b4ee0c4abb6fdfdb2d7b6cdb6c1b5
  designer_said: listener.close_wallets: confirmed in the package, from the CR CR_2:close_wallets/input.start, CR_2:event.settled, CR_2:policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 5df969cf9414b1f79115fa71e639005232c8c35d1a9b05ace513444b6708de89
  designer_said: listener.enroll_request (decision), listener.forget_request (decision), listener.open_eth (decision), listener.open_btc (decision), listener.open_usd (decision), listener.close_wallets (decision): confirmed in the package, from the CR CR_2:close_wallets/input.start, CR_2:event.settled, CR_2:policy.forget; enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled; purpose.three_kinds, open_btc_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_eth_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_usd_wallet/input.start, event.user_enrolled; workflow.forget_user, forget_user/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 9b30335cbf67c1e5057d83877885e58fadcd543c28b731ee913ebcc8c6abb3cf
  designer_said: lifecycle.user (decision), record.user (decision): confirmed in the package, from the CR CR_2:record.user.contact_reference, CR_2:transition.forget, CR_2:policy.forget; CR_2:record.user.stage, CR_2:record.user.contact_reference, CR_2:policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: a89f44ea02bfdd9251380da41f1033a55e00aade2a5902972ea4cac0bdfeea3c
  designer_said: lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR CR_2:record.wallet.stage, CR_2:policy.forget; CR_2:record.wallet.stage, CR_2:transition.close, CR_2:term.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 9ea4a420a87f1d1010c661126bbd82de0d7ff3e7445bb9f79bfd064afd94b7a0
  designer_said: lifecycle.user (decision), record.user (decision), lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR CR_2:record.user.contact_reference, CR_2:transition.forget, CR_2:policy.forget; CR_2:record.user.stage, CR_2:record.user.contact_reference, CR_2:policy.forget; CR_2:record.wallet.stage, CR_2:policy.forget; CR_2:record.wallet.stage, CR_2:transition.close, CR_2:term.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 5f92462b0f2d556634dd85ad3dbfb8887413b50b4e9bf6b50893cec61746d3bb
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_2:workflow.close_wallets
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 51d893cfda8aaf6ab04e3614f91cf86004adbbd81a9c3c315587868b794278a1
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_2:workflow.close_wallets
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: b8d054f50c846699b9ed0420b256aaad7cc2b3a472ce0db8ca8562b177039c55
  designer_said: service.enroll: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled, actor.web_contacts, actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: f2adb647d982a9dad206127d85250555572597aef610ffccca6ff82d214a11b2
  designer_said: service.forget: confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.reply, CR_2:policy.settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: 7af4afafd4378e58e27d09e6357cc9952cfbc2d47e8632901bb40e01a8b5baaf
  designer_said: service.enroll (decision), service.forget (decision): confirmed in the package, from the CR CR_2:workflow.forget_user, CR_2:forget_user/step.reply, CR_2:policy.settled; enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled, actor.web_contacts, actor.wallet_operator
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 86ed7e363e97d29778671f0be53ce5c3f052ab4d21cc8829359f1bc0d1517017
  designer_said: term.contact_reference: confirmed in the package, from the CR term.contact_reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: e0d7641f62b598c952ffcb90c3b304d589e5014af6616073389446f67e7b743f
  designer_said: term.user: confirmed in the package, from the CR term.user
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: dde138727b8c21216d2c8de73ec9d1a557b14000f272b96c3c7caddcb9badae6
  designer_said: term.user_id: confirmed in the package, from the CR term.user_id
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: fba3d995644fadbe1818f481c5f7d38c6c6bf739b6d54bb412ff19888303a5cd
  designer_said: term.enroll: confirmed in the package, from the CR term.enroll
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 748f1769de29e49ff12e9d53812fb31fdaefa1449d8b087bc3c25d6c4f784516
  designer_said: term.wallet: confirmed in the package, from the CR term.wallet
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: f73873112e759a12cd81209542db787675bcca80005304271c1f2cfecab7c7c8
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: ab7d770808e6339975718a9dd00c2afacca30ffe5bc37674a02771d66f2e0646
  designer_said: term.forget: confirmed in the package, from the CR CR_2:term.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 381a6fe76985099ce325f7e227d4e8736b66ec80cb460a38b406c36808e82471
  designer_said: term.kind: confirmed in the package, from the CR record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, term.kind
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: 6396a3001942d355fbb20960fd111e9b540e9f92a5059c74decf34f52f1bb0f8
  designer_said: term.close: confirmed in the package, from the CR CR_2:term.close
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 2
  answer_digest: cc6018de6a19dc511859157f3cb6381289bdb89afd85e1b76b60c1b85694b48b
  designer_said: term.contact_reference (decision), term.user (decision), term.user_id (decision), term.enroll (decision), term.wallet (decision), term.wallet_address (decision), term.forget (decision), term.kind (decision), term.close (decision): confirmed in the package, from the CR CR_2:term.close; CR_2:term.forget; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, term.kind; term.contact_reference; term.enroll; term.user; term.user_id; term.wallet; term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
