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
  answer_digest: 1bc5555eba0b4af5662d591d0b42877d68c9553637f50aa914b7d175b424dcef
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
  answer_digest: 582b455232f5d0ba5a258c6d941c7fc1a413bf47b50f681e65d6cd8a78baee0f
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened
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
  answer_digest: d4b95a6d466a0228cd870075b7cc3a03bc2a5a07bc6354b92a2eef62dac942f9
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a79172fe8ca11652fb705a2f177b17aa20211a743953306c5d50e7d017873ea4
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 1fd2a038544388e7dcafa63d1696b2ce09bd71434da13ddc0381df8ac0854ced
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: bfdf6cde6b2ff4c1a239e31073d1ae0dee92acac094591c44a96428304259b73
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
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
  answer_digest: c0ace379909d63196b0735913a88f66f6025f91a72f1d89c9926db01ba8437a2
  designer_said: actor.web_contacts (decision), actor.wallet_operator (decision): confirmed in the package, from the CR actor.wallet_operator, actor.web_contacts, enroll_user/input.start; actor.web_contacts, actor.wallet_operator, enroll_user/input.start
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
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened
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
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 973edbbd94d8abb1c8fd4a629b92353865883a0797287f221b4fb524c954ee58
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: af5cf4dd65f469048a96a79ccd6c0b6ddcf4ba2c34039ba79573da50e4f497d4
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 04da8397178359ea228fd40e4a29202f0af326ac306d27abf9d23523faba02be
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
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
  answer_digest: 39cc557743e0a204cb71af8392c2b036e79aa590228af7e0155ee5e5507ae40f
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened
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
  answer_digest: a572bb732a222d268b4890cb058e886363e7e156cb3fd7b597efdadbd3fa3f70
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 170a7d436d07feffa8ad6299e8dd1ceccf1e972e6a6424ccb9142ca342affc71
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d5beda2cb27354d7bdf3997117bdaef8f8c949820529a3f7eb192ec2a76c5702
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 281757f366091e804e5560ee437d959511594363356c8d79ea32ceed19e84c25
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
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
  answer_digest: 4560df78e1785df6490004e8a644e97fa2062e06cf49adfd4d293293a4ecbc3f
  designer_said: profile.federations: confirmed in the package, from the CR scope.authority, scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: a276a313004d49e2289776ee04f2ee59a652f17a9382ff984608b1d9a20bc782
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
  answer_digest: 0fe2349a26a8030130a6cbd28ad839d447586066e629b80d89ba13088621e2f4
  designer_said: workflow.open_wallet: confirmed in the package, from the CR purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened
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
  answer_digest: 109e32c5d0299ae54421454dece0b15ae4002b1c9594292bc5b9e741b24a6470
  designer_said: workflow.open_eth_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d65106cedc440ce46123b4e3f5a318b1a576d0a7f5fcdca7b53d5875f3ca7842
  designer_said: workflow.open_btc_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 42d07039c3b737a5196c5ac17a2e0e564666de23a1b711457b4f3b04bf558ca7
  designer_said: workflow.open_usd_wallet: confirmed in the package, from the CR purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: a5d69325d88fc92a25f52f4f58d1f7234faa60568832e073b2805a1fc2dd1a31
  designer_said: workflow.enroll_user (decision), workflow.open_wallet (decision), workflow.list_wallets (decision), workflow.open_eth_wallet (decision), workflow.open_btc_wallet (decision), workflow.open_usd_wallet (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/rule.already_enrolled, enroll_user/step.create, enroll_user/end.enrolled, policy.no_authority_from_ids, policy.exact, policy.one_user, policy.retries, workflow.enroll_user, event.user_enrolled, enroll_user/rule.permission; list_wallets/input.start, list_wallets/step.list, policy.no_authority_from_ids, setting.list_size, workflow.list_wallets, event.wallets_listed, list_wallets/user, list_wallets/rule.permission, list_wallets/end.listed; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, policy.no_authority_from_ids, privacy.reference_in_identity, workflow.open_wallet, event.wallet_opened, open_wallet/user, open_wallet/kind, open_wallet/rule.permission, open_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_btc_wallet, policy.no_authority_from_ids, open_btc_wallet/input.start, open_btc_wallet/user, open_btc_wallet/kind, open_btc_wallet/rule.permission, open_btc_wallet/rule.only_btc, open_btc_wallet/step.open, open_btc_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_eth_wallet, policy.no_authority_from_ids, open_eth_wallet/input.start, open_eth_wallet/user, open_eth_wallet/kind, open_eth_wallet/rule.permission, open_eth_wallet/rule.only_eth, open_eth_wallet/step.open, open_eth_wallet/end.opened; purpose.three_kinds, record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, workflow.open_usd_wallet, policy.no_authority_from_ids, open_usd_wallet/input.start, open_usd_wallet/user, open_usd_wallet/kind, open_usd_wallet/rule.permission, open_usd_wallet/rule.only_usd, open_usd_wallet/step.open, open_usd_wallet/end.opened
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
  answer_digest: 3fe4ffa139bbd926abef0ae82cb06d4ce63535b5cda61818c532a54691e4c419
  designer_said: event.user_enrolled (decision), event.wallet_opened (decision), event.wallets_listed (decision), event.eth_wallet_opened (decision), event.btc_wallet_opened (decision), event.usd_wallet_opened (decision): confirmed in the package, from the CR enroll_user/step.create, enroll_user/end.enrolled, event.user_enrolled; event.wallets_listed; purpose.three_kinds, event.btc_wallet_opened; purpose.three_kinds, event.eth_wallet_opened; purpose.three_kinds, event.usd_wallet_opened; purpose.three_kinds, open_wallet/input.start, open_wallet/step.open, open_wallet/rule.valid_kind, event.wallet_opened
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
  answer_digest: 64b1b73771a60b944a5754c317331382e8c83eef70ee1d0e45ad68e08ecc0220
  designer_said: enroll_user/case.enrolls (decision), enroll_user/case.enrolled_once (decision), enroll_user/case.only_web_contacts (decision), open_wallet/case.another_wallet (decision), open_wallet/case.only_operator (decision), list_wallets/case.operator_lists (decision), list_wallets/case.only_operator (decision), open_wallet/case.unknown_kind (decision), open_eth_wallet/case.opens (decision), open_btc_wallet/case.opens (decision), open_usd_wallet/case.opens (decision), open_eth_wallet/case.only_operator (decision), open_btc_wallet/case.only_operator (decision), open_usd_wallet/case.only_operator (decision), open_eth_wallet/case.other_kind (decision), open_btc_wallet/case.other_kind (decision), open_usd_wallet/case.other_kind (decision): confirmed in the package, from the CR enroll_user/case.enrolled_once, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.enrolls, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; enroll_user/case.only_web_contacts, testing.references, enroll_user/testing.defaults, enroll_user/testing.notation; list_wallets/case.only_operator, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; list_wallets/case.operator_lists, testing.references, list_wallets/testing.defaults, list_wallets/testing.notation; open_btc_wallet/case.only_operator, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.opens, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_btc_wallet/case.other_kind, testing.references, open_btc_wallet/testing.defaults, open_btc_wallet/testing.notation; open_eth_wallet/case.only_operator, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.opens, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_eth_wallet/case.other_kind, testing.references, open_eth_wallet/testing.defaults, open_eth_wallet/testing.notation; open_usd_wallet/case.only_operator, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.opens, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_usd_wallet/case.other_kind, testing.references, open_usd_wallet/testing.defaults, open_usd_wallet/testing.notation; open_wallet/case.another_wallet, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.only_operator, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation; open_wallet/case.unknown_kind, testing.references, open_wallet/testing.defaults, open_wallet/testing.notation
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
  answer_digest: c56a9bdcd4842063e9cf5a26d5469c137e14bfd8cc0e55b0ab3b59a2965e3959
  designer_said: listener.enroll_request (decision), listener.open_eth (decision), listener.open_btc (decision), listener.open_usd (decision): confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled; purpose.three_kinds, open_btc_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_eth_wallet/input.start, event.user_enrolled; purpose.three_kinds, open_usd_wallet/input.start, event.user_enrolled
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
  answer_digest: d189bdf708270c5269e36c49893cf8121ffd55f2af44f0d73201b85dc148abc2
  designer_said: lifecycle.user (decision), record.user (decision): confirmed in the package, from the CR record.user.contact_reference, transition.enroll; record.user.user_id, record.user.stage, record.user.contact_reference, policy.no_other_tie, purpose.user_id, privacy.reference_in_identity, policy.one_user, policy.keyed_addresses
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: dd8f8c6bd74492a66f154bc549efc56574f8b2a985cde6f226aa77892b593273
  designer_said: lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, policy.keyed_addresses; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, transition.open, transition.open_eth, transition.open_btc, transition.open_usd
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 5111d181643fdd4dc654fca52dcb14b42e3a9ae391b1f19ed229070b0691cf5e
  designer_said: lifecycle.user (decision), record.user (decision), lifecycle.wallet (decision), record.wallet (decision): confirmed in the package, from the CR record.user.contact_reference, transition.enroll; record.user.user_id, record.user.stage, record.user.contact_reference, policy.no_other_tie, purpose.user_id, privacy.reference_in_identity, policy.one_user, policy.keyed_addresses; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, purpose.three_kinds, policy.keyed_addresses; record.wallet.wallet_address, record.wallet.user, record.wallet.kind, record.wallet.stage, transition.open, transition.open_eth, transition.open_btc, transition.open_usd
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
  answer_digest: 4724f0f880880cd81efe2003cd278aacc70a2874c418cc41d2f9ea7b5109a375
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.retries
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 1d4df9f91ab67f9726a89b7f5326e25ce4fb184905a0daa588755aae035ab404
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
  answer_digest: 9e51f631e45bc5ce5b0e730e95deea462b3564a8cf329f457d0aef5379bc5b81
  designer_said: service.enroll: confirmed in the package, from the CR enroll_user/input.start, enroll_user/contact_reference, enroll_user/step.create, enroll_user/end.enrolled, actor.web_contacts, actor.wallet_operator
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
```
