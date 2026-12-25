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
- question: P-2
  cr: 1
  answer_digest: cf5bd0a3fc35bd0d6f76ebeaae5c74f11b89a17bb98453b1d849702846946581
  designer_said: profile.problem: confirmed in the package, from the CR CR_1:scope.change, CR_1:scope.later, CR_1:scope.empty_store
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 4239396fc60450149a20fb742c296613bc2603325d0b6a0b95de5fb5123c1324
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 7956209832983e8014b2e2237a9ea3ed395a926967c1a65464d42772e7a756c0
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 7e80081a09d90bae6d20cfa3336cf407222b061cb4d9d293c466861cb578a328
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 260a6d46598d3abbdbc9088f0755f4346fadcf0d686810bd401bc7fbfae1d5e2
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: db54aa2f852391f3d535326a50f15ef59504a8b6fa0e5d170656a473309d1bee
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ae13bacf8dabc63eeb083580ac832a3d98048036cbe0f77349cbd5b7bf95ecf9
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 03fff7cbd21a38f6be8ec801dee7619225db5260063343155c16bec0ed7633ec
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 83f3f027e5bdaca4e2bf61f0ead31edeeb69fa21b0aad4b4de06bef24ca5fc87
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 7b02b4af97a6e206a5dcc802db31fb336dd5f06953dfcfb994b5ca16e1e83e9b
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 5969108045623bbb1c195d046ebdb8f3beb0f5b0dd1107ea33e9344ea7637327
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: d376f3c0ebc9bfc94444e44a94d7fbd530f59e9a3bf1741557d47f3003ae2897
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 46e06fc5107a69263555c3597ba7c3348fc84a9fa40a3d881e0e343826c85dae
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 36519393d134ff0a66c64da092506dc5b9075390500ab3ea68ce698084ed6936
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision): confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel; CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire; CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record; CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders; CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out; CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay; CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick; CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order; CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick; CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages; policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 1
  answer_digest: ba2f27caee0c6839350fc791b7b354b5b9c215745cde434c4a2f6f98f3a14fc5
  designer_said: profile.application_support: confirmed in the package, from the CR CR_1:workflow.list_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 1
  answer_digest: 6882f7822912a478f5bcba3e9581faba10a7c08999a401cf3a4b15ada0823fd8
  designer_said: profile.application_support: confirmed in the package, from the CR CR_1:workflow.list_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: b1f7c4459691e028d468ac2f55513ff8e242d71a50621a507b00fecd5f1718e2
  designer_said: actor.shopkeeper: confirmed in the package, from the CR actor.shopkeeper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 61768e64075334c1a2ae87993d0af424ffb6371e5c35a96be4592eea77caf686
  designer_said: actor.shopper: confirmed in the package, from the CR CR_1:actor.shopper, CR_1:policy.roles, CR_1:term.shopper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: a1c94fc9db79f78179e826fc97c3dc2d00f0d3625c167264ba2e6520653d354f
  designer_said: actor.warehouse: confirmed in the package, from the CR actor.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 7f90a8e2ce7f82d9019ae452f7fd912b4807f7f28cbd731892e41d9fe71d7f07
  designer_said: actor.shopkeeper (decision), actor.shopper (decision), actor.warehouse (decision): confirmed in the package, from the CR CR_1:actor.shopper, CR_1:policy.roles, CR_1:term.shopper; actor.shopkeeper; actor.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c37e191cd6e75da5fec6342079ad06883b531c33fb74019539e28928bb417f75
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 0abbdef3f4e768272b48991a8310651eb82ca8188ef46befa6330b6dd4561567
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8769dccae1ec9c2a4fe398df4ced26ffb7265ff160488d988ad4cb19fb005ef0
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: c440d6e9fe21add0dfab944249a72260e7806400b45374ffb7bbed9c35e14ec6
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: fa5827e8964de5e78949890096a3f9ac22db7b12c85927c38c95279f083aa213
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: b26bfafb2a438bddeaffc6357752d84d664f889f2cff90e03749053466b9226f
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 6bf8604d154b70c19c38d2bfc5150ca6f2a24d887cb3461f582e1c3f7d8c0fab
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: f6fc7e0a8168624c20efd234bd300012b4871743ae3b7d0c0c376bf9e89b2fa0
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a28f60450531a635b533daebcda93feb1dd1bc843bb38a27d8f6cfad500decd4
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 0de842aba248f7bdced7bb2d7b8a460a96306ebc63d61a1738179156d91d0dad
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 6951a78cc1f3fff5bf9299db4fb1b6311716db7e5d9db3b64d26d202b13c4f03
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: cfefddc79843cc97914cf650d54b0e3d67ae854b74a214b965c17ebb034727b5
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 66e31968359b9c085377832b2a483d0d43ca67b266d4b883f9fc0606f38147d4
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision): confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel; CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire; CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record; CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders; CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out; CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay; CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick; CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order; CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick; CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages; policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 96041112e1a4cf533feaf3fc3b91019e076d227e519f2488b5c3170828130e99
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 5b13336810600a83c3229884c50fa95ad0d45f4035087b27ee56155966498d89
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 8ad4a468c0e952fc62358db60482d30d77a117c6b19c0cfaf816d4e836a8b519
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 084b72b97f7fb43d57d10eccab5498e34f80b1ac8ec23fa4e525021e5ff94a3d
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 6e92b66fe1e531d8b288a25c63a93cea6bd729f3d8119277a298abdd3378a20c
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 01abde975e0da38c429c5ce02bbf32855542913ca5de44592e44e10b283136d1
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 4a08f27fd3bc22973c04982c7a526fdd7220585dbfdebe3f344ec5403d9ae1ec
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 1555999dfe432d0e8b09eb645ad675ab7e5d149e98d146acb2db713411799384
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 435f34d9f95d3a3d11cd116062b6be0a3541fe298b04eb79135729bf8d1be3ad
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 646c9652594ad1f4ba5040ca8d98d0c1bedd8df4e387ab6508c558d77942dd24
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: d994fba2bebb11a6152033584eb7083262d8844f20a1fcf0d47b4371e60ea17c
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 7e4fd79ee36d6ed08b3813b78c8769dc60c5279cd29a0863949c699f6cb193fc
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 053b1bea9d239d945623896d78ed31147465c5ecdb8c3f45765f3ae2dd27977d
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision): confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel; CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire; CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record; CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders; CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out; CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay; CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick; CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order; CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick; CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages; policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 258684f86893161e183312597d2db75f01d2da2cdb1a1bf44634282e1a9e3694
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 8d315bee32a0b9dea9b118eb7a6a58e216bdfcd874a7beacc4d88c69ba2c334b
  designer_said: profile.federations: confirmed in the package, from the CR CR_1:scope.federation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 565f5594d1b9a78d3467e7afa739d549c127585f9ae963ede6f933dff25e1f61
  designer_said: workflow.add_item: confirmed in the package, from the CR policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: d97f20adc624364078767d6205697d7ec6bef9a96bc7161a7bed03c1a41dbfdb
  designer_said: workflow.add_unit: confirmed in the package, from the CR policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 651d26f7b8fd72be98ed35b39eff3d24724e4eea27d5131866913f3e194dd600
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 53b5de5b29a16cf3ad3640454e58c800bf24bac00a42582e484930ea3c456545
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: f56c5e3fb899d6f6b4953b2db401c34e72d2e37cbbee802ada74a292ebe6b2c5
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: d15cfa236811127ab5a3ccc6d99e724aa3e62e8db65f8bf56dfa150753758a1b
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 5e46e6dbcd7076b4e9b06ef4684d90341796823c40e55dd45922c6038399ba1f
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: ead9c8892f3065fd9258939e803f00f2586bc47e635a9db72b29de66c8e8c06b
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 54e15eea53d7232a869996870431a88b8cd6f6fbd3902b0d2138a0f7b2c62eb3
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 5560f7be798a0046c1c2692719cfe24b4c11a3e891f64a2dea2bcb8ef222dfa3
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: abc5e9d9369456abf052ee0ffce2e0b6446169db96fc11437050e251a43dced8
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: caa5006f6b7dd4c0ca9b666cba5ebb87711ec39cd2a718d3f7c45b5a38fcb527
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 652e80c04b895fae2efaa2a8b91b65e13cdaef6a1d5cacfd9a572c02ce95938d
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision): confirmed in the package, from the CR CR_1:workflow.cancel_order, CR_1:cancel_order/input.start, CR_1:cancel_order/order, CR_1:cancel_order/rule.permission, CR_1:cancel_order/step.delete, CR_1:cancel_order/end.cancelled, CR_1:cancel_order/end.unknown, CR_1:cancel_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.cancel; CR_1:workflow.expire_order, CR_1:expire_order/input.start, CR_1:expire_order/order, CR_1:expire_order/rule.permission, CR_1:expire_order/step.delete, CR_1:expire_order/end.expired, CR_1:expire_order/end.unknown, CR_1:expire_order/end.not_awaiting, CR_1:policy.unpaid_waits, CR_1:transition.expire; CR_1:workflow.join_shop, CR_1:join_shop/input.start, CR_1:join_shop/rule.permission, CR_1:join_shop/step.keep, CR_1:join_shop/end.joined, CR_1:join_shop/end.already_joined, CR_1:transition.join, CR_1:scope.join_replaces_record; CR_1:workflow.list_my_orders, CR_1:list_my_orders/input.start, CR_1:list_my_orders/stage, CR_1:list_my_orders/rule.permission, CR_1:list_my_orders/step.list, CR_1:list_my_orders/end.listed, CR_1:policy.own_orders; CR_1:workflow.list_orders, CR_1:list_orders/input.start, CR_1:list_orders/stage, CR_1:list_orders/rule.permission, CR_1:list_orders/step.list, CR_1:list_orders/end.listed, CR_1:privacy.no_reference_out; CR_1:workflow.pay_order, CR_1:pay_order/input.start, CR_1:pay_order/order, CR_1:pay_order/rule.permission, CR_1:pay_order/step.pay, CR_1:pay_order/end.paid, CR_1:pay_order/end.unknown, CR_1:pay_order/end.not_awaiting, CR_1:policy.own_orders, CR_1:transition.pay; CR_1:workflow.pick_order, CR_1:pick_order/input.start, CR_1:pick_order/order, CR_1:pick_order/rule.permission, CR_1:pick_order/step.pick, CR_1:pick_order/end.picked, CR_1:pick_order/end.unknown, CR_1:pick_order/end.not_paid, CR_1:transition.pick; CR_1:workflow.place_order, CR_1:place_order/input.start, CR_1:place_order/unit, CR_1:place_order/rule.permission, CR_1:place_order/step.create, CR_1:place_order/end.placed, CR_1:place_order/end.not_stocked, CR_1:place_order/end.already_ordered, CR_1:policy.own_orders, CR_1:transition.order; CR_1:workflow.ship_order, CR_1:ship_order/input.start, CR_1:ship_order/order, CR_1:ship_order/rule.permission, CR_1:ship_order/step.ship, CR_1:ship_order/end.shipped, CR_1:ship_order/end.unknown, CR_1:ship_order/end.not_picked, CR_1:transition.ship, CR_1:policy.ship_waits_for_pick; CR_1:workflow.view_unit, CR_1:view_unit/step.show, CR_1:policy.unit_stages; policy.check_order, add_item/input.start, add_item/title, add_item/price, add_item/rule.permission, add_item/rule.has_title, add_item/rule.price_in_pence, add_item/rule.title_in_use, add_item/end.listed, workflow.add_item, add_item/step.list; policy.check_order, add_unit/input.start, add_unit/item, add_unit/barcode, add_unit/rule.permission, add_unit/rule.has_barcode, add_unit/rule.item_not_listed, add_unit/rule.barcode_in_use, add_unit/end.on_shelf, workflow.add_unit, add_unit/step.shelve
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 45b9b3ed90a4f3b4d0a363250b2cb8e5fb4a383736229ba8c9cffce1abfcf4a9
  designer_said: add_item/rule.has_title: confirmed in the package, from the CR add_item/title, add_item/rule.has_title
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 561117530185b6ac3bc755b7f6a8917fad40f76fdcb8c574f88c954a145b2094
  designer_said: add_item/rule.price_in_pence: confirmed in the package, from the CR add_item/price, add_item/rule.price_in_pence
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 532ecb655cc77376030df4bcb17d10f3410bb4c43fe4910e80e0839db74936e4
  designer_said: add_unit/rule.has_barcode: confirmed in the package, from the CR add_unit/barcode, add_unit/rule.has_barcode
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 1
  answer_digest: 87bd5aa2fa7e9c1e027980fccf8b5a0d1e69cb572e0aed78b2ec283d46b31fd0
  designer_said: add_item/rule.has_title (decision), add_item/rule.price_in_pence (decision), add_unit/rule.has_barcode (decision): confirmed in the package, from the CR add_item/price, add_item/rule.price_in_pence; add_item/title, add_item/rule.has_title; add_unit/barcode, add_unit/rule.has_barcode
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: ee8490682b1cac4d623f1f377656ca84f0afbae85abb4e866a5216a91cf187bf
  designer_said: event.item_added: confirmed in the package, from the CR policy.order_events, event.item_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 705e4b91eaa890e23eea7c8ee6c618e40fce9822cb3ad8a16d29b018c314b611
  designer_said: event.unit_added: confirmed in the package, from the CR policy.order_events, event.unit_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: d40356629248fe4b9c411c2e7e476e9ef108a7d0cf88358c6859c937cd0d7949
  designer_said: event.order_placed: confirmed in the package, from the CR CR_1:event.order_placed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 60205b93a3497c6ce8e55746c9ffd3c7512b57bcc92fb7be49efef6256322618
  designer_said: event.order_paid: confirmed in the package, from the CR CR_1:event.order_paid
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 221a5a8483f62cbbcf6212372b4b1a4fccfc993c05d6edb1bb05b7509f65fbca
  designer_said: event.order_picked: confirmed in the package, from the CR CR_1:event.order_picked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 913fb36d947bf11d2bbf04e277afb466891b1a3b297fd320e6811a8be91ba9ac
  designer_said: event.order_shipped: confirmed in the package, from the CR CR_1:event.order_shipped
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: a0bab7f667a94f84b8511985da505b82310a4bfa277d47257e0970ce7bb85665
  designer_said: event.order_cancelled: confirmed in the package, from the CR CR_1:event.order_cancelled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: d56f5e26803602914c4d2f349878252bd975462e3ba664d68abb08ccc67cc1c9
  designer_said: event.unit_viewed: confirmed in the package, from the CR policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 2aff3910091c6a347d1d76a89dc02c57bc3a6a17b4b378b8c7a166aab3f73e48
  designer_said: event.shop_joined: confirmed in the package, from the CR CR_1:event.shop_joined
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: bd2cc60952f7af28e92affb1d59b29baf6bd21878bf14786282a978abc9ee426
  designer_said: event.order_expired: confirmed in the package, from the CR CR_1:event.order_expired
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 0470897638a140874e63d6e79c66f8d86b69e564c6dab7de25342cd051d24776
  designer_said: event.orders_listed: confirmed in the package, from the CR CR_1:event.orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: da38b66132e0922735621558e826311f0e99c358b905fb5ccfe08753a60e053c
  designer_said: event.my_orders_listed: confirmed in the package, from the CR CR_1:event.my_orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 711218b7025c98ef97756a4e61af742d547dfd4c9ecfbfde8a1c53205e9261a6
  designer_said: event.item_added (decision), event.unit_added (decision), event.order_placed (decision), event.order_paid (decision), event.order_picked (decision), event.order_shipped (decision), event.order_cancelled (decision), event.unit_viewed (decision), event.shop_joined (decision), event.order_expired (decision), event.orders_listed (decision), event.my_orders_listed (decision): confirmed in the package, from the CR CR_1:event.my_orders_listed; CR_1:event.order_cancelled; CR_1:event.order_expired; CR_1:event.order_paid; CR_1:event.order_picked; CR_1:event.order_placed; CR_1:event.order_shipped; CR_1:event.orders_listed; CR_1:event.shop_joined; policy.order_events, event.item_added; policy.order_events, event.unit_added; policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f040e9ffb2b1e08c2189aefc8ae68b095f6b1faa19adf3a66dbde1786d7293e1
  designer_said: add_item/case.lists: confirmed in the package, from the CR testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f6b4b70ff66980b5875689cc2b3359055ee144537101b38920d2e288f3c590f7
  designer_said: add_item/case.needs_title: confirmed in the package, from the CR add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 45bbdac26d07730c3acbc6ddc1db7c9b77cbdf7c11a3031efc7f892dafb15f8c
  designer_said: add_item/case.price_in_pence: confirmed in the package, from the CR add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 75f97f65a1f09769b58ce3b70f4ddfaa14d8d945fbe93952818686dc97216407
  designer_said: add_item/case.title_in_use: confirmed in the package, from the CR add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cafd358dc5884698e41fd9935e25b8111a826ffc6439389b46674f5e1f8bbfe8
  designer_said: add_unit/case.on_shelf: confirmed in the package, from the CR add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0905fb367ef754d586e6bb9b580d2d2c1308c8ebc66b13896c49bc23a34b1d9d
  designer_said: add_unit/case.item_not_listed: confirmed in the package, from the CR add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f097904e98dd3be656a2e96e8601394cbb01eaec1bfb669a1e037c1280ac702c
  designer_said: add_unit/case.barcode_in_use: confirmed in the package, from the CR add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f094c9343c2f961efd771c35c6b42e85900def90fb6d5c0743828cc3c9ad31ba
  designer_said: add_unit/case.needs_barcode: confirmed in the package, from the CR add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8c4c75f4a224f4905fab627ccb127fe84f1e546e692b959a3c92ca9bc8f94c50
  designer_said: place_order/case.orders: confirmed in the package, from the CR CR_1:place_order/case.orders, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 809987dc852e254bc7cc1c27e4f389f8c5c31d83bdc93c3504fd8e136ce85777
  designer_said: place_order/case.already_ordered: confirmed in the package, from the CR CR_1:place_order/case.already_ordered, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2459569a1cde0d8c2345d25b86ac7054396cf7abde058287c14ffa7e68877dc3
  designer_said: place_order/case.unit_unknown: confirmed in the package, from the CR CR_1:place_order/case.unit_unknown, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 70113f67fd95e488e2be278b160704773aa96af3cf3736f8ea072f982b396117
  designer_said: pay_order/case.pays: confirmed in the package, from the CR CR_1:pay_order/case.pays, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 722a45a7c2b85b07d0a01f4ec8a03f7d6523318f39ae2c1f4d8dbb510b0bc39b
  designer_said: pay_order/case.not_awaiting_payment: confirmed in the package, from the CR CR_1:pay_order/case.not_awaiting_payment, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 58dfd0b21c0c55e7829af2c27ee9ac6fbc92293b14a602a1792a909fb5cd71ca
  designer_said: pick_order/case.picks: confirmed in the package, from the CR CR_1:pick_order/case.picks, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b59968ff0e9a713e55aa8377def2f190ec0e8de8209f032afd209f1d627ba814
  designer_said: pick_order/case.unpaid_not_picked: confirmed in the package, from the CR CR_1:pick_order/case.unpaid_not_picked, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e32f5d247b09b78ca8f0495dc6e6ffbc00ba5f757e99e80fa5c9811cc5ef3fd5
  designer_said: ship_order/case.already_shipped: confirmed in the package, from the CR CR_1:ship_order/case.already_shipped, CR_1:testing.references, CR_1:ship_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8030cc35b66ae39e23538028d62628c5414975846a90aaf9ea6bf1093e8e964b
  designer_said: cancel_order/case.cancels: confirmed in the package, from the CR CR_1:cancel_order/case.cancels, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 409ab280ab3269b7bca4b590f7c364af0cbd279c02199e7dd795b9db2bc97991
  designer_said: cancel_order/case.paid_not_cancelled: confirmed in the package, from the CR CR_1:cancel_order/case.paid_not_cancelled, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0ae3902b8c715d3c4a2394209854831c141879d18cf337c67a5ea02935b50424
  designer_said: view_unit/case.views: confirmed in the package, from the CR CR_1:view_unit/case.views, CR_1:testing.references, CR_1:view_unit/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b3423b99e03cbbb0f0a9187eb2e07d78d1715974798516c910265825ad667902
  designer_said: view_unit/case.unit_unknown: confirmed in the package, from the CR view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 727fe66c2f256ae01f7ff4d5611f0cf3de9977378c0931a0d316bcc601635e5e
  designer_said: add_item/case.shopper_may_not: confirmed in the package, from the CR add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bb71dfdec840d6c7a1ffb1fa555711c10438c729df25010ab3865508adc41dfb
  designer_said: pick_order/case.shopper_may_not: confirmed in the package, from the CR CR_1:pick_order/case.shopper_may_not, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cf12c1ad220dda9a6402a38786afee31b541b9f461d42d7c6ca8995f9fb53ab1
  designer_said: add_unit/case.shopper_may_not: confirmed in the package, from the CR add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 73b6fcf9dd5b6b2c85f9f11d719ccb048b6230210fb53693de606e4b9ccdbe14
  designer_said: place_order/case.warehouse_may_not: confirmed in the package, from the CR CR_1:place_order/case.warehouse_may_not, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9fcbead6b138e9785d282d774a57955a700c03746dd510bdaea3bf26f8139f1a
  designer_said: ship_order/case.shopper_may_not: confirmed in the package, from the CR CR_1:ship_order/case.shopper_may_not, CR_1:testing.references, CR_1:ship_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 715f3c410eb9c150045942e1bd5ef05179fd844101cdce8ad20d504784e3e8d8
  designer_said: view_unit/case.no_name: confirmed in the package, from the CR view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bda276b541474ddb161eb8aaa38a2a76d6a9ead8b0159a10f24d78a6c0871fa1
  designer_said: place_order/case.sells_again: confirmed in the package, from the CR CR_1:place_order/case.sells_again, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4954591a6c8641497a57e69cc5085e5942ab9a3a04491d40491fc4e97ea2d7b4
  designer_said: join_shop/case.joins: confirmed in the package, from the CR CR_1:join_shop/case.joins, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 27c27ccb903e37673961ec58fec44c261b41d060390b97e3ca9c355391eddc40
  designer_said: join_shop/case.joins_once: confirmed in the package, from the CR CR_1:join_shop/case.joins_once, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ec4aa18eac85f463c7c1d6b139308ce7807d00195324ae2f31c4fa6f2dec7656
  designer_said: join_shop/case.no_wallet: confirmed in the package, from the CR CR_1:join_shop/case.no_wallet, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0997baedd06487e86f8871ee0e03fbe7a7cde0d143a479c55746bc573c24c631
  designer_said: join_shop/case.shopkeeper_may_not: confirmed in the package, from the CR CR_1:join_shop/case.shopkeeper_may_not, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c3534d52b4bbf4516826688b46a4facaa178efe8bedfc8765833f71bf3d83e2e
  designer_said: place_order/case.not_joined: confirmed in the package, from the CR CR_1:place_order/case.not_joined, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ccda327c6eca798f16ebccc07d55d81111d2a1d10e466610e937d252529e3074
  designer_said: join_shop/case.second_person: confirmed in the package, from the CR CR_1:join_shop/case.second_person, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3d5b29e27aa8a6838044eec299858e0554606ff4ffff17e11c6f45d8e6062289
  designer_said: pay_order/case.another_customer: confirmed in the package, from the CR CR_1:pay_order/case.another_customer, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 714d7319a7ce50c55f7a6ab2b21545549e8cfb2a0843fb3c3647392465c5d91c
  designer_said: cancel_order/case.another_customer: confirmed in the package, from the CR CR_1:cancel_order/case.another_customer, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fca66bf95e17c299b73a05c60574cef7aa7ff18c5f3dfa311500e0229b76a564
  designer_said: cancel_order/case.not_joined: confirmed in the package, from the CR CR_1:cancel_order/case.not_joined, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: cd4e3864f0d417914ebb9c5200cdc21d250d71e7bd9f4898e06f5b29275e8108
  designer_said: pay_order/case.not_joined: confirmed in the package, from the CR CR_1:pay_order/case.not_joined, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d40af7e51976b3aada6d76b3ff2b9a4016689e4a7d4c80cc9352dbf25bb428cc
  designer_said: expire_order/case.shopkeeper_expires: confirmed in the package, from the CR CR_1:expire_order/case.shopkeeper_expires, CR_1:testing.references, CR_1:expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: eb263dd5be6926da7027f01ef55956181a3958126386321153d1e9594740e245
  designer_said: expire_order/case.customer_may_not: confirmed in the package, from the CR CR_1:expire_order/case.customer_may_not, CR_1:testing.references, CR_1:expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 910fc37d558d7ace570ead19dfb288bd0778457fea265a5ed407a22285924453
  designer_said: list_orders/case.warehouse_lists: confirmed in the package, from the CR CR_1:list_orders/case.warehouse_lists, CR_1:testing.references, CR_1:list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4de59adb3dac2c43825397eaecb028ca2a223133d1b7acdb283bd10daeb37f72
  designer_said: list_orders/case.customer_may_not: confirmed in the package, from the CR CR_1:list_orders/case.customer_may_not, CR_1:testing.references, CR_1:list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 324ff795051a1d82a21e80c14792c79ee1a0883cee9abde9e8e142564ba22079
  designer_said: list_my_orders/case.lists: confirmed in the package, from the CR CR_1:list_my_orders/case.lists, CR_1:testing.references, CR_1:list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3b6dec6a6b9a0be86794a30f9ca1dfe7788aacba646a8ddac276c6c93df77e6c
  designer_said: list_my_orders/case.not_joined: confirmed in the package, from the CR CR_1:list_my_orders/case.not_joined, CR_1:testing.references, CR_1:list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ec43b223fe475e3585e90a1dea3c4e389dbbb40276f9b390eba25d686f103dee
  designer_said: add_item/case.lists (decision), add_item/case.needs_title (decision), add_item/case.price_in_pence (decision), add_item/case.title_in_use (decision), add_unit/case.on_shelf (decision), add_unit/case.item_not_listed (decision), add_unit/case.barcode_in_use (decision), add_unit/case.needs_barcode (decision), place_order/case.orders (decision), place_order/case.already_ordered (decision), place_order/case.unit_unknown (decision), pay_order/case.pays (decision), pay_order/case.not_awaiting_payment (decision), pick_order/case.picks (decision), pick_order/case.unpaid_not_picked (decision), ship_order/case.already_shipped (decision), cancel_order/case.cancels (decision), cancel_order/case.paid_not_cancelled (decision), view_unit/case.views (decision), view_unit/case.unit_unknown (decision), add_item/case.shopper_may_not (decision), pick_order/case.shopper_may_not (decision), add_unit/case.shopper_may_not (decision), place_order/case.warehouse_may_not (decision), ship_order/case.shopper_may_not (decision), view_unit/case.no_name (decision), place_order/case.sells_again (decision), join_shop/case.joins (decision), join_shop/case.joins_once (decision), join_shop/case.no_wallet (decision), join_shop/case.shopkeeper_may_not (decision), place_order/case.not_joined (decision), join_shop/case.second_person (decision), pay_order/case.another_customer (decision), cancel_order/case.another_customer (decision), cancel_order/case.not_joined (decision), pay_order/case.not_joined (decision), expire_order/case.shopkeeper_expires (decision), expire_order/case.customer_may_not (decision), list_orders/case.warehouse_lists (decision), list_orders/case.customer_may_not (decision), list_my_orders/case.lists (decision), list_my_orders/case.not_joined (decision): confirmed in the package, from the CR CR_1:cancel_order/case.another_customer, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:cancel_order/case.cancels, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:cancel_order/case.not_joined, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:cancel_order/case.paid_not_cancelled, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:expire_order/case.customer_may_not, CR_1:testing.references, CR_1:expire_order/testing.defaults; CR_1:expire_order/case.shopkeeper_expires, CR_1:testing.references, CR_1:expire_order/testing.defaults; CR_1:join_shop/case.joins, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.joins_once, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.no_wallet, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.second_person, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.shopkeeper_may_not, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:list_my_orders/case.lists, CR_1:testing.references, CR_1:list_my_orders/testing.defaults; CR_1:list_my_orders/case.not_joined, CR_1:testing.references, CR_1:list_my_orders/testing.defaults; CR_1:list_orders/case.customer_may_not, CR_1:testing.references, CR_1:list_orders/testing.defaults; CR_1:list_orders/case.warehouse_lists, CR_1:testing.references, CR_1:list_orders/testing.defaults; CR_1:pay_order/case.another_customer, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.not_awaiting_payment, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.not_joined, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.pays, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pick_order/case.picks, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:pick_order/case.shopper_may_not, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:pick_order/case.unpaid_not_picked, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:place_order/case.already_ordered, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.not_joined, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.orders, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.sells_again, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.unit_unknown, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.warehouse_may_not, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:ship_order/case.already_shipped, CR_1:testing.references, CR_1:ship_order/testing.defaults; CR_1:ship_order/case.shopper_may_not, CR_1:testing.references, CR_1:ship_order/testing.defaults; CR_1:view_unit/case.views, CR_1:testing.references, CR_1:view_unit/testing.defaults; add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation; view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: f0bd8d64f3e66aefe48bb4be69afb4211fccfa67f8b96ac81a522692c287f590
  designer_said: listener.ship_when_paid: confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: fcd5a9bbaa0c6cbfb73c4b6873cf6d3c58fad50544170d7e51f19625b4af17f8
  designer_said: listener.ship_when_picked: confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: b26bfdfdafb08930b88b3250f875dc1c9585a4d75ddb2d820180408bdf3f5875
  designer_said: listener.ship_when_paid (decision), listener.ship_when_picked (decision): confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: 9e3d0134328502081038a05ae6099a3729f2ff539f6c364ef710e616daf84fb4
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR CR_1:policy.unpaid_waits, CR_1:expire_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: e1b08b2b6f5a0c16537f873625e4dec402eb4103e6bca791a5fd75fbad9c1360
  designer_said: deadline.unpaid_order: confirmed in the package, from the CR CR_1:policy.unpaid_waits, CR_1:expire_order/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 94447fe678d354e10a1d02c181b59858465f7fe534ec7dfa1c2e2fd80c75e917
  designer_said: lifecycle.item (decision), record.item (decision): confirmed in the package, from the CR record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 5a6d3c9fb21430aa6afad3f07584a096033c03a2042c54d52b9aa6a6db0eeed4
  designer_said: lifecycle.unit (decision), record.unit (decision): confirmed in the package, from the CR CR_1:record.unit.barcode, CR_1:record.unit.item, CR_1:record.unit.stage, CR_1:policy.unit_stages; CR_1:transition.add_unit, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: f350d94cb04b2906e492aa0879fe0e2497655d9d8e28bbc785b99b97f11e6393
  designer_said: lifecycle.customer (decision), record.customer (decision): confirmed in the package, from the CR CR_1:record.customer.contact_reference, CR_1:record.customer.stage, CR_1:scope.empty_store; CR_1:transition.join
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: 006d7b479162f611042dfeb34ad2800bea43459bb7972280bbda6105375cfdca
  designer_said: lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR CR_1:record.order.customer, CR_1:record.order.unit, CR_1:record.order.stage, CR_1:policy.own_orders; CR_1:transition.order, CR_1:transition.pay, CR_1:transition.pick, CR_1:transition.ship, CR_1:transition.cancel, CR_1:transition.expire
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: bd87b97d3038bd044923d5470d920b70ebef392aab22b26e1cde5083ed08173a
  designer_said: lifecycle.item (decision), record.item (decision), lifecycle.unit (decision), record.unit (decision), lifecycle.customer (decision), record.customer (decision), lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR CR_1:record.customer.contact_reference, CR_1:record.customer.stage, CR_1:scope.empty_store; CR_1:record.order.customer, CR_1:record.order.unit, CR_1:record.order.stage, CR_1:policy.own_orders; CR_1:record.unit.barcode, CR_1:record.unit.item, CR_1:record.unit.stage, CR_1:policy.unit_stages; CR_1:transition.add_unit, CR_1:policy.unit_stages; CR_1:transition.join; CR_1:transition.order, CR_1:transition.pay, CR_1:transition.pick, CR_1:transition.ship, CR_1:transition.cancel, CR_1:transition.expire; record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: b97fc481e0cf3082164934ff9fb47d54a1660a293815fe11e1ecfa2d780fcdbc
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 09fe55413a3fcf708578e2fad30a6ab2a60ea6fab6aeeb46519c10f8b5567f28
  designer_said: request.activity_trail: confirmed in the package, from the CR CR_1:privacy.no_reference_out
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 7afc2595fe70ef5747593a628897dd2c0ebbfc53d7b1d245715f8b15f1742bb2
  designer_said: term.catalog: confirmed in the package, from the CR term.catalog
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: b9eafc6a72be6262a5dac884255221f45133fe20cfd255f71be0653a396c116e
  designer_said: term.item: confirmed in the package, from the CR term.item
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: cf338f7ba92692b356ac9b3f277568f73606f257797238bc71b011f04ada4afe
  designer_said: term.title: confirmed in the package, from the CR term.title
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: d12656d0232b96995cafa0917cda0439722bbb9be9581be298501272e2c6e747
  designer_said: term.price: confirmed in the package, from the CR term.price
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 4d0ddf1f63848d4f02b165b00f88de2d6110f5d73ddff98800bc24442358b99b
  designer_said: term.unit: confirmed in the package, from the CR term.unit
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 5d05112f58b2efd542c0f57aa044ac0e33bdf9e55d27bd04d6ebb39da6f2139d
  designer_said: term.barcode: confirmed in the package, from the CR term.barcode
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 86af3ae63cf9c10aff5e3869aa1125be9bb43741fa6b97390c0f45d51f3294da
  designer_said: term.shelf: confirmed in the package, from the CR CR_1:term.shelf
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 13f592a72e721f3f43814750a38014781ec570a5410c05d90b0da624131ac945
  designer_said: term.order: confirmed in the package, from the CR CR_1:term.order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 5a5059f9bacf0cfecc9ae51933ff6a1969c7ae8c2fde70e04e748ea847fc072d
  designer_said: term.stage: confirmed in the package, from the CR CR_1:term.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 028a8389beb6510beba821df8279b9ff3a7d978c9906d45992e7f72cb13a97a5
  designer_said: term.shopkeeper: confirmed in the package, from the CR term.shopkeeper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 1e8b8d93bfe9ace3f093152e99879cbd30048a17fd873821802d221c7d52bd2f
  designer_said: term.customer: confirmed in the package, from the CR CR_1:term.customer
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 43476cd7dd9aa7b523b9e5b3c2e2f69d6d3718b1248a04c2966a1f1efa62db60
  designer_said: term.warehouse: confirmed in the package, from the CR term.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 8dd69546cbe6f64ad2198c8b05d8851b0056dd7aefa3ba91651092aea448942a
  designer_said: term.activity_trail: confirmed in the package, from the CR term.activity_trail
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 93dd5ae7dc1460f3d5a53ebb398dac3a2aa70ad294144280187ac7147068b68b
  designer_said: term.debug_log: confirmed in the package, from the CR term.debug_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: b394be0a75213c1ec2ebf65307e33b012d27ae25a49acfd6d51dcbe748c46115
  designer_said: term.shopper: confirmed in the package, from the CR CR_1:term.shopper
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 2334e31bef25a8fa6974ab6c45518e21918f5cefd786559b6a3629a4d5af1b8a
  designer_said: term.contact_reference: confirmed in the package, from the CR CR_1:term.contact_reference
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 1e4033069e92fb78e24f7efc545bfef08023da32303d34442a6d8eda4e69120f
  designer_said: term.catalog (decision), term.item (decision), term.title (decision), term.price (decision), term.unit (decision), term.barcode (decision), term.shelf (decision), term.order (decision), term.stage (decision), term.shopkeeper (decision), term.customer (decision), term.warehouse (decision), term.activity_trail (decision), term.debug_log (decision), term.shopper (decision), term.contact_reference (decision): confirmed in the package, from the CR CR_1:term.contact_reference; CR_1:term.customer; CR_1:term.order; CR_1:term.shelf; CR_1:term.shopper; CR_1:term.stage; term.activity_trail; term.barcode; term.catalog; term.debug_log; term.item; term.price; term.shopkeeper; term.title; term.unit; term.warehouse
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 2
  answer_digest: 254f68f87b157c8e8697fe7be9e60f98e177dd9e5043d05cd203f3860317a4d0
  designer_said: profile.authority: confirmed in the package, from the CR CR_2:scope.owner_principal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: ea5f4e02ce202d709eb8d670494c5afc0b84b86bc0622415fa9b2baf552f80bf
  designer_said: actor.shopkeeper: confirmed in the package, from the CR CR_2:actor.shopkeeper, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 5a8cb94581512401c9cc7aaafd972a6e879b59aa0b33a2434c8684c36f4de229
  designer_said: actor.shopper: confirmed in the package, from the CR CR_2:actor.shopper, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 38f9be6d5e7a7b35bd7aabe802953e3cbb097a8f8ee9f7fdfee655c60cdec61c
  designer_said: actor.warehouse: confirmed in the package, from the CR CR_2:actor.warehouse, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 2
  answer_digest: 1c152fe4354383fc88a01e431b6175aacb325287a3f0cc3bb8f4ae4585a9d30e
  designer_said: actor.shopkeeper (decision), actor.shopper (decision), actor.warehouse (decision): confirmed in the package, from the CR CR_2:actor.shopkeeper, CR_2:scope.change; CR_2:actor.shopper, CR_2:scope.change; CR_2:actor.warehouse, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 3a10360523fdfdeb2c3cf0f931d555dfaf8aa0fdde1f91920e5cf023fae97fb4
  designer_said: workflow.add_item: confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 921631faa3f0cb092435afbf16d7fce8017a2875ae0a42de2bf55fbc9f9f6f59
  designer_said: workflow.add_unit: confirmed in the package, from the CR CR_2:workflow.add_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 0e76abbd1d6cbbf3eb21706d4628cb731dc1e6c62a5920ffff8eeb9369a32455
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_2:workflow.place_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: f23195484ff91f688c08e4ad958bd8275d5e40735bafa0572270c34667a62b15
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_2:workflow.pay_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 12357f49fb38d93ace0ba5600717b05f698c4a42bcdd81ff68f8809f7943cf9f
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_2:workflow.pick_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: bc2054d2b61bd0d2c1439ff3b5649caf95462c4a298d855f477d202f60332f3a
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_2:workflow.ship_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 2765b3c87f9bb75483f78b36be6a73d13be2cae90ebc26eab2923e32dd630345
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_2:workflow.cancel_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 788f1743782f96aeda35603b7446c985176ea0fc7f32f1581df7dd69d4e25c2a
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 5660fffb949618c247414a1a8223b30b18ff9f26b19059fe3f31e60199a75948
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_2:workflow.join_shop, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 198a826024c0ae1e012a045e81f0c8fd0b8d4cc8ca15d729ce7216acaabb7116
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_2:workflow.expire_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 2de50b7715cf85839da868df726cf8f4f716450e0d041165398c56ce3646cfea
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_2:workflow.list_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 97d43baffd5f9289b94d64c1a4bae6abd29ec90db93888465720001355b8f030
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_2:workflow.list_my_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: eb739f4a0d9d04bb0c177c29fe7459c95a02202d2bc1ddd349ace37cfcc2c547
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision): confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change; CR_2:workflow.add_unit, CR_2:scope.change; CR_2:workflow.cancel_order, CR_2:scope.change; CR_2:workflow.expire_order, CR_2:scope.change; CR_2:workflow.join_shop, CR_2:scope.change; CR_2:workflow.list_my_orders, CR_2:scope.change; CR_2:workflow.list_orders, CR_2:scope.change; CR_2:workflow.pay_order, CR_2:scope.change; CR_2:workflow.pick_order, CR_2:scope.change; CR_2:workflow.place_order, CR_2:scope.change; CR_2:workflow.ship_order, CR_2:scope.change; CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 3
  answer_digest: 1ac9a52cbe8d844948dbd02eecb815893bba2f1d5b19259cdc3564ded19269b5
  designer_said: profile.problem: confirmed in the package, from the CR CR_3:scope.change, CR_3:scope.later, CR_3:policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 4239396fc60450149a20fb742c296613bc2603325d0b6a0b95de5fb5123c1324
  designer_said: workflow.add_item: confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 7956209832983e8014b2e2237a9ea3ed395a926967c1a65464d42772e7a756c0
  designer_said: workflow.add_unit: confirmed in the package, from the CR CR_2:workflow.add_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 7e80081a09d90bae6d20cfa3336cf407222b061cb4d9d293c466861cb578a328
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_2:workflow.place_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 260a6d46598d3abbdbc9088f0755f4346fadcf0d686810bd401bc7fbfae1d5e2
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_2:workflow.pay_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: db54aa2f852391f3d535326a50f15ef59504a8b6fa0e5d170656a473309d1bee
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_2:workflow.pick_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: ae13bacf8dabc63eeb083580ac832a3d98048036cbe0f77349cbd5b7bf95ecf9
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_2:workflow.ship_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 81f15f022dea55426ee26f2adc7b72a604ca193c5289f30d96e913f262aad814
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 83f3f027e5bdaca4e2bf61f0ead31edeeb69fa21b0aad4b4de06bef24ca5fc87
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 7b02b4af97a6e206a5dcc802db31fb336dd5f06953dfcfb994b5ca16e1e83e9b
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_2:workflow.join_shop, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 528e66b0322c070db66e273b99512a9f590a2dfc16aae52b746d7ab27682cd83
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: d376f3c0ebc9bfc94444e44a94d7fbd530f59e9a3bf1741557d47f3003ae2897
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_2:workflow.list_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 46e06fc5107a69263555c3597ba7c3348fc84a9fa40a3d881e0e343826c85dae
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_2:workflow.list_my_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 21ccab72532d26bd9edb7e7f20d19d7c0105f9cbed1ba337f97828881e2c620b
  designer_said: workflow.forget_customer: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 6d0452f8469fb868162611ae7b9846b7fae3407f0373e026bfd70983534ca820
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change; CR_2:workflow.add_unit, CR_2:scope.change; CR_2:workflow.join_shop, CR_2:scope.change; CR_2:workflow.list_my_orders, CR_2:scope.change; CR_2:workflow.list_orders, CR_2:scope.change; CR_2:workflow.pay_order, CR_2:scope.change; CR_2:workflow.pick_order, CR_2:scope.change; CR_2:workflow.place_order, CR_2:scope.change; CR_2:workflow.ship_order, CR_2:scope.change; CR_2:workflow.view_unit, CR_2:scope.change; CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order; CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits; CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: ea5f4e02ce202d709eb8d670494c5afc0b84b86bc0622415fa9b2baf552f80bf
  designer_said: actor.shopkeeper: confirmed in the package, from the CR CR_2:actor.shopkeeper, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 5a8cb94581512401c9cc7aaafd972a6e879b59aa0b33a2434c8684c36f4de229
  designer_said: actor.shopper: confirmed in the package, from the CR CR_2:actor.shopper, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 38f9be6d5e7a7b35bd7aabe802953e3cbb097a8f8ee9f7fdfee655c60cdec61c
  designer_said: actor.warehouse: confirmed in the package, from the CR CR_2:actor.warehouse, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 6321c1eade385737b192d07d244ee19bd2049d64fb0929e8080591a3600c89b8
  designer_said: actor.web_contacts: confirmed in the package, from the CR CR_3:actor.web_contacts
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 3
  answer_digest: 6d4de2ecfd378b13427b07af33974d7a0bdd7e08c577e8d6551cbf3ccf10eb87
  designer_said: actor.shopkeeper (decision), actor.shopper (decision), actor.warehouse (decision), actor.web_contacts (decision): confirmed in the package, from the CR CR_2:actor.shopkeeper, CR_2:scope.change; CR_2:actor.shopper, CR_2:scope.change; CR_2:actor.warehouse, CR_2:scope.change; CR_3:actor.web_contacts
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 3a10360523fdfdeb2c3cf0f931d555dfaf8aa0fdde1f91920e5cf023fae97fb4
  designer_said: workflow.add_item: confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 921631faa3f0cb092435afbf16d7fce8017a2875ae0a42de2bf55fbc9f9f6f59
  designer_said: workflow.add_unit: confirmed in the package, from the CR CR_2:workflow.add_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 0e76abbd1d6cbbf3eb21706d4628cb731dc1e6c62a5920ffff8eeb9369a32455
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_2:workflow.place_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: f23195484ff91f688c08e4ad958bd8275d5e40735bafa0572270c34667a62b15
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_2:workflow.pay_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 12357f49fb38d93ace0ba5600717b05f698c4a42bcdd81ff68f8809f7943cf9f
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_2:workflow.pick_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: bc2054d2b61bd0d2c1439ff3b5649caf95462c4a298d855f477d202f60332f3a
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_2:workflow.ship_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2765b3c87f9bb75483f78b36be6a73d13be2cae90ebc26eab2923e32dd630345
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 788f1743782f96aeda35603b7446c985176ea0fc7f32f1581df7dd69d4e25c2a
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 5660fffb949618c247414a1a8223b30b18ff9f26b19059fe3f31e60199a75948
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_2:workflow.join_shop, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 198a826024c0ae1e012a045e81f0c8fd0b8d4cc8ca15d729ce7216acaabb7116
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2de50b7715cf85839da868df726cf8f4f716450e0d041165398c56ce3646cfea
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_2:workflow.list_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 97d43baffd5f9289b94d64c1a4bae6abd29ec90db93888465720001355b8f030
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_2:workflow.list_my_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: d81424a5d4a29ec80f3dbcba69017a980e63c08148bbfca468ae47b85769ae2d
  designer_said: workflow.forget_customer: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 91aeb40129c36746546b804a20f212fbd25ec48757dd2869ce87b30102587ee8
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change; CR_2:workflow.add_unit, CR_2:scope.change; CR_2:workflow.join_shop, CR_2:scope.change; CR_2:workflow.list_my_orders, CR_2:scope.change; CR_2:workflow.list_orders, CR_2:scope.change; CR_2:workflow.pay_order, CR_2:scope.change; CR_2:workflow.pick_order, CR_2:scope.change; CR_2:workflow.place_order, CR_2:scope.change; CR_2:workflow.ship_order, CR_2:scope.change; CR_2:workflow.view_unit, CR_2:scope.change; CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order; CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits; CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 96041112e1a4cf533feaf3fc3b91019e076d227e519f2488b5c3170828130e99
  designer_said: workflow.add_item: confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 5b13336810600a83c3229884c50fa95ad0d45f4035087b27ee56155966498d89
  designer_said: workflow.add_unit: confirmed in the package, from the CR CR_2:workflow.add_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 8ad4a468c0e952fc62358db60482d30d77a117c6b19c0cfaf816d4e836a8b519
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_2:workflow.place_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 084b72b97f7fb43d57d10eccab5498e34f80b1ac8ec23fa4e525021e5ff94a3d
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_2:workflow.pay_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 6e92b66fe1e531d8b288a25c63a93cea6bd729f3d8119277a298abdd3378a20c
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_2:workflow.pick_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 01abde975e0da38c429c5ce02bbf32855542913ca5de44592e44e10b283136d1
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_2:workflow.ship_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 4a08f27fd3bc22973c04982c7a526fdd7220585dbfdebe3f344ec5403d9ae1ec
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 1555999dfe432d0e8b09eb645ad675ab7e5d149e98d146acb2db713411799384
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 435f34d9f95d3a3d11cd116062b6be0a3541fe298b04eb79135729bf8d1be3ad
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_2:workflow.join_shop, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 646c9652594ad1f4ba5040ca8d98d0c1bedd8df4e387ab6508c558d77942dd24
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: d994fba2bebb11a6152033584eb7083262d8844f20a1fcf0d47b4371e60ea17c
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_2:workflow.list_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 7e4fd79ee36d6ed08b3813b78c8769dc60c5279cd29a0863949c699f6cb193fc
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_2:workflow.list_my_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 0d79cf76fb0286c7cbd219093a8b71a56e60043488ff193e0409025419165bae
  designer_said: workflow.forget_customer: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 8b19dc5f0483f06e80e87b7a26d27524da183238a299256be799c1da4aa33348
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change; CR_2:workflow.add_unit, CR_2:scope.change; CR_2:workflow.join_shop, CR_2:scope.change; CR_2:workflow.list_my_orders, CR_2:scope.change; CR_2:workflow.list_orders, CR_2:scope.change; CR_2:workflow.pay_order, CR_2:scope.change; CR_2:workflow.pick_order, CR_2:scope.change; CR_2:workflow.place_order, CR_2:scope.change; CR_2:workflow.ship_order, CR_2:scope.change; CR_2:workflow.view_unit, CR_2:scope.change; CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order; CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits; CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 565f5594d1b9a78d3467e7afa739d549c127585f9ae963ede6f933dff25e1f61
  designer_said: workflow.add_item: confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: d97f20adc624364078767d6205697d7ec6bef9a96bc7161a7bed03c1a41dbfdb
  designer_said: workflow.add_unit: confirmed in the package, from the CR CR_2:workflow.add_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 651d26f7b8fd72be98ed35b39eff3d24724e4eea27d5131866913f3e194dd600
  designer_said: workflow.place_order: confirmed in the package, from the CR CR_2:workflow.place_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 53b5de5b29a16cf3ad3640454e58c800bf24bac00a42582e484930ea3c456545
  designer_said: workflow.pay_order: confirmed in the package, from the CR CR_2:workflow.pay_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: f56c5e3fb899d6f6b4953b2db401c34e72d2e37cbbee802ada74a292ebe6b2c5
  designer_said: workflow.pick_order: confirmed in the package, from the CR CR_2:workflow.pick_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: d15cfa236811127ab5a3ccc6d99e724aa3e62e8db65f8bf56dfa150753758a1b
  designer_said: workflow.ship_order: confirmed in the package, from the CR CR_2:workflow.ship_order, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 582dd796937b6fc77b6d6b409d47ab38e35851138cbceb5cf5e1a339941244f7
  designer_said: workflow.cancel_order: confirmed in the package, from the CR CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: ead9c8892f3065fd9258939e803f00f2586bc47e635a9db72b29de66c8e8c06b
  designer_said: workflow.view_unit: confirmed in the package, from the CR CR_2:workflow.view_unit, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 54e15eea53d7232a869996870431a88b8cd6f6fbd3902b0d2138a0f7b2c62eb3
  designer_said: workflow.join_shop: confirmed in the package, from the CR CR_2:workflow.join_shop, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 9eb38213e7c024bba3d1d2b1b62af419ab92757cb139256bf9038f9d420c3840
  designer_said: workflow.expire_order: confirmed in the package, from the CR CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: abc5e9d9369456abf052ee0ffce2e0b6446169db96fc11437050e251a43dced8
  designer_said: workflow.list_orders: confirmed in the package, from the CR CR_2:workflow.list_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: caa5006f6b7dd4c0ca9b666cba5ebb87711ec39cd2a718d3f7c45b5a38fcb527
  designer_said: workflow.list_my_orders: confirmed in the package, from the CR CR_2:workflow.list_my_orders, CR_2:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 1b290ea01e022174d673b71b3ee36caa5e4a73d8ac083261375fa58f06c34cdf
  designer_said: workflow.forget_customer: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: c12b55a524739b068530d255d7b83bee567d82c117ea3bf4556174c6f5af061e
  designer_said: workflow.add_item (decision), workflow.add_unit (decision), workflow.place_order (decision), workflow.pay_order (decision), workflow.pick_order (decision), workflow.ship_order (decision), workflow.cancel_order (decision), workflow.view_unit (decision), workflow.join_shop (decision), workflow.expire_order (decision), workflow.list_orders (decision), workflow.list_my_orders (decision), workflow.forget_customer (decision): confirmed in the package, from the CR CR_2:workflow.add_item, CR_2:scope.change; CR_2:workflow.add_unit, CR_2:scope.change; CR_2:workflow.join_shop, CR_2:scope.change; CR_2:workflow.list_my_orders, CR_2:scope.change; CR_2:workflow.list_orders, CR_2:scope.change; CR_2:workflow.pay_order, CR_2:scope.change; CR_2:workflow.pick_order, CR_2:scope.change; CR_2:workflow.place_order, CR_2:scope.change; CR_2:workflow.ship_order, CR_2:scope.change; CR_2:workflow.view_unit, CR_2:scope.change; CR_3:workflow.cancel_order, CR_3:cancel_order/step.keep, CR_3:cancel_order/end.cancelled, CR_3:transition.cancel, CR_3:policy.one_live_order; CR_3:workflow.expire_order, CR_3:expire_order/step.keep, CR_3:expire_order/end.expired, CR_3:transition.expire, CR_3:policy.one_live_order, CR_3:policy.unpaid_waits; CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/customer, CR_3:forget_customer/rule.permission, CR_3:forget_customer/step.erase, CR_3:forget_customer/step.orders_stay, CR_3:forget_customer/step.reply, CR_3:forget_customer/end.settled, CR_3:policy.forget, CR_3:transition.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: ee8490682b1cac4d623f1f377656ca84f0afbae85abb4e866a5216a91cf187bf
  designer_said: event.item_added: confirmed in the package, from the CR policy.order_events, event.item_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 705e4b91eaa890e23eea7c8ee6c618e40fce9822cb3ad8a16d29b018c314b611
  designer_said: event.unit_added: confirmed in the package, from the CR policy.order_events, event.unit_added
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: d40356629248fe4b9c411c2e7e476e9ef108a7d0cf88358c6859c937cd0d7949
  designer_said: event.order_placed: confirmed in the package, from the CR CR_1:event.order_placed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 60205b93a3497c6ce8e55746c9ffd3c7512b57bcc92fb7be49efef6256322618
  designer_said: event.order_paid: confirmed in the package, from the CR CR_1:event.order_paid
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 221a5a8483f62cbbcf6212372b4b1a4fccfc993c05d6edb1bb05b7509f65fbca
  designer_said: event.order_picked: confirmed in the package, from the CR CR_1:event.order_picked
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 913fb36d947bf11d2bbf04e277afb466891b1a3b297fd320e6811a8be91ba9ac
  designer_said: event.order_shipped: confirmed in the package, from the CR CR_1:event.order_shipped
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: a0bab7f667a94f84b8511985da505b82310a4bfa277d47257e0970ce7bb85665
  designer_said: event.order_cancelled: confirmed in the package, from the CR CR_1:event.order_cancelled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: d56f5e26803602914c4d2f349878252bd975462e3ba664d68abb08ccc67cc1c9
  designer_said: event.unit_viewed: confirmed in the package, from the CR policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 2aff3910091c6a347d1d76a89dc02c57bc3a6a17b4b378b8c7a166aab3f73e48
  designer_said: event.shop_joined: confirmed in the package, from the CR CR_1:event.shop_joined
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: bd2cc60952f7af28e92affb1d59b29baf6bd21878bf14786282a978abc9ee426
  designer_said: event.order_expired: confirmed in the package, from the CR CR_1:event.order_expired
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 0470897638a140874e63d6e79c66f8d86b69e564c6dab7de25342cd051d24776
  designer_said: event.orders_listed: confirmed in the package, from the CR CR_1:event.orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: da38b66132e0922735621558e826311f0e99c358b905fb5ccfe08753a60e053c
  designer_said: event.my_orders_listed: confirmed in the package, from the CR CR_1:event.my_orders_listed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: ec5f2c34e0b61b3e857228ef4f24af530897027ee12e17966b4bc9be114f4571
  designer_said: event.settled: confirmed in the package, from the CR CR_3:event.settled
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 71a2e7982558018deeb015a18a683432a961aa5a87b97e2593549701a24e5d53
  designer_said: event.item_added (decision), event.unit_added (decision), event.order_placed (decision), event.order_paid (decision), event.order_picked (decision), event.order_shipped (decision), event.order_cancelled (decision), event.unit_viewed (decision), event.shop_joined (decision), event.order_expired (decision), event.orders_listed (decision), event.my_orders_listed (decision), event.settled (decision): confirmed in the package, from the CR CR_1:event.my_orders_listed; CR_1:event.order_cancelled; CR_1:event.order_expired; CR_1:event.order_paid; CR_1:event.order_picked; CR_1:event.order_placed; CR_1:event.order_shipped; CR_1:event.orders_listed; CR_1:event.shop_joined; CR_3:event.settled; policy.order_events, event.item_added; policy.order_events, event.unit_added; policy.order_events, event.unit_viewed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f040e9ffb2b1e08c2189aefc8ae68b095f6b1faa19adf3a66dbde1786d7293e1
  designer_said: add_item/case.lists: confirmed in the package, from the CR testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f6b4b70ff66980b5875689cc2b3359055ee144537101b38920d2e288f3c590f7
  designer_said: add_item/case.needs_title: confirmed in the package, from the CR add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 45bbdac26d07730c3acbc6ddc1db7c9b77cbdf7c11a3031efc7f892dafb15f8c
  designer_said: add_item/case.price_in_pence: confirmed in the package, from the CR add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 75f97f65a1f09769b58ce3b70f4ddfaa14d8d945fbe93952818686dc97216407
  designer_said: add_item/case.title_in_use: confirmed in the package, from the CR add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: cafd358dc5884698e41fd9935e25b8111a826ffc6439389b46674f5e1f8bbfe8
  designer_said: add_unit/case.on_shelf: confirmed in the package, from the CR add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0905fb367ef754d586e6bb9b580d2d2c1308c8ebc66b13896c49bc23a34b1d9d
  designer_said: add_unit/case.item_not_listed: confirmed in the package, from the CR add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f097904e98dd3be656a2e96e8601394cbb01eaec1bfb669a1e037c1280ac702c
  designer_said: add_unit/case.barcode_in_use: confirmed in the package, from the CR add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f094c9343c2f961efd771c35c6b42e85900def90fb6d5c0743828cc3c9ad31ba
  designer_said: add_unit/case.needs_barcode: confirmed in the package, from the CR add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 8c4c75f4a224f4905fab627ccb127fe84f1e546e692b959a3c92ca9bc8f94c50
  designer_said: place_order/case.orders: confirmed in the package, from the CR CR_1:place_order/case.orders, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 809987dc852e254bc7cc1c27e4f389f8c5c31d83bdc93c3504fd8e136ce85777
  designer_said: place_order/case.already_ordered: confirmed in the package, from the CR CR_1:place_order/case.already_ordered, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2459569a1cde0d8c2345d25b86ac7054396cf7abde058287c14ffa7e68877dc3
  designer_said: place_order/case.unit_unknown: confirmed in the package, from the CR CR_1:place_order/case.unit_unknown, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 70113f67fd95e488e2be278b160704773aa96af3cf3736f8ea072f982b396117
  designer_said: pay_order/case.pays: confirmed in the package, from the CR CR_1:pay_order/case.pays, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 722a45a7c2b85b07d0a01f4ec8a03f7d6523318f39ae2c1f4d8dbb510b0bc39b
  designer_said: pay_order/case.not_awaiting_payment: confirmed in the package, from the CR CR_1:pay_order/case.not_awaiting_payment, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 58dfd0b21c0c55e7829af2c27ee9ac6fbc92293b14a602a1792a909fb5cd71ca
  designer_said: pick_order/case.picks: confirmed in the package, from the CR CR_1:pick_order/case.picks, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b59968ff0e9a713e55aa8377def2f190ec0e8de8209f032afd209f1d627ba814
  designer_said: pick_order/case.unpaid_not_picked: confirmed in the package, from the CR CR_1:pick_order/case.unpaid_not_picked, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e32f5d247b09b78ca8f0495dc6e6ffbc00ba5f757e99e80fa5c9811cc5ef3fd5
  designer_said: ship_order/case.already_shipped: confirmed in the package, from the CR CR_1:ship_order/case.already_shipped, CR_1:testing.references, CR_1:ship_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 6cd4d4555eeb078bc29bb0b3383d7b41531ec4a5c36bd2fc697bc8ac7905692d
  designer_said: cancel_order/case.cancels: confirmed in the package, from the CR CR_3:cancel_order/case.cancels, CR_3:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 409ab280ab3269b7bca4b590f7c364af0cbd279c02199e7dd795b9db2bc97991
  designer_said: cancel_order/case.paid_not_cancelled: confirmed in the package, from the CR CR_1:cancel_order/case.paid_not_cancelled, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0ae3902b8c715d3c4a2394209854831c141879d18cf337c67a5ea02935b50424
  designer_said: view_unit/case.views: confirmed in the package, from the CR CR_1:view_unit/case.views, CR_1:testing.references, CR_1:view_unit/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b3423b99e03cbbb0f0a9187eb2e07d78d1715974798516c910265825ad667902
  designer_said: view_unit/case.unit_unknown: confirmed in the package, from the CR view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 727fe66c2f256ae01f7ff4d5611f0cf3de9977378c0931a0d316bcc601635e5e
  designer_said: add_item/case.shopper_may_not: confirmed in the package, from the CR add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: bb71dfdec840d6c7a1ffb1fa555711c10438c729df25010ab3865508adc41dfb
  designer_said: pick_order/case.shopper_may_not: confirmed in the package, from the CR CR_1:pick_order/case.shopper_may_not, CR_1:testing.references, CR_1:pick_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: cf12c1ad220dda9a6402a38786afee31b541b9f461d42d7c6ca8995f9fb53ab1
  designer_said: add_unit/case.shopper_may_not: confirmed in the package, from the CR add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 73b6fcf9dd5b6b2c85f9f11d719ccb048b6230210fb53693de606e4b9ccdbe14
  designer_said: place_order/case.warehouse_may_not: confirmed in the package, from the CR CR_1:place_order/case.warehouse_may_not, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 9fcbead6b138e9785d282d774a57955a700c03746dd510bdaea3bf26f8139f1a
  designer_said: ship_order/case.shopper_may_not: confirmed in the package, from the CR CR_1:ship_order/case.shopper_may_not, CR_1:testing.references, CR_1:ship_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 715f3c410eb9c150045942e1bd5ef05179fd844101cdce8ad20d504784e3e8d8
  designer_said: view_unit/case.no_name: confirmed in the package, from the CR view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 49c53c5c03e9dc0de992ed7c9fd48fb314f6b77e125c09363d8325bb0f87e8e4
  designer_said: place_order/case.sells_again: confirmed in the package, from the CR CR_3:policy.one_live_order, CR_3:purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4954591a6c8641497a57e69cc5085e5942ab9a3a04491d40491fc4e97ea2d7b4
  designer_said: join_shop/case.joins: confirmed in the package, from the CR CR_1:join_shop/case.joins, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 27c27ccb903e37673961ec58fec44c261b41d060390b97e3ca9c355391eddc40
  designer_said: join_shop/case.joins_once: confirmed in the package, from the CR CR_1:join_shop/case.joins_once, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ec4aa18eac85f463c7c1d6b139308ce7807d00195324ae2f31c4fa6f2dec7656
  designer_said: join_shop/case.no_wallet: confirmed in the package, from the CR CR_1:join_shop/case.no_wallet, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0997baedd06487e86f8871ee0e03fbe7a7cde0d143a479c55746bc573c24c631
  designer_said: join_shop/case.shopkeeper_may_not: confirmed in the package, from the CR CR_1:join_shop/case.shopkeeper_may_not, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c3534d52b4bbf4516826688b46a4facaa178efe8bedfc8765833f71bf3d83e2e
  designer_said: place_order/case.not_joined: confirmed in the package, from the CR CR_1:place_order/case.not_joined, CR_1:testing.references, CR_1:place_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ccda327c6eca798f16ebccc07d55d81111d2a1d10e466610e937d252529e3074
  designer_said: join_shop/case.second_person: confirmed in the package, from the CR CR_1:join_shop/case.second_person, CR_1:testing.references, CR_1:join_shop/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 3d5b29e27aa8a6838044eec299858e0554606ff4ffff17e11c6f45d8e6062289
  designer_said: pay_order/case.another_customer: confirmed in the package, from the CR CR_1:pay_order/case.another_customer, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 714d7319a7ce50c55f7a6ab2b21545549e8cfb2a0843fb3c3647392465c5d91c
  designer_said: cancel_order/case.another_customer: confirmed in the package, from the CR CR_1:cancel_order/case.another_customer, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fca66bf95e17c299b73a05c60574cef7aa7ff18c5f3dfa311500e0229b76a564
  designer_said: cancel_order/case.not_joined: confirmed in the package, from the CR CR_1:cancel_order/case.not_joined, CR_1:testing.references, CR_1:cancel_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: cd4e3864f0d417914ebb9c5200cdc21d250d71e7bd9f4898e06f5b29275e8108
  designer_said: pay_order/case.not_joined: confirmed in the package, from the CR CR_1:pay_order/case.not_joined, CR_1:testing.references, CR_1:pay_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5f0dac7a7801e80c7630934595877f2211758cc8cd6d7af13f22104c1893c798
  designer_said: expire_order/case.shopkeeper_expires: confirmed in the package, from the CR CR_3:expire_order/case.shopkeeper_expires, CR_3:expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: eb263dd5be6926da7027f01ef55956181a3958126386321153d1e9594740e245
  designer_said: expire_order/case.customer_may_not: confirmed in the package, from the CR CR_1:expire_order/case.customer_may_not, CR_1:testing.references, CR_1:expire_order/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 910fc37d558d7ace570ead19dfb288bd0778457fea265a5ed407a22285924453
  designer_said: list_orders/case.warehouse_lists: confirmed in the package, from the CR CR_1:list_orders/case.warehouse_lists, CR_1:testing.references, CR_1:list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4de59adb3dac2c43825397eaecb028ca2a223133d1b7acdb283bd10daeb37f72
  designer_said: list_orders/case.customer_may_not: confirmed in the package, from the CR CR_1:list_orders/case.customer_may_not, CR_1:testing.references, CR_1:list_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 324ff795051a1d82a21e80c14792c79ee1a0883cee9abde9e8e142564ba22079
  designer_said: list_my_orders/case.lists: confirmed in the package, from the CR CR_1:list_my_orders/case.lists, CR_1:testing.references, CR_1:list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 3b6dec6a6b9a0be86794a30f9ca1dfe7788aacba646a8ddac276c6c93df77e6c
  designer_said: list_my_orders/case.not_joined: confirmed in the package, from the CR CR_1:list_my_orders/case.not_joined, CR_1:testing.references, CR_1:list_my_orders/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b712f3dc2ca374bcb95e783f8ad36bbfa8119703d81407a2337def26c5c73f70
  designer_said: forget_customer/case.forgets: confirmed in the package, from the CR CR_3:forget_customer/case.forgets, CR_3:forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 46dbb6676a810524dd5a4cb55a46e34a62b56b039cf4fecb90d4f7eb365fcb1c
  designer_said: forget_customer/case.never_joined: confirmed in the package, from the CR CR_3:forget_customer/case.never_joined, CR_3:forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f8ea2fe4aa59de4251922d9e4be17f37c7fe4d5cc4b7113158487131edddcc7f
  designer_said: forget_customer/case.shopkeeper_may_not: confirmed in the package, from the CR CR_3:forget_customer/case.shopkeeper_may_not, CR_3:forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c8c3cb6dbd2274a8ee105dd4450e716059094ab09639dfb32a3e017b98487c34
  designer_said: forget_customer/case.forgotten_may_not_order: confirmed in the package, from the CR CR_3:forget_customer/case.forgotten_may_not_order, CR_3:forget_customer/testing.defaults
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ea017f6cb5f5f468383116b7dc717140f8d5f0bd6ad69a6b546de7d78154773e
  designer_said: add_item/case.lists (decision), add_item/case.needs_title (decision), add_item/case.price_in_pence (decision), add_item/case.title_in_use (decision), add_unit/case.on_shelf (decision), add_unit/case.item_not_listed (decision), add_unit/case.barcode_in_use (decision), add_unit/case.needs_barcode (decision), place_order/case.orders (decision), place_order/case.already_ordered (decision), place_order/case.unit_unknown (decision), pay_order/case.pays (decision), pay_order/case.not_awaiting_payment (decision), pick_order/case.picks (decision), pick_order/case.unpaid_not_picked (decision), ship_order/case.already_shipped (decision), cancel_order/case.cancels (decision), cancel_order/case.paid_not_cancelled (decision), view_unit/case.views (decision), view_unit/case.unit_unknown (decision), add_item/case.shopper_may_not (decision), pick_order/case.shopper_may_not (decision), add_unit/case.shopper_may_not (decision), place_order/case.warehouse_may_not (decision), ship_order/case.shopper_may_not (decision), view_unit/case.no_name (decision), place_order/case.sells_again (decision), join_shop/case.joins (decision), join_shop/case.joins_once (decision), join_shop/case.no_wallet (decision), join_shop/case.shopkeeper_may_not (decision), place_order/case.not_joined (decision), join_shop/case.second_person (decision), pay_order/case.another_customer (decision), cancel_order/case.another_customer (decision), cancel_order/case.not_joined (decision), pay_order/case.not_joined (decision), expire_order/case.shopkeeper_expires (decision), expire_order/case.customer_may_not (decision), list_orders/case.warehouse_lists (decision), list_orders/case.customer_may_not (decision), list_my_orders/case.lists (decision), list_my_orders/case.not_joined (decision), forget_customer/case.forgets (decision), forget_customer/case.never_joined (decision), forget_customer/case.shopkeeper_may_not (decision), forget_customer/case.forgotten_may_not_order (decision): confirmed in the package, from the CR CR_1:cancel_order/case.another_customer, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:cancel_order/case.not_joined, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:cancel_order/case.paid_not_cancelled, CR_1:testing.references, CR_1:cancel_order/testing.defaults; CR_1:expire_order/case.customer_may_not, CR_1:testing.references, CR_1:expire_order/testing.defaults; CR_1:join_shop/case.joins, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.joins_once, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.no_wallet, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.second_person, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:join_shop/case.shopkeeper_may_not, CR_1:testing.references, CR_1:join_shop/testing.defaults; CR_1:list_my_orders/case.lists, CR_1:testing.references, CR_1:list_my_orders/testing.defaults; CR_1:list_my_orders/case.not_joined, CR_1:testing.references, CR_1:list_my_orders/testing.defaults; CR_1:list_orders/case.customer_may_not, CR_1:testing.references, CR_1:list_orders/testing.defaults; CR_1:list_orders/case.warehouse_lists, CR_1:testing.references, CR_1:list_orders/testing.defaults; CR_1:pay_order/case.another_customer, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.not_awaiting_payment, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.not_joined, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pay_order/case.pays, CR_1:testing.references, CR_1:pay_order/testing.defaults; CR_1:pick_order/case.picks, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:pick_order/case.shopper_may_not, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:pick_order/case.unpaid_not_picked, CR_1:testing.references, CR_1:pick_order/testing.defaults; CR_1:place_order/case.already_ordered, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.not_joined, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.orders, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.unit_unknown, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:place_order/case.warehouse_may_not, CR_1:testing.references, CR_1:place_order/testing.defaults; CR_1:ship_order/case.already_shipped, CR_1:testing.references, CR_1:ship_order/testing.defaults; CR_1:ship_order/case.shopper_may_not, CR_1:testing.references, CR_1:ship_order/testing.defaults; CR_1:view_unit/case.views, CR_1:testing.references, CR_1:view_unit/testing.defaults; CR_3:cancel_order/case.cancels, CR_3:cancel_order/testing.defaults; CR_3:expire_order/case.shopkeeper_expires, CR_3:expire_order/testing.defaults; CR_3:forget_customer/case.forgets, CR_3:forget_customer/testing.defaults; CR_3:forget_customer/case.forgotten_may_not_order, CR_3:forget_customer/testing.defaults; CR_3:forget_customer/case.never_joined, CR_3:forget_customer/testing.defaults; CR_3:forget_customer/case.shopkeeper_may_not, CR_3:forget_customer/testing.defaults; CR_3:policy.one_live_order, CR_3:purpose.same_as_before; add_item/case.needs_title, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.price_in_pence, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.shopper_may_not, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_item/case.title_in_use, testing.shop, add_item/testing.defaults, add_item/testing.notation; add_unit/case.barcode_in_use, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.item_not_listed, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.needs_barcode, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.on_shelf, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; add_unit/case.shopper_may_not, testing.shop, add_unit/testing.defaults, add_unit/testing.notation; testing.shop, add_item/case.lists, add_item/testing.defaults, add_item/testing.notation; view_unit/case.no_name, testing.shop, view_unit/testing.defaults, view_unit/testing.notation; view_unit/case.unit_unknown, testing.shop, view_unit/testing.defaults, view_unit/testing.notation
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: f0bd8d64f3e66aefe48bb4be69afb4211fccfa67f8b96ac81a522692c287f590
  designer_said: listener.ship_when_paid: confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: fcd5a9bbaa0c6cbfb73c4b6873cf6d3c58fad50544170d7e51f19625b4af17f8
  designer_said: listener.ship_when_picked: confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: c80815b27a1d0dc505b3074ffe621c6451be7fab525f9dfdf510927f3c870f3f
  designer_said: listener.forget_request: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: 89ed5376c9154ec462c961b67e5684d908f21c6f9b45b8b6483ee47f0d61eb48
  designer_said: listener.ship_when_paid (decision), listener.ship_when_picked (decision), listener.forget_request (decision): confirmed in the package, from the CR CR_1:policy.ship_waits_for_pick; CR_3:workflow.forget_customer, CR_3:forget_customer/input.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 94447fe678d354e10a1d02c181b59858465f7fe534ec7dfa1c2e2fd80c75e917
  designer_said: lifecycle.item (decision), record.item (decision): confirmed in the package, from the CR record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 5a6d3c9fb21430aa6afad3f07584a096033c03a2042c54d52b9aa6a6db0eeed4
  designer_said: lifecycle.unit (decision), record.unit (decision): confirmed in the package, from the CR CR_1:record.unit.barcode, CR_1:record.unit.item, CR_1:record.unit.stage, CR_1:policy.unit_stages; CR_1:transition.add_unit, CR_1:policy.unit_stages
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 0b7b230056982cc061220f7d1b890763ee301cf5a6b98992e04ca4c3b1d4ca1d
  designer_said: lifecycle.customer (decision), record.customer (decision): confirmed in the package, from the CR CR_3:record.customer.contact_reference, CR_3:record.customer.stage, CR_3:policy.forget; CR_3:transition.forget, CR_3:policy.forget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 0285a34a007cea87d9d381862eb4aca0e3dd1c01b02ce1ff4dc68313f6d2633b
  designer_said: lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR CR_1:transition.order, CR_1:transition.pay, CR_1:transition.pick, CR_1:transition.ship, CR_1:transition.cancel, CR_1:transition.expire; CR_3:record.order.unit, CR_3:policy.one_live_order, CR_3:purpose.same_as_before
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 5e475f93a26925bdc246e69a57902afbd025efaa59999cbe226513199a0936f4
  designer_said: lifecycle.item (decision), record.item (decision), lifecycle.unit (decision), record.unit (decision), lifecycle.customer (decision), record.customer (decision), lifecycle.order (decision), record.order (decision): confirmed in the package, from the CR CR_1:record.unit.barcode, CR_1:record.unit.item, CR_1:record.unit.stage, CR_1:policy.unit_stages; CR_1:transition.add_unit, CR_1:policy.unit_stages; CR_1:transition.order, CR_1:transition.pay, CR_1:transition.pick, CR_1:transition.ship, CR_1:transition.cancel, CR_1:transition.expire; CR_3:record.customer.contact_reference, CR_3:record.customer.stage, CR_3:policy.forget; CR_3:record.order.unit, CR_3:policy.one_live_order, CR_3:purpose.same_as_before; CR_3:transition.forget, CR_3:policy.forget; record.item.title, record.item.price, policy.same_record; record.item.title, record.item.price, transition.add_item, record.item.stage
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 87c30efaea0a7966fe6b575456d513a66386c39c037f82662ec00a64408f66af
  designer_said: service.forget: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/step.reply
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 2b8358cc6d20f4fdba973eca063fb4c2ed53c9862861b71ddc086c96beab221a
  designer_said: service.forget: confirmed in the package, from the CR CR_3:workflow.forget_customer, CR_3:forget_customer/input.start, CR_3:forget_customer/step.reply
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
