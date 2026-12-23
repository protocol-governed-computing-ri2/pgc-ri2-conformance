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
  answer_digest: ab17bb3a94050ed9d9c393265e5d2bafc6c989dd807a42404e9ff7382627b902
  designer_said: profile.problem: confirmed in the package, from the CR purpose.shop, purpose.wait_for_payment, purpose.one_unit, purpose.wallet_customers, scope.later, scope.more_orders, scope.pick_first, scope.owner
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 4239396fc60450149a20fb742c296613bc2603325d0b6a0b95de5fb5123c1324
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7956209832983e8014b2e2237a9ea3ed395a926967c1a65464d42772e7a756c0
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d63e65d99ab72876836a2689534231347091c9724143f13098382df884447e55
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: ad1d354149f477e801048448f0f3dd0afb2283a5b66e10adbb240b5b294c3eb5
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d6a5ba24b74cf00572cada1d77ee95bfa19c5de7d5cea3b8f1222d55117ef85b
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: b4179d1f1744db8c9e06e70f5b3b0ca30f6ef13e26f83b46cf5efe3e8c6feb5b
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 6abb90f39f7862bd282fae81fc8986d3eb40b02f6acf97134c0a3aa1b6e5d648
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 402cddb53b908e3ac299bbf29e41149f5484135d0da1eae11eff0b1f57f7b973
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 95c8347fdb3a509a36ea5ff0ba3a5e15586311c33cbde852567875bcdadfad09
  designer_said: workflow.record_customer: confirmed in the package, from the CR policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7711c0d6fb5310b4bcf7a15e2b9b1ae01536f4ffe77a99d34273a996f41aab81
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.record_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve; policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel; policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay; policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick; policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order; policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship; policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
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
  answer_digest: 9b7e26e950a9ddaaf5b45683469801dd83ef009460efe61a008531ac475e377b
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 572e896a7e281a50f559efa02d56715b51199373dae661d633b198fb9fbb779e
  designer_said: profile.application_support: confirmed in the package, from the CR privacy.activity_trail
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
  answer_digest: b63edc85b832190accd83c29ebbb8aed5fcfccbfc58377a41f24ae4116a5dc9d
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
  answer_digest: b1f7c4459691e028d468ac2f55513ff8e242d71a50621a507b00fecd5f1718e2
  designer_said: actor.shopkeeper: confirmed in the package, from the CR actor.shopkeeper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 8a66b4d812ed8cc24a2ab7db3e84770ec0696e819158f0249e891bdb17a2ca23
  designer_said: actor.shopper: confirmed in the package, from the CR actor.shopper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: a1c94fc9db79f78179e826fc97c3dc2d00f0d3625c167264ba2e6520653d354f
  designer_said: actor.warehouse: confirmed in the package, from the CR actor.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: ebf054efb37d3b31da683a1a48316cfaae6ec549cf207025c74b40783e1b883a
  designer_said: actor.shopkeeper (decision), actor.shopper (decision), actor.warehouse (decision): confirmed in the package, from the CR actor.shopkeeper; actor.shopper; actor.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: c37e191cd6e75da5fec6342079ad06883b531c33fb74019539e28928bb417f75
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0abbdef3f4e768272b48991a8310651eb82ca8188ef46befa6330b6dd4561567
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7b08a8196f0ac6e3965c7872b9d2ec398ffc05adc45afd78d212ac82f8f774c1
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 6a9f239120478f8c429c73343689dd351eec68b2d3244d500bb3ac3c696f62f4
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: fa5827e8964de5e78949890096a3f9ac22db7b12c85927c38c95279f083aa213
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 82bceb66285c29567f6e994cc0d419cd351d6d6ed24993e5a07726c0a3af59ad
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7e11098745da65e0f60bcf77948102c20dc725afe9ade51edfa35bbc991480ec
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: ead1fe406b47bbbfc298f9534a861f0efec81b569b085d4fa40702a9d98493a9
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 57a3c9a2789304df4fbf4faa4321bb9c277ccddaecaded4712b1379ce8c87121
  designer_said: workflow.record_customer: confirmed in the package, from the CR policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7cb8a9e476dd4098a2404c2e1e6f00ae572a52c25fb898f91e62c433381af3a9
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.record_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve; policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel; policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay; policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick; policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order; policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship; policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 96041112e1a4cf533feaf3fc3b91019e076d227e519f2488b5c3170828130e99
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 5b13336810600a83c3229884c50fa95ad0d45f4035087b27ee56155966498d89
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9c49a04a0c8c74aacdcf964abec944e2da3426b74a47c4c68b49a50d35ddedd3
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 67e726b3b1d118d111a3878edf7cd6b348f02cf68f760a4aa5887a5b726cb200
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 32ef5b8ebe156a20f4f8d18c3842843b1aacd8ab43eb6971be50f70b08c7c81f
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8c5828de5c03b0ee58df4b2f50045ce09d5c4cfd58ea0b6c7a50b3a111edaf1b
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 946fe6c561f1958799f553f09688dd772ce3a16a40f1f975541a4947b095e456
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 1555999dfe432d0e8b09eb645ad675ab7e5d149e98d146acb2db713411799384
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8cec9727be30c3c1471aa2a222788e4c94506b484e486c9f661eb54ba9356422
  designer_said: workflow.record_customer: confirmed in the package, from the CR policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 71d15f15031182061cc3241f1c56149972740b5899e8b3a3c846160726ca1f44
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.record_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve; policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel; policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay; policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick; policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order; policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship; policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: cb3b528afba9596d24c249b1afe52377889c1cb9551a1646ee988bf64fd0736c
  designer_said: subdomain.shop: confirmed in the package, from the CR record.item.title, record.item.price, record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, record.customer.wallet_address, scope.subdomain
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 378d7346b625447558882c2e1d4d67f4089ff11f21453205e3d58c05eaf4d014
  designer_said: subdomain.shop: confirmed in the package, from the CR record.item.title, record.item.price, record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, record.customer.wallet_address, scope.subdomain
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
  answer_digest: 565f5594d1b9a78d3467e7afa739d549c127585f9ae963ede6f933dff25e1f61
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d97f20adc624364078767d6205697d7ec6bef9a96bc7161a7bed03c1a41dbfdb
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: be1d3e59fcb3b91164bc7e39e9ee897e4a215de6350e44d74ef832b025b374da
  designer_said: workflow.place_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 4497e09c7e879dc413c7a236e08a3daf3cd9431b9e9ab5506003b5be554d99e4
  designer_said: workflow.pay_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0167e3fe29a6e7c7ce33f494ebd1bb4652b1393fc4665e751288ba0fbcbc7188
  designer_said: workflow.pick_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 818d79dce3441ef780c56a37d3cecb9b4783a50dad2309d5438390c3d5ee9dc5
  designer_said: workflow.ship_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0e0d3ad3305c75a92e8a955f5640b2dd7e38347300707ebb128c5c3f321820b6
  designer_said: workflow.cancel_order: confirmed in the package, from the CR policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 89cbd05dea9da26b96df759d3009abaf757ee7222e147b11d7d43d2c091773ff
  designer_said: workflow.view_unit: confirmed in the package, from the CR policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 7c41305ffee90be4af22b1228c1a7937cb66ed59247b946c5042997ea3043017
  designer_said: workflow.record_customer: confirmed in the package, from the CR policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 110086f6cc6f2c02a057dabf7f9ca967163a6a650fd8cf572d986bbec20e230a
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.record_customer (decision): confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve; policy.check_order, policy.unit_stages, cancel_order/unit, cancel_order/rule.permission, cancel_order/rule.unit_unknown, cancel_order/rule.not_awaiting_payment, cancel_order/end.cancelled, policy.unpaid_waits, workflow.cancel_order, cancel_order/input.start, cancel_order/step.cancel; policy.check_order, policy.unit_stages, pay_order/unit, pay_order/rule.permission, pay_order/rule.unit_unknown, pay_order/rule.not_awaiting_payment, pay_order/end.paid, workflow.pay_order, pay_order/input.start, pay_order/step.pay; policy.check_order, policy.unit_stages, pick_order/unit, pick_order/rule.permission, pick_order/rule.unit_unknown, pick_order/rule.not_paid, pick_order/end.picked, workflow.pick_order, pick_order/input.start, pick_order/step.pick; policy.check_order, policy.unit_stages, place_order/unit, place_order/customer, place_order/rule.no_wallet, place_order/rule.permission, place_order/rule.unit_unknown, place_order/rule.not_on_shelf, place_order/end.ordered, workflow.place_order, place_order/input.start, place_order/step.order; policy.check_order, policy.unit_stages, ship_order/unit, ship_order/rule.permission, ship_order/rule.unit_unknown, ship_order/rule.not_picked, ship_order/end.shipped, policy.ship_waits_for_pick, workflow.ship_order, ship_order/input.start, ship_order/step.ship; policy.check_order, record_customer/input.start, record_customer/wallet_address, record_customer/rule.permission, record_customer/rule.has_wallet_address, record_customer/rule.already_recorded, record_customer/end.recorded, workflow.record_customer, record_customer/step.record; policy.check_order, view_unit/input.start, view_unit/unit, view_unit/rule.permission, view_unit/rule.unit_unknown, view_unit/end.viewed, workflow.view_unit, view_unit/step.show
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
  answer_digest: fe4632a34bbaf6538fee7f6e7b627fcfd6f0062ff80037b8aeffadb95f6f16ae
  designer_said: record_customer/rule.has_wallet_address: confirmed in the package, from the CR record_customer/wallet_address, record_customer/rule.has_wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: cfc165b8f69b5f50af9f5f474db2f5c9b2bf3a1004694970767cc7fd0406f560
  designer_said: add_item/rule.has_title (decision), add_item/rule.price_in_pence (decision), add_unit/rule.has_barcode (decision), record_customer/rule.has_wallet_address (decision): confirmed in the package, from the CR add_item/price, add_item/rule.price_in_pence; add_item/title, add_item/rule.has_title; add_unit/barcode, add_unit/rule.has_barcode; record_customer/wallet_address, record_customer/rule.has_wallet_address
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
  answer_digest: 6d05ecf8b6054344f5f9625c3d548585caef9784c916b88bdf76eaf42380f182
  designer_said: event.order_placed: confirmed in the package, from the CR policy.order_events, event.order_placed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 0a304c904597415689e0fc0a06b94382b6ea30ce487922a37ef03cc7487ac06c
  designer_said: event.order_paid: confirmed in the package, from the CR policy.order_events, event.order_paid, policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: d95e3d14f98c9dc5a6244c6fcca1d4c91f7178de337ccd0dd7cfcaf7eca774c9
  designer_said: event.order_picked: confirmed in the package, from the CR policy.order_events, event.order_picked, policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 7bbfa9d15787e7f1157bc1132600f0c58ce97d9a44e61cd704119571c2f2ecad
  designer_said: event.order_shipped: confirmed in the package, from the CR policy.order_events, event.order_shipped
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 4c54a56f00dc581776e6425f7e9f1b34d6c095a7f0001530007097b89fe0797e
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
  answer_digest: 014baaacf60f12611225eec19e6804120393eb593c671949a512eca8795b66dd
  designer_said: event.customer_recorded: confirmed in the package, from the CR policy.order_events, event.customer_recorded
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 247229d873b8ec4af5168dac519d88604be9121f6fb30e869b08eaa2b6832d54
  designer_said: event.item_added (decision), event.unit_added (decision), event.order_placed (decision), event.order_paid (decision), event.order_picked (decision), event.order_shipped (decision), event.order_cancelled (decision), event.unit_viewed (decision), event.customer_recorded (decision): confirmed in the package, from the CR policy.order_events, event.customer_recorded; policy.order_events, event.item_added; policy.order_events, event.order_cancelled, policy.unpaid_waits; policy.order_events, event.order_paid, policy.ship_waits_for_pick; policy.order_events, event.order_picked, policy.ship_waits_for_pick; policy.order_events, event.order_placed; policy.order_events, event.order_shipped; policy.order_events, event.unit_added; policy.order_events, event.unit_viewed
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
  answer_digest: f4f14ddfcbe451e9792135bc97fcf8fb91ceb2a5a07d5146c0b4ae6d0aa16f99
  designer_said: place_order/case.orders: confirmed in the package, from the CR place_order/case.orders, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 34a782ea4b9175867af6f5ffa252299a4aabbdaa98df813fbba768e685ea1b7c
  designer_said: place_order/case.already_ordered: confirmed in the package, from the CR place_order/case.already_ordered, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2f4a07a08e909e82c181d034795f16b0e2f1652370e8f6e19d464a67abcae267
  designer_said: place_order/case.unit_unknown: confirmed in the package, from the CR place_order/case.unit_unknown, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e6de69b1a8b9e6ac5d2c24bb5a378596a9b9c839f3c77a5d1129ca23a08bc0d2
  designer_said: pay_order/case.pays: confirmed in the package, from the CR pay_order/case.pays, testing.shop, pay_order/testing.defaults, pay_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d20daebfbe79f03096b2e65e7755da39b31de30e72fd3ce2b8558884791bba21
  designer_said: pay_order/case.not_awaiting_payment: confirmed in the package, from the CR pay_order/case.not_awaiting_payment, testing.shop, pay_order/testing.defaults, pay_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ff9268243cea525163455ea7d6770ab1dea37be8e2baba32544e13732ecea8c4
  designer_said: pick_order/case.picks: confirmed in the package, from the CR pick_order/case.picks, testing.shop, pick_order/testing.defaults, pick_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 15ac94b5bc9643b22ac95d1d60274824d77d974d403f96c02b821ad25cd939c1
  designer_said: pick_order/case.unpaid_not_picked: confirmed in the package, from the CR pick_order/case.unpaid_not_picked, testing.shop, pick_order/testing.defaults, pick_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8ad8ce4bf5839886d41613386762bb3fca5de4126fc0f9266e78cf61fa9f6506
  designer_said: ship_order/case.already_shipped: confirmed in the package, from the CR ship_order/case.already_shipped, testing.shop, ship_order/testing.defaults, ship_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b2b697f063fc21e75ef89222c428d0c5f2c2c554eacc863227f85a05c100b803
  designer_said: cancel_order/case.cancels: confirmed in the package, from the CR cancel_order/case.cancels, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2cfd07054d6e411271f90aa268c4dd9ef888f4976cfe118081b154c3f796d91d
  designer_said: cancel_order/case.paid_not_cancelled: confirmed in the package, from the CR cancel_order/case.paid_not_cancelled, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d758f474c653815c5c5b9eb6591f4b29e43528d32106cd419234967038721106
  designer_said: view_unit/case.views: confirmed in the package, from the CR view_unit/case.views, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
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
  answer_digest: 0c8fd3908f12dedc067fdbdffae11fda84eafb01b553ef3b4025f737ebfb8cd1
  designer_said: pick_order/case.shopper_may_not: confirmed in the package, from the CR pick_order/case.shopper_may_not, testing.shop, pick_order/testing.defaults, pick_order/testing.notation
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
  answer_digest: ada96e5390e7e9463161d235ea940c85235ae3aae0a05ae518dacda9423235ff
  designer_said: place_order/case.warehouse_may_not: confirmed in the package, from the CR place_order/case.warehouse_may_not, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4be287fc9a3cbc65350b0b0514297f5fa3545a85d8f3cee07ed72055786a4741
  designer_said: pay_order/case.shopkeeper_may_not: confirmed in the package, from the CR pay_order/case.shopkeeper_may_not, testing.shop, pay_order/testing.defaults, pay_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3d2979d3d80f0741a158aac3a7deb8b588cf2b8fec1ab705bd41d2aaaee46635
  designer_said: ship_order/case.shopper_may_not: confirmed in the package, from the CR ship_order/case.shopper_may_not, testing.shop, ship_order/testing.defaults, ship_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fa8e535e5ac315dbf1cdd3ce3613f911c228d1a16538e7e7d295f6ea4c68e4d5
  designer_said: cancel_order/case.warehouse_may_not: confirmed in the package, from the CR cancel_order/case.warehouse_may_not, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 715f3c410eb9c150045942e1bd5ef05179fd844101cdce8ad20d504784e3e8d8
  designer_said: view_unit/case.no_name: confirmed in the package, from the CR view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 27580394c8c87eb1b486b6312c1924a7789f5bf2f459325a677f8bb22441cbe4
  designer_said: record_customer/case.records: confirmed in the package, from the CR record_customer/case.records, testing.shop, record_customer/testing.defaults, record_customer/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 347d403ff7aafd7e0153895700744d4728910b133e17665f99764c3e10691269
  designer_said: record_customer/case.already_recorded: confirmed in the package, from the CR record_customer/case.already_recorded, testing.shop, record_customer/testing.defaults, record_customer/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b20b01f0267112853023b4c3ad6f3a97cf11aaf30bf57ed830c608152d5587de
  designer_said: record_customer/case.needs_wallet_address: confirmed in the package, from the CR record_customer/case.needs_wallet_address, testing.shop, record_customer/testing.defaults, record_customer/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4a3a2230fc99eed6503070ad2bc17197ea5cebfb28762b5af344fa4f481e276c
  designer_said: record_customer/case.shopper_may_not: confirmed in the package, from the CR record_customer/case.shopper_may_not, testing.shop, record_customer/testing.defaults, record_customer/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3b984da19d6cd09d0ea6fc3821df481e74cfe55a2c3d07af42d0fea358a35bc3
  designer_said: place_order/case.no_wallet: confirmed in the package, from the CR place_order/case.no_wallet, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 11df7cdf437037f545ae27da482a9e72e7e29fa9569b3ce6aed4361b71b73083
  designer_said: place_order/case.sells_again: confirmed in the package, from the CR place_order/case.sells_again, testing.shop, place_order/testing.defaults, place_order/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8e39884e1efb5b61e2004cf346ae166a6d303d0123446d23ae7553634f1c6200
  designer_said: add_item/case.lists (decision), add_item/case.needs_title (decision), add_item/case.price_in_pence (decision), add_item/case.title_in_use (decision), add_unit/case.on_shelf (decision), add_unit/case.item_not_listed (decision), add_unit/case.barcode_in_use (decision), add_unit/case.needs_barcode (decision), place_order/case.orders (decision), place_order/case.already_ordered (decision), place_order/case.unit_unknown (decision), pay_order/case.pays (decision), pay_order/case.not_awaiting_payment (decision), pick_order/case.picks (decision), pick_order/case.unpaid_not_picked (decision), ship_order/case.already_shipped (decision), cancel_order/case.cancels (decision), cancel_order/case.paid_not_cancelled (decision), view_unit/case.views (decision), view_unit/case.unit_unknown (decision), add_item/case.shopper_may_not (decision), pick_order/case.shopper_may_not (decision), add_unit/case.shopper_may_not (decision), place_order/case.warehouse_may_not (decision), pay_order/case.shopkeeper_may_not (decision), ship_order/case.shopper_may_not (decision), cancel_order/case.warehouse_may_not (decision), view_unit/case.no_name (decision), record_customer/case.records (decision), record_customer/case.already_recorded (decision), record_customer/case.needs_wallet_address (decision), record_customer/case.shopper_may_not (decision), place_order/case.no_wallet (decision), place_order/case.sells_again (decision): confirmed in the package, from the CR add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; cancel_order/case.cancels, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation; cancel_order/case.paid_not_cancelled, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation; cancel_order/case.warehouse_may_not, testing.shop, cancel_order/testing.defaults, cancel_order/testing.notation; pay_order/case.not_awaiting_payment, testing.shop, pay_order/testing.defaults, pay_order/testing.notation; pay_order/case.pays, testing.shop, pay_order/testing.defaults, pay_order/testing.notation; pay_order/case.shopkeeper_may_not, testing.shop, pay_order/testing.defaults, pay_order/testing.notation; pick_order/case.picks, testing.shop, pick_order/testing.defaults, pick_order/testing.notation; pick_order/case.shopper_may_not, testing.shop, pick_order/testing.defaults, pick_order/testing.notation; pick_order/case.unpaid_not_picked, testing.shop, pick_order/testing.defaults, pick_order/testing.notation; place_order/case.already_ordered, testing.shop, place_order/testing.defaults, place_order/testing.notation; place_order/case.no_wallet, testing.shop, place_order/testing.defaults, place_order/testing.notation; place_order/case.orders, testing.shop, place_order/testing.defaults, place_order/testing.notation; place_order/case.sells_again, testing.shop, place_order/testing.defaults, place_order/testing.notation; place_order/case.unit_unknown, testing.shop, place_order/testing.defaults, place_order/testing.notation; place_order/case.warehouse_may_not, testing.shop, place_order/testing.defaults, place_order/testing.notation; record_customer/case.already_recorded, testing.shop, record_customer/testing.defaults, record_customer/testing.notation; record_customer/case.needs_wallet_address, testing.shop, record_customer/testing.defaults, record_customer/testing.notation; record_customer/case.records, testing.shop, record_customer/testing.defaults, record_customer/testing.notation; record_customer/case.shopper_may_not, testing.shop, record_customer/testing.defaults, record_customer/testing.notation; ship_order/case.already_shipped, testing.shop, ship_order/testing.defaults, ship_order/testing.notation; ship_order/case.shopper_may_not, testing.shop, ship_order/testing.defaults, ship_order/testing.notation; testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation; view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.views, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 210bc43f58e6e277dd6572cfabaca3f439073e5303f7b12e5b4963068d4fe37e
  designer_said: listener.ship_when_paid: confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_paid, ship_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 6f633341b6414dc916a9f4db63d8e03f1888703d40812c99bd504d405ecc4389
  designer_said: listener.ship_when_picked: confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_picked, ship_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 3ff6ab9058a682e29f4a070e3a5990e6672ae0a5f71f0a2e060b2fb12c14c18e
  designer_said: listener.ship_when_paid (decision), listener.ship_when_picked (decision): confirmed in the package, from the CR policy.order_events, policy.ship_waits_for_pick, event.order_paid, ship_order/input.start; policy.order_events, policy.ship_waits_for_pick, event.order_picked, ship_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 88119c0ec0a29409b4f20ff465c20c50920abe4c7a3184924c42837409848626
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR policy.unpaid_waits, setting.payment_wait, cancel_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: a41c0f5c8b7d60c44e4c50420d703971edc7d5401ea69a3fa3fd62dc15e1fb0a
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR policy.unpaid_waits, setting.payment_wait, cancel_order/input.start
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
  answer_digest: 7a390d86abde2c777da3869384d554a15c30a2d2c21accefeab676fae16dc7dc
  designer_said: lifecycle.unit (decision), record.unit (decision): confirmed in the package, from the CR record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, policy.same_record; record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, transition.add_unit, transition.order, transition.pay, transition.pick, transition.ship, transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 0922da547b78c035b62709d345605bb1467849dee211dc45abd5ea109e29daad
  designer_said: lifecycle.customer (decision), record.customer (decision): confirmed in the package, from the CR record.customer.wallet_address, policy.same_record; record.customer.wallet_address, transition.record_customer, record.customer.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 240bbc2af970c5afcb358c2b49f792e68ea93337e38e3405501ef2f227e0d76b
  designer_said: lifecycle.item (decision), record.item (decision), lifecycle.unit (decision), record.unit (decision), lifecycle.customer (decision), record.customer (decision): confirmed in the package, from the CR record.customer.wallet_address, policy.same_record; record.customer.wallet_address, transition.record_customer, record.customer.stage; record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage; record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, policy.same_record; record.unit.barcode, record.unit.item, record.unit.stage, record.unit.customer, policy.unit_stages, transition.add_unit, transition.order, transition.pay, transition.pick, transition.ship, transition.cancel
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
  answer_digest: e5f2cab269eb421c3432fac36cef4d5eedb512ce6787184eb319eb325261afee
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_names
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 1af2e82fc363f1bdc80877a4381388fad8ba2b048742c14fc761a780f356385a
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, privacy.no_names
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
  answer_digest: 6aec17df55257faacac36851a6c832911be747b853bcdc624558c134189b781b
  designer_said: term.shelf: confirmed in the package, from the CR term.shelf
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8f4654ed6ccb75f6295f2150cd908bb0fc3be2c216a39170846518eba3bfb015
  designer_said: term.order: confirmed in the package, from the CR term.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 3f55b6afd01f32f7e10a862e31de3e66a5c4ec0f71e3b0f44e8c3136203b3261
  designer_said: term.stage: confirmed in the package, from the CR term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 028a8389beb6510beba821df8279b9ff3a7d978c9906d45992e7f72cb13a97a5
  designer_said: term.shopkeeper: confirmed in the package, from the CR term.shopkeeper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 678975fb00410f4da7695fe08fb0bbfb00ac2781d5da8dee7b70dae763ff7684
  designer_said: term.customer: confirmed in the package, from the CR term.customer
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 43476cd7dd9aa7b523b9e5b3c2e2f69d6d3718b1248a04c2966a1f1efa62db60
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
  answer_digest: a777f1037b38897378d516ba7addb842d4499d4f7f1c06d680570c3beaad731f
  designer_said: term.wallet_address: confirmed in the package, from the CR term.wallet_address
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4f8ffb0ae8eab6b3303f8dfdb9e33e8bb7d5572f09cfa094c6c66f2b8548b216
  designer_said: term.shopper: confirmed in the package, from the CR term.shopper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 0bd8b0674f8fc409d03366b9d36b5c5b3fb77c4415c4f43bc526da3af1a3aa18
  designer_said: term.catalog (decision), term.item (decision), term.title (decision), term.price (decision), term.unit (decision), term.barcode (decision), term.shelf (decision), term.order (decision), term.stage (decision), term.shopkeeper (decision), term.customer (decision), term.warehouse (decision), term.activity_trail (decision), term.debug_log (decision), term.wallet_address (decision), term.shopper (decision): confirmed in the package, from the CR term.activity_trail; term.barcode; term.catalog; term.customer; term.debug_log; term.item; term.order; term.price; term.shelf; term.shopkeeper; term.shopper; term.stage; term.title; term.unit; term.wallet_address; term.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
