# DOMAIN_DECISIONS_WEB_SHOP

identity: `web_shop::DOMAIN_DECISIONS_WEB_SHOP` · ledger `web_shop::DOMAIN_LEDGER_WEB_SHOP`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 2938997ac73b3644b266134e81db67ebccf429aef0d521c82add850b367e046b
  designer_said: profile.domain: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 1ac9a52cbe8d844948dbd02eecb815893bba2f1d5b19259cdc3564ded19269b5
  designer_said: profile.problem: confirmed in the package, from the CR purpose.shop, purpose.wait_for_payment, purpose.one_unit, purpose.wallet_customers, scope.later, scope.more_orders, scope.pick_first, scope.owner, policy.one_live_order, policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 4239396fc60450149a20fb742c296613bc2603325d0b6a0b95de5fb5123c1324
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7956209832983e8014b2e2237a9ea3ed395a926967c1a65464d42772e7a756c0
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7e80081a09d90bae6d20cfa3336cf407222b061cb4d9d293c466861cb578a328
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 260a6d46598d3abbdbc9088f0755f4346fadcf0d686810bd401bc7fbfae1d5e2
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: db54aa2f852391f3d535326a50f15ef59504a8b6fa0e5d170656a473309d1bee
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: ae13bacf8dabc63eeb083580ac832a3d98048036cbe0f77349cbd5b7bf95ecf9
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 81f15f022dea55426ee26f2adc7b72a604ca193c5289f30d96e913f262aad814
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 83f3f027e5bdaca4e2bf61f0ead31edeeb69fa21b0aad4b4de06bef24ca5fc87
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7b02b4af97a6e206a5dcc802db31fb336dd5f06953dfcfb994b5ca16e1e83e9b
  designer_said: workflow.join_shop: confirmed in the package, from the CR workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 528e66b0322c070db66e273b99512a9f590a2dfc16aae52b746d7ab27682cd83
  designer_said: workflow.expire_order: confirmed in the package, from the CR workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d376f3c0ebc9bfc94444e44a94d7fbd530f59e9a3bf1741557d47f3003ae2897
  designer_said: workflow.list_orders: confirmed in the package, from the CR workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 46e06fc5107a69263555c3597ba7c3348fc84a9fa40a3d881e0e343826c85dae
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 21ccab72532d26bd9edb7e7f20d19d7c0105f9cbed1ba337f97828881e2c620b
  designer_said: workflow.forget_customer: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 6d0452f8469fb868162611ae7b9846b7fae3407f0373e026bfd70983534ca820
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles; policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order; policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles; policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles; policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles; policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles; workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order; workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget; workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles; workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles; workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 210f6731ddcb0e5a830d3914062de01e56d418f24b0ada45e1302324547d5119
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 389e22122c6d7465b06a9d80a9f88b6d54909d153438684e8bc5147442e7cb4a
  designer_said: profile.platform_support: confirmed in the package, from the CR privacy.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: ba2f27caee0c6839350fc791b7b354b5b9c215745cde434c4a2f6f98f3a14fc5
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail, workflow.list_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 6882f7822912a478f5bcba3e9581faba10a7c08999a401cf3a4b15ada0823fd8
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail, workflow.list_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: 2aaf761285a47a51102a5fa64f686964eef4c91a782478ceada7ec866d308e8c
  designer_said: profile.owner: confirmed in the package, from the CR scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: d92754768fad6ff9b9f6c94c90633f9d93af822847926ab9609996773de6b1b4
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
  answer_digest: bc3e4b9cdbe1953f621a9aef65487949672a80c17b7d5d5cf30dd13ce921e2fc
  designer_said: actor.shopkeeper: confirmed in the package, from the CR actor.shopkeeper, policy.roles, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: a86614387f6e541a13b89c25c395d7a2c2f8964d5048306f295a3635452afe3f
  designer_said: actor.shopper: confirmed in the package, from the CR actor.shopper, policy.roles, term.shopper, policy.sign_in, policy.trust_web_contacts
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: f7fa49f52b4309c4090d9691ef3371e67f3b01eace60e66d1c2f80d4bfa220b2
  designer_said: actor.warehouse: confirmed in the package, from the CR actor.warehouse, policy.roles, policy.sign_in, policy.trust_sign_in
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: be35ab4008fadcfb2d289d255a954f8eb9bb530341b556236f26222c68b17f0a
  designer_said: actor.web_contacts: confirmed in the package, from the CR actor.web_contacts, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 69b76d6299627d3b26adf650f0ba2a3c029fbdadb6b36e3a4fac449deb0f5be9
  designer_said: actor.shopkeeper (decision), actor.shopper (decision), actor.warehouse (decision), actor.web_contacts (decision): confirmed in the package, from the CR actor.shopkeeper, policy.roles, policy.sign_in, policy.trust_sign_in; actor.shopper, policy.roles, term.shopper, policy.sign_in, policy.trust_web_contacts; actor.warehouse, policy.roles, policy.sign_in, policy.trust_sign_in; actor.web_contacts, policy.members, policy.trust_members
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8d0adeab7475be0f53fcfef9604db9c526d3ed65a04206e5eda17d642472eda8
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0254a6a19304c9b16adb930ed2057e1368e312de22e997a519f821fabd06c7ff
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 51de8fb73bf93f6bff950bc7c8d212dbb57c474f0484183f4aafac3256ca55d0
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 74b340bf6744401f5b7986b10ac69b6a9b1a3f091cfea7558a59b5b6ad380c5f
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 89de03e34f654c43460c5a90a160f33937a324fcc9aeb26bbe4dcbe5b9732cae
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: a9941997bcc5d223bda784ff96f80d86461f38ce7eded8005ccebc850d72d807
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 29ef1108d8f0ce4edb77638dc41c48be645966be05636f770138dc5c41b8af11
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 42d4d979806b65e3699c7aabc8f06d7077ff1d5b96f8c32e31075a4431f67974
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 98dc9df169a0612c6bc249965722d27406bf5d6c7a16838c1023ab9dbd73fa0a
  designer_said: workflow.join_shop: confirmed in the package, from the CR workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7785bd75e306ee5c9128660db2fad303d24d4fd18e6cc836f038fdaf8cdf660f
  designer_said: workflow.expire_order: confirmed in the package, from the CR workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 58b091d2721ab738295c33fd452bbcb881d411686a76150531b6d9037003465f
  designer_said: workflow.list_orders: confirmed in the package, from the CR workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: a12f7d0eb00eda8509a4e7721f5580758773a894ed320bf2d07721c9af71a4fc
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: f41edbe384c25a7c771df5bc317f457916ddfd71e0336eab6a35b593c031e3a4
  designer_said: workflow.forget_customer: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 3fc38162162c400b8cf23749314ac9cbe9e90d23b5e3dfceaa12583e7fb66cd8
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles; policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order; policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles; policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles; policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles; policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles; workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order; workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget; workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles; workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles; workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 96041112e1a4cf533feaf3fc3b91019e076d227e519f2488b5c3170828130e99
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 5b13336810600a83c3229884c50fa95ad0d45f4035087b27ee56155966498d89
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8ad4a468c0e952fc62358db60482d30d77a117c6b19c0cfaf816d4e836a8b519
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 084b72b97f7fb43d57d10eccab5498e34f80b1ac8ec23fa4e525021e5ff94a3d
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 6e92b66fe1e531d8b288a25c63a93cea6bd729f3d8119277a298abdd3378a20c
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 01abde975e0da38c429c5ce02bbf32855542913ca5de44592e44e10b283136d1
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 4a08f27fd3bc22973c04982c7a526fdd7220585dbfdebe3f344ec5403d9ae1ec
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 1555999dfe432d0e8b09eb645ad675ab7e5d149e98d146acb2db713411799384
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 435f34d9f95d3a3d11cd116062b6be0a3541fe298b04eb79135729bf8d1be3ad
  designer_said: workflow.join_shop: confirmed in the package, from the CR workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 646c9652594ad1f4ba5040ca8d98d0c1bedd8df4e387ab6508c558d77942dd24
  designer_said: workflow.expire_order: confirmed in the package, from the CR workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d994fba2bebb11a6152033584eb7083262d8844f20a1fcf0d47b4371e60ea17c
  designer_said: workflow.list_orders: confirmed in the package, from the CR workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 7e4fd79ee36d6ed08b3813b78c8769dc60c5279cd29a0863949c699f6cb193fc
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 0d79cf76fb0286c7cbd219093a8b71a56e60043488ff193e0409025419165bae
  designer_said: workflow.forget_customer: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8b19dc5f0483f06e80e87b7a26d27524da183238a299256be799c1da4aa33348
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles; policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order; policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles; policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles; policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles; policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles; workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order; workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget; workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles; workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles; workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: cb3b528afba9596d24c249b1afe52377889c1cb9551a1646ee988bf64fd0736c
  designer_said: subdomain.shop: confirmed in the package, from the CR record.item.title, record.item.price, record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, scope.subdomain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 378d7346b625447558882c2e1d4d67f4089ff11f21453205e3d58c05eaf4d014
  designer_said: subdomain.shop: confirmed in the package, from the CR record.item.title, record.item.price, record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, scope.subdomain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 258684f86893161e183312597d2db75f01d2da2cdb1a1bf44634282e1a9e3694
  designer_said: profile.federations: confirmed in the package, from the CR scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 8d315bee32a0b9dea9b118eb7a6a58e216bdfcd874a7beacc4d88c69ba2c334b
  designer_said: profile.federations: confirmed in the package, from the CR scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 0
  answer_digest: c55efbf51ef21c2a4b635f1132e6cfc9e950a60f21cdca722c77454e677df34e
  designer_said: separation.shop_and_warehouse: confirmed in the package, from the CR policy.roles_apart
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 0
  answer_digest: add0e1c28877607d2a1a0836fb28c34f662303bb282f846c03ae34607a721c3e
  designer_said: separation.own_orders: confirmed in the package, from the CR policy.own_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-9
  cr: 0
  answer_digest: d5dd6cc0ec1951d75a958bb78738bed6492b643e705806e8217543612f03f01f
  designer_said: separation.shop_and_warehouse (decision), separation.own_orders (decision): confirmed in the package, from the CR policy.own_record; policy.roles_apart
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 522d1b7a4250ad3f1cbfb5cb6e2c2b820a24081d81245690ba43913d5b3eafee
  designer_said: disclosure.joined_already: confirmed in the package, from the CR privacy.joined_already
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-10
  cr: 0
  answer_digest: 16be17e7fb12ad596dfb7575bc0f6c9fb05644d6f02e29d887bde25115f1a7f9
  designer_said: disclosure.joined_already: confirmed in the package, from the CR privacy.joined_already
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 565f5594d1b9a78d3467e7afa739d549c127585f9ae963ede6f933dff25e1f61
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d97f20adc624364078767d6205697d7ec6bef9a96bc7161a7bed03c1a41dbfdb
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 651d26f7b8fd72be98ed35b39eff3d24724e4eea27d5131866913f3e194dd600
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 53b5de5b29a16cf3ad3640454e58c800bf24bac00a42582e484930ea3c456545
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: f56c5e3fb899d6f6b4953b2db401c34e72d2e37cbbee802ada74a292ebe6b2c5
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d15cfa236811127ab5a3ccc6d99e724aa3e62e8db65f8bf56dfa150753758a1b
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 582dd796937b6fc77b6d6b409d47ab38e35851138cbceb5cf5e1a339941244f7
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ead9c8892f3065fd9258939e803f00f2586bc47e635a9db72b29de66c8e8c06b
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 54e15eea53d7232a869996870431a88b8cd6f6fbd3902b0d2138a0f7b2c62eb3
  designer_said: workflow.join_shop: confirmed in the package, from the CR workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 9eb38213e7c024bba3d1d2b1b62af419ab92757cb139256bf9038f9d420c3840
  designer_said: workflow.expire_order: confirmed in the package, from the CR workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: abc5e9d9369456abf052ee0ffce2e0b6446169db96fc11437050e251a43dced8
  designer_said: workflow.list_orders: confirmed in the package, from the CR workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: caa5006f6b7dd4c0ca9b666cba5ebb87711ec39cd2a718d3f7c45b5a38fcb527
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 1b290ea01e022174d673b71b3ee36caa5e4a73d8ac083261375fa58f06c34cdf
  designer_said: workflow.forget_customer: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: c12b55a524739b068530d255d7b83bee567d82c117ea3bf4556174c6f5af061e
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list, policy.roles; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve, policy.roles; policy.check_order, policy.unit_stages, cancel_order/rule.permission, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/order, cancel_order/step.keep, cancel_order/end.unknown, cancel_order/end.not_awaiting, policy.own_orders, transition.cancel, policy.roles, policy.one_live_order; policy.check_order, policy.unit_stages, pay_order/rule.permission, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay, pay_order/order, pay_order/end.unknown, pay_order/end.not_awaiting, policy.own_orders, transition.pay, policy.roles; policy.check_order, policy.unit_stages, pick_order/rule.permission, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick, pick_order/order, pick_order/end.unknown, pick_order/end.not_paid, transition.pick, policy.roles; policy.check_order, policy.unit_stages, place_order/unit, place_order/rule.permission, workflow.place_order, place_order/input.start, place_order/step.create, place_order/end.placed, place_order/end.not_stocked, place_order/end.already_ordered, policy.own_orders, transition.order, policy.roles; policy.check_order, policy.unit_stages, ship_order/rule.permission, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship, ship_order/order, ship_order/end.unknown, ship_order/end.not_picked, transition.ship, policy.roles; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show, policy.unit_stages, policy.roles; workflow.expire_order, expire_order/input.start, expire_order/order, expire_order/rule.permission, expire_order/step.keep, expire_order/end.expired, expire_order/end.unknown, expire_order/end.not_awaiting, policy.unpaid_waits, transition.expire, policy.roles, policy.one_live_order; workflow.forget_customer, forget_customer/input.start, forget_customer/customer, forget_customer/rule.permission, forget_customer/step.erase, forget_customer/step.orders_stay, forget_customer/step.reply, forget_customer/end.settled, policy.forget, transition.forget; workflow.join_shop, join_shop/input.start, join_shop/rule.permission, join_shop/step.keep, join_shop/end.joined, join_shop/end.already_joined, transition.join, purpose.wallet_customers, policy.roles; workflow.list_my_orders, list_my_orders/input.start, list_my_orders/stage, list_my_orders/rule.permission, list_my_orders/step.list, list_my_orders/end.listed, policy.own_orders, policy.roles; workflow.list_orders, list_orders/input.start, list_orders/stage, list_orders/rule.permission, list_orders/step.list, list_orders/end.listed, privacy.no_reference_out, policy.roles
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 45b9b3ed90a4f3b4d0a363250b2cb8e5fb4a383736229ba8c9cffce1abfcf4a9
  designer_said: add_item/rule.has_title: confirmed in the package, from the CR add_item/title, add_item/rule.has_title
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 561117530185b6ac3bc755b7f6a8917fad40f76fdcb8c574f88c954a145b2094
  designer_said: add_item/rule.price_in_pence: confirmed in the package, from the CR add_item/price, add_item/rule.price_in_pence
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 532ecb655cc77376030df4bcb17d10f3410bb4c43fe4910e80e0839db74936e4
  designer_said: add_unit/rule.has_barcode: confirmed in the package, from the CR add_unit/barcode, add_unit/rule.has_barcode
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 87bd5aa2fa7e9c1e027980fccf8b5a0d1e69cb572e0aed78b2ec283d46b31fd0
  designer_said: add_item/rule.has_title (decision), add_item/rule.price_in_pence (decision), add_unit/rule.has_barcode (decision): confirmed in the package, from the CR add_item/price, add_item/rule.price_in_pence; add_item/title, add_item/rule.has_title; add_unit/barcode, add_unit/rule.has_barcode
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
  answer_digest: ee8490682b1cac4d623f1f377656ca84f0afbae85abb4e866a5216a91cf187bf
  designer_said: event.item_added: confirmed in the package, from the CR policy.order_events, event.item_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 705e4b91eaa890e23eea7c8ee6c618e40fce9822cb3ad8a16d29b018c314b611
  designer_said: event.unit_added: confirmed in the package, from the CR policy.order_events, event.unit_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: d40356629248fe4b9c411c2e7e476e9ef108a7d0cf88358c6859c937cd0d7949
  designer_said: event.order_placed: confirmed in the package, from the CR policy.order_events, event.order_placed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 60205b93a3497c6ce8e55746c9ffd3c7512b57bcc92fb7be49efef6256322618
  designer_said: event.order_paid: confirmed in the package, from the CR policy.order_events, event.order_paid, policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 221a5a8483f62cbbcf6212372b4b1a4fccfc993c05d6edb1bb05b7509f65fbca
  designer_said: event.order_picked: confirmed in the package, from the CR policy.order_events, event.order_picked, policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 913fb36d947bf11d2bbf04e277afb466891b1a3b297fd320e6811a8be91ba9ac
  designer_said: event.order_shipped: confirmed in the package, from the CR policy.order_events, event.order_shipped
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: a0bab7f667a94f84b8511985da505b82310a4bfa277d47257e0970ce7bb85665
  designer_said: event.order_cancelled: confirmed in the package, from the CR policy.order_events, event.order_cancelled, policy.unpaid_waits
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: d56f5e26803602914c4d2f349878252bd975462e3ba664d68abb08ccc67cc1c9
  designer_said: event.unit_viewed: confirmed in the package, from the CR policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 2aff3910091c6a347d1d76a89dc02c57bc3a6a17b4b378b8c7a166aab3f73e48
  designer_said: event.shop_joined: confirmed in the package, from the CR event.shop_joined
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: bd2cc60952f7af28e92affb1d59b29baf6bd21878bf14786282a978abc9ee426
  designer_said: event.order_expired: confirmed in the package, from the CR event.order_expired
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 0470897638a140874e63d6e79c66f8d86b69e564c6dab7de25342cd051d24776
  designer_said: event.orders_listed: confirmed in the package, from the CR event.orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: da38b66132e0922735621558e826311f0e99c358b905fb5ccfe08753a60e053c
  designer_said: event.my_orders_listed: confirmed in the package, from the CR event.my_orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: ec5f2c34e0b61b3e857228ef4f24af530897027ee12e17966b4bc9be114f4571
  designer_said: event.settled: confirmed in the package, from the CR event.settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 71a2e7982558018deeb015a18a683432a961aa5a87b97e2593549701a24e5d53
  designer_said: event.item_added (decision), event.unit_added (decision), event.order_placed (decision), event.order_paid (decision), event.order_picked (decision), event.order_shipped (decision), event.order_cancelled (decision), event.unit_viewed (decision), event.shop_joined (decision), event.order_expired (decision), event.orders_listed (decision), event.my_orders_listed (decision), event.settled (decision): confirmed in the package, from the CR event.my_orders_listed; event.order_expired; event.orders_listed; event.settled; event.shop_joined; policy.order_events, event.item_added; policy.order_events, event.order_cancelled, policy.unpaid_waits; policy.order_events, event.order_paid, policy.ship_waits_for_pick; policy.order_events, event.order_picked, policy.ship_waits_for_pick; policy.order_events, event.order_placed; policy.order_events, event.order_shipped; policy.order_events, event.unit_added; policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f040e9ffb2b1e08c2189aefc8ae68b095f6b1faa19adf3a66dbde1786d7293e1
  designer_said: add_item/case.lists: confirmed in the package, from the CR testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f6b4b70ff66980b5875689cc2b3359055ee144537101b38920d2e288f3c590f7
  designer_said: add_item/case.needs_title: confirmed in the package, from the CR add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 45bbdac26d07730c3acbc6ddc1db7c9b77cbdf7c11a3031efc7f892dafb15f8c
  designer_said: add_item/case.price_in_pence: confirmed in the package, from the CR add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 75f97f65a1f09769b58ce3b70f4ddfaa14d8d945fbe93952818686dc97216407
  designer_said: add_item/case.title_in_use: confirmed in the package, from the CR add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cafd358dc5884698e41fd9935e25b8111a826ffc6439389b46674f5e1f8bbfe8
  designer_said: add_unit/case.on_shelf: confirmed in the package, from the CR add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0905fb367ef754d586e6bb9b580d2d2c1308c8ebc66b13896c49bc23a34b1d9d
  designer_said: add_unit/case.item_not_listed: confirmed in the package, from the CR add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f097904e98dd3be656a2e96e8601394cbb01eaec1bfb669a1e037c1280ac702c
  designer_said: add_unit/case.barcode_in_use: confirmed in the package, from the CR add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f094c9343c2f961efd771c35c6b42e85900def90fb6d5c0743828cc3c9ad31ba
  designer_said: add_unit/case.needs_barcode: confirmed in the package, from the CR add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8c4c75f4a224f4905fab627ccb127fe84f1e546e692b959a3c92ca9bc8f94c50
  designer_said: place_order/case.orders: confirmed in the package, from the CR place_order/case.orders, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 809987dc852e254bc7cc1c27e4f389f8c5c31d83bdc93c3504fd8e136ce85777
  designer_said: place_order/case.already_ordered: confirmed in the package, from the CR place_order/case.already_ordered, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2459569a1cde0d8c2345d25b86ac7054396cf7abde058287c14ffa7e68877dc3
  designer_said: place_order/case.unit_unknown: confirmed in the package, from the CR place_order/case.unit_unknown, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 70113f67fd95e488e2be278b160704773aa96af3cf3736f8ea072f982b396117
  designer_said: pay_order/case.pays: confirmed in the package, from the CR pay_order/case.pays, testing.shop, pay_order/testing.defaults, pay_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 722a45a7c2b85b07d0a01f4ec8a03f7d6523318f39ae2c1f4d8dbb510b0bc39b
  designer_said: pay_order/case.not_awaiting_payment: confirmed in the package, from the CR pay_order/case.not_awaiting_payment, testing.shop, pay_order/testing.defaults, pay_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 58dfd0b21c0c55e7829af2c27ee9ac6fbc92293b14a602a1792a909fb5cd71ca
  designer_said: pick_order/case.picks: confirmed in the package, from the CR pick_order/case.picks, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b59968ff0e9a713e55aa8377def2f190ec0e8de8209f032afd209f1d627ba814
  designer_said: pick_order/case.unpaid_not_picked: confirmed in the package, from the CR pick_order/case.unpaid_not_picked, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e32f5d247b09b78ca8f0495dc6e6ffbc00ba5f757e99e80fa5c9811cc5ef3fd5
  designer_said: ship_order/case.already_shipped: confirmed in the package, from the CR ship_order/case.already_shipped, testing.shop, ship_order/testing.defaults, ship_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6cd4d4555eeb078bc29bb0b3383d7b41531ec4a5c36bd2fc697bc8ac7905692d
  designer_said: cancel_order/case.cancels: confirmed in the package, from the CR cancel_order/case.cancels, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 409ab280ab3269b7bca4b590f7c364af0cbd279c02199e7dd795b9db2bc97991
  designer_said: cancel_order/case.paid_not_cancelled: confirmed in the package, from the CR cancel_order/case.paid_not_cancelled, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0ae3902b8c715d3c4a2394209854831c141879d18cf337c67a5ea02935b50424
  designer_said: view_unit/case.views: confirmed in the package, from the CR view_unit/case.views, testing.shop, view_unit/testing.defaults, view_unit/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b3423b99e03cbbb0f0a9187eb2e07d78d1715974798516c910265825ad667902
  designer_said: view_unit/case.unit_unknown: confirmed in the package, from the CR view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 727fe66c2f256ae01f7ff4d5611f0cf3de9977378c0931a0d316bcc601635e5e
  designer_said: add_item/case.shopper_may_not: confirmed in the package, from the CR add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bb71dfdec840d6c7a1ffb1fa555711c10438c729df25010ab3865508adc41dfb
  designer_said: pick_order/case.shopper_may_not: confirmed in the package, from the CR pick_order/case.shopper_may_not, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cf12c1ad220dda9a6402a38786afee31b541b9f461d42d7c6ca8995f9fb53ab1
  designer_said: add_unit/case.shopper_may_not: confirmed in the package, from the CR add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 73b6fcf9dd5b6b2c85f9f11d719ccb048b6230210fb53693de606e4b9ccdbe14
  designer_said: place_order/case.warehouse_may_not: confirmed in the package, from the CR place_order/case.warehouse_may_not, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9fcbead6b138e9785d282d774a57955a700c03746dd510bdaea3bf26f8139f1a
  designer_said: ship_order/case.shopper_may_not: confirmed in the package, from the CR ship_order/case.shopper_may_not, testing.shop, ship_order/testing.defaults, ship_order/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b288ae35b0cca5a306b7a3e2b13fcccb13f21b42b863a0e3fe1725f8104dd01b
  designer_said: view_unit/case.no_name: confirmed in the package, from the CR view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 49c53c5c03e9dc0de992ed7c9fd48fb314f6b77e125c09363d8325bb0f87e8e4
  designer_said: place_order/case.sells_again: confirmed in the package, from the CR place_order/case.sells_again, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references, policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4954591a6c8641497a57e69cc5085e5942ab9a3a04491d40491fc4e97ea2d7b4
  designer_said: join_shop/case.joins: confirmed in the package, from the CR join_shop/case.joins, testing.references, join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 27c27ccb903e37673961ec58fec44c261b41d060390b97e3ca9c355391eddc40
  designer_said: join_shop/case.joins_once: confirmed in the package, from the CR join_shop/case.joins_once, testing.references, join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ec4aa18eac85f463c7c1d6b139308ce7807d00195324ae2f31c4fa6f2dec7656
  designer_said: join_shop/case.no_wallet: confirmed in the package, from the CR join_shop/case.no_wallet, testing.references, join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0997baedd06487e86f8871ee0e03fbe7a7cde0d143a479c55746bc573c24c631
  designer_said: join_shop/case.shopkeeper_may_not: confirmed in the package, from the CR join_shop/case.shopkeeper_may_not, testing.references, join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c3534d52b4bbf4516826688b46a4facaa178efe8bedfc8765833f71bf3d83e2e
  designer_said: place_order/case.not_joined: confirmed in the package, from the CR place_order/case.not_joined, testing.references, place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ccda327c6eca798f16ebccc07d55d81111d2a1d10e466610e937d252529e3074
  designer_said: join_shop/case.second_person: confirmed in the package, from the CR join_shop/case.second_person, testing.references, join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3d5b29e27aa8a6838044eec299858e0554606ff4ffff17e11c6f45d8e6062289
  designer_said: pay_order/case.another_customer: confirmed in the package, from the CR pay_order/case.another_customer, testing.references, pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 714d7319a7ce50c55f7a6ab2b21545549e8cfb2a0843fb3c3647392465c5d91c
  designer_said: cancel_order/case.another_customer: confirmed in the package, from the CR cancel_order/case.another_customer, testing.references, cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fca66bf95e17c299b73a05c60574cef7aa7ff18c5f3dfa311500e0229b76a564
  designer_said: cancel_order/case.not_joined: confirmed in the package, from the CR cancel_order/case.not_joined, testing.references, cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cd4e3864f0d417914ebb9c5200cdc21d250d71e7bd9f4898e06f5b29275e8108
  designer_said: pay_order/case.not_joined: confirmed in the package, from the CR pay_order/case.not_joined, testing.references, pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5f0dac7a7801e80c7630934595877f2211758cc8cd6d7af13f22104c1893c798
  designer_said: expire_order/case.shopkeeper_expires: confirmed in the package, from the CR expire_order/case.shopkeeper_expires, testing.references, expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: eb263dd5be6926da7027f01ef55956181a3958126386321153d1e9594740e245
  designer_said: expire_order/case.customer_may_not: confirmed in the package, from the CR expire_order/case.customer_may_not, testing.references, expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 910fc37d558d7ace570ead19dfb288bd0778457fea265a5ed407a22285924453
  designer_said: list_orders/case.warehouse_lists: confirmed in the package, from the CR list_orders/case.warehouse_lists, testing.references, list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4de59adb3dac2c43825397eaecb028ca2a223133d1b7acdb283bd10daeb37f72
  designer_said: list_orders/case.customer_may_not: confirmed in the package, from the CR list_orders/case.customer_may_not, testing.references, list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 324ff795051a1d82a21e80c14792c79ee1a0883cee9abde9e8e142564ba22079
  designer_said: list_my_orders/case.lists: confirmed in the package, from the CR list_my_orders/case.lists, testing.references, list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3b6dec6a6b9a0be86794a30f9ca1dfe7788aacba646a8ddac276c6c93df77e6c
  designer_said: list_my_orders/case.not_joined: confirmed in the package, from the CR list_my_orders/case.not_joined, testing.references, list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b712f3dc2ca374bcb95e783f8ad36bbfa8119703d81407a2337def26c5c73f70
  designer_said: forget_customer/case.forgets: confirmed in the package, from the CR forget_customer/case.forgets, forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 46dbb6676a810524dd5a4cb55a46e34a62b56b039cf4fecb90d4f7eb365fcb1c
  designer_said: forget_customer/case.never_joined: confirmed in the package, from the CR forget_customer/case.never_joined, forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f8ea2fe4aa59de4251922d9e4be17f37c7fe4d5cc4b7113158487131edddcc7f
  designer_said: forget_customer/case.shopkeeper_may_not: confirmed in the package, from the CR forget_customer/case.shopkeeper_may_not, forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c8c3cb6dbd2274a8ee105dd4450e716059094ab09639dfb32a3e017b98487c34
  designer_said: forget_customer/case.forgotten_may_not_order: confirmed in the package, from the CR forget_customer/case.forgotten_may_not_order, forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e6e49a98c76c52719728632b4f9271e0d53bd95d50d7acf77d0f7ff511a0058c
  designer_said: add_item/case.lists (decision), add_item/case.needs_title (decision), add_item/case.price_in_pence (decision), add_item/case.title_in_use (decision), add_unit/case.on_shelf (decision), add_unit/case.item_not_listed (decision), add_unit/case.barcode_in_use (decision), add_unit/case.needs_barcode (decision), place_order/case.orders (decision), place_order/case.already_ordered (decision), place_order/case.unit_unknown (decision), pay_order/case.pays (decision), pay_order/case.not_awaiting_payment (decision), pick_order/case.picks (decision), pick_order/case.unpaid_not_picked (decision), ship_order/case.already_shipped (decision), cancel_order/case.cancels (decision), cancel_order/case.paid_not_cancelled (decision), view_unit/case.views (decision), view_unit/case.unit_unknown (decision), add_item/case.shopper_may_not (decision), pick_order/case.shopper_may_not (decision), add_unit/case.shopper_may_not (decision), place_order/case.warehouse_may_not (decision), ship_order/case.shopper_may_not (decision), view_unit/case.no_name (decision), place_order/case.sells_again (decision), join_shop/case.joins (decision), join_shop/case.joins_once (decision), join_shop/case.no_wallet (decision), join_shop/case.shopkeeper_may_not (decision), place_order/case.not_joined (decision), join_shop/case.second_person (decision), pay_order/case.another_customer (decision), cancel_order/case.another_customer (decision), cancel_order/case.not_joined (decision), pay_order/case.not_joined (decision), expire_order/case.shopkeeper_expires (decision), expire_order/case.customer_may_not (decision), list_orders/case.warehouse_lists (decision), list_orders/case.customer_may_not (decision), list_my_orders/case.lists (decision), list_my_orders/case.not_joined (decision), forget_customer/case.forgets (decision), forget_customer/case.never_joined (decision), forget_customer/case.shopkeeper_may_not (decision), forget_customer/case.forgotten_may_not_order (decision): confirmed in the package, from the CR add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; cancel_order/case.another_customer, testing.references, cancel_order/testing.defaults; cancel_order/case.cancels, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation, testing.references; cancel_order/case.not_joined, testing.references, cancel_order/testing.defaults; cancel_order/case.paid_not_cancelled, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation, testing.references; expire_order/case.customer_may_not, testing.references, expire_order/testing.defaults; expire_order/case.shopkeeper_expires, testing.references, expire_order/testing.defaults; forget_customer/case.forgets, forget_customer/testing.defaults; forget_customer/case.forgotten_may_not_order, forget_customer/testing.defaults; forget_customer/case.never_joined, forget_customer/testing.defaults; forget_customer/case.shopkeeper_may_not, forget_customer/testing.defaults; join_shop/case.joins, testing.references, join_shop/testing.defaults; join_shop/case.joins_once, testing.references, join_shop/testing.defaults; join_shop/case.no_wallet, testing.references, join_shop/testing.defaults; join_shop/case.second_person, testing.references, join_shop/testing.defaults; join_shop/case.shopkeeper_may_not, testing.references, join_shop/testing.defaults; list_my_orders/case.lists, testing.references, list_my_orders/testing.defaults; list_my_orders/case.not_joined, testing.references, list_my_orders/testing.defaults; list_orders/case.customer_may_not, testing.references, list_orders/testing.defaults; list_orders/case.warehouse_lists, testing.references, list_orders/testing.defaults; pay_order/case.another_customer, testing.references, pay_order/testing.defaults; pay_order/case.not_awaiting_payment, testing.shop, pay_order/testing.defaults, pay_order/testing.notation, testing.references; pay_order/case.not_joined, testing.references, pay_order/testing.defaults; pay_order/case.pays, testing.shop, pay_order/testing.defaults, pay_order/testing.notation, testing.references; pick_order/case.picks, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references; pick_order/case.shopper_may_not, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references; pick_order/case.unpaid_not_picked, testing.shop, pick_order/testing.defaults, pick_order/testing.notation, testing.references; place_order/case.already_ordered, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references; place_order/case.not_joined, testing.references, place_order/testing.defaults; place_order/case.orders, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references; place_order/case.sells_again, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references, policy.one_live_order; place_order/case.unit_unknown, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references; place_order/case.warehouse_may_not, testing.shop, place_order/testing.defaults, place_order/testing.notation, testing.references; ship_order/case.already_shipped, testing.shop, ship_order/testing.defaults, ship_order/testing.notation, testing.references; ship_order/case.shopper_may_not, testing.shop, ship_order/testing.defaults, ship_order/testing.notation, testing.references; testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation; view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.views, testing.shop, view_unit/testing.defaults, view_unit/testing.notation, testing.references
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 509b0230533b1935cc0767b5d4ed3e5021f4329f3d5e7b207ce70067adae396e
  designer_said: listener.ship_when_paid: confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_paid, ship_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 107c1ce33283503e17ff494fd793751d76877af5d2117d8d30d2fa34e71396e0
  designer_said: listener.ship_when_picked: confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_picked, ship_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: c80815b27a1d0dc505b3074ffe621c6451be7fab525f9dfdf510927f3c870f3f
  designer_said: listener.forget_request: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: a2321ba12d511a2c717a5bbcc8cb11e30bf3649465c2a344e80115e4463ff090
  designer_said: listener.ship_when_paid (decision), listener.ship_when_picked (decision), listener.forget_request (decision): confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_paid, ship_order/input.start; policy.order_events, policy.ship_waits_for_pick, event.order_picked, ship_order/input.start; workflow.forget_customer, forget_customer/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 9e3d0134328502081038a05ae6099a3729f2ff539f6c364ef710e616daf84fb4
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR policy.unpaid_waits, setting.payment_wait, cancel_order/input.start, expire_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: e1b08b2b6f5a0c16537f873625e4dec402eb4103e6bca791a5fd75fbad9c1360
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR policy.unpaid_waits, setting.payment_wait, cancel_order/input.start, expire_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 94447fe678d354e10a1d02c181b59858465f7fe534ec7dfa1c2e2fd80c75e917
  designer_said: lifecycle.item (decision), record.item (decision): confirmed in the package, from the CR record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 5a6d3c9fb21430aa6afad3f07584a096033c03a2042c54d52b9aa6a6db0eeed4
  designer_said: lifecycle.unit (decision), record.unit (decision): confirmed in the package, from the CR record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, policy.same_record; record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, transition.add_unit, transition.order, transition.pay, transition.pick, transition.ship, transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 1ddcb96ed0b322f46aa644f1ff9ad1c5525e21f4a6d692f01c3dbc3af2f0df0c
  designer_said: lifecycle.customer (decision), record.customer (decision): confirmed in the package, from the CR policy.same_record, record.customer.contact_reference, record.customer.stage, purpose.wallet_customers, policy.forget, privacy.protected_reference; record.customer.stage, transition.join, transition.forget, policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 0285a34a007cea87d9d381862eb4aca0e3dd1c01b02ce1ff4dc68313f6d2633b
  designer_said: lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR record.order.customer, record.order.unit, record.order.stage, policy.own_orders, policy.one_live_order; transition.order, transition.pay, transition.pick, transition.ship, transition.cancel, transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 0b7c4735b98d320486665acef1d27cd29384f2e59db7a23072f89734fd0d52a6
  designer_said: lifecycle.item (decision), record.item (decision), lifecycle.unit (decision), record.unit (decision), lifecycle.customer (decision), record.customer (decision), lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR policy.same_record, record.customer.contact_reference, record.customer.stage, purpose.wallet_customers, policy.forget, privacy.protected_reference; record.customer.stage, transition.join, transition.forget, policy.forget; record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage; record.order.customer, record.order.unit, record.order.stage, policy.own_orders, policy.one_live_order; record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, policy.same_record; record.unit.barcode, record.unit.item, record.unit.stage, policy.unit_stages, transition.add_unit, transition.order, transition.pay, transition.pick, transition.ship, transition.cancel; transition.order, transition.pay, transition.pick, transition.ship, transition.cancel, transition.expire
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
  answer_digest: b97fc481e0cf3082164934ff9fb47d54a1660a293815fe11e1ecfa2d780fcdbc
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_names, privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 09fe55413a3fcf708578e2fad30a6ab2a60ea6fab6aeeb46519c10f8b5567f28
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_names, privacy.no_reference_out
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
  answer_digest: 87c30efaea0a7966fe6b575456d513a66386c39c037f82662ec00a64408f66af
  designer_said: service.forget: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/step.reply
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 2b8358cc6d20f4fdba973eca063fb4c2ed53c9862861b71ddc086c96beab221a
  designer_said: service.forget: confirmed in the package, from the CR workflow.forget_customer, forget_customer/input.start, forget_customer/step.reply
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
  answer_digest: 7afc2595fe70ef5747593a628897dd2c0ebbfc53d7b1d245715f8b15f1742bb2
  designer_said: term.catalog: confirmed in the package, from the CR term.catalog
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b9eafc6a72be6262a5dac884255221f45133fe20cfd255f71be0653a396c116e
  designer_said: term.item: confirmed in the package, from the CR term.item
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: cf338f7ba92692b356ac9b3f277568f73606f257797238bc71b011f04ada4afe
  designer_said: term.title: confirmed in the package, from the CR term.title
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: d12656d0232b96995cafa0917cda0439722bbb9be9581be298501272e2c6e747
  designer_said: term.price: confirmed in the package, from the CR term.price
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4d0ddf1f63848d4f02b165b00f88de2d6110f5d73ddff98800bc24442358b99b
  designer_said: term.unit: confirmed in the package, from the CR term.unit
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 5d05112f58b2efd542c0f57aa044ac0e33bdf9e55d27bd04d6ebb39da6f2139d
  designer_said: term.barcode: confirmed in the package, from the CR term.barcode
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 86af3ae63cf9c10aff5e3869aa1125be9bb43741fa6b97390c0f45d51f3294da
  designer_said: term.shelf: confirmed in the package, from the CR term.shelf
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 13f592a72e721f3f43814750a38014781ec570a5410c05d90b0da624131ac945
  designer_said: term.order: confirmed in the package, from the CR term.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 5a5059f9bacf0cfecc9ae51933ff6a1969c7ae8c2fde70e04e748ea847fc072d
  designer_said: term.stage: confirmed in the package, from the CR term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 77f33fb73fcbffc01b4a2dbd43d14f3465340c6f06788a371f042763ad749ea6
  designer_said: term.shopkeeper: confirmed in the package, from the CR term.shopkeeper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 1e8b8d93bfe9ace3f093152e99879cbd30048a17fd873821802d221c7d52bd2f
  designer_said: term.customer: confirmed in the package, from the CR term.customer
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 95cbdf92a0975049a22feb87db15a58b72deb525801af6c6dd97e7fc14480ecf
  designer_said: term.warehouse: confirmed in the package, from the CR term.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8dd69546cbe6f64ad2198c8b05d8851b0056dd7aefa3ba91651092aea448942a
  designer_said: term.activity_trail: confirmed in the package, from the CR term.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 93dd5ae7dc1460f3d5a53ebb398dac3a2aa70ad294144280187ac7147068b68b
  designer_said: term.debug_log: confirmed in the package, from the CR term.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b394be0a75213c1ec2ebf65307e33b012d27ae25a49acfd6d51dcbe748c46115
  designer_said: term.shopper: confirmed in the package, from the CR term.shopper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 2334e31bef25a8fa6974ab6c45518e21918f5cefd786559b6a3629a4d5af1b8a
  designer_said: term.contact_reference: confirmed in the package, from the CR term.contact_reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b515ae33fc0dd970f93965e4ec2afb5ec39d69f58b3d999403f9a0b51bd27f48
  designer_said: term.catalog (decision), term.item (decision), term.title (decision), term.price (decision), term.unit (decision), term.barcode (decision), term.shelf (decision), term.order (decision), term.stage (decision), term.shopkeeper (decision), term.customer (decision), term.warehouse (decision), term.activity_trail (decision), term.debug_log (decision), term.shopper (decision), term.contact_reference (decision): confirmed in the package, from the CR term.activity_trail; term.barcode; term.catalog; term.contact_reference; term.customer; term.debug_log; term.item; term.order; term.price; term.shelf; term.shopkeeper; term.shopper; term.stage; term.title; term.unit; term.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
