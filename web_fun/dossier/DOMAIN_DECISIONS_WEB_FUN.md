# DOMAIN_DECISIONS_WEB_FUN

identity: `web_fun::DOMAIN_DECISIONS_WEB_FUN` · ledger `web_fun::DOMAIN_LEDGER_WEB_FUN`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 88cf51998167be9f0a94ff4054914a455999963964383059a69d64abb7a0901e
  designer_said: profile.domain: confirmed in the package, from the CR scope.domain, term.collatz_conjecture, scope.approval
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: ea6f56ee5ade0d863b79c56174b40d52dc9f8dcf2c82b55895d6394db3725e93
  designer_said: profile.problem: confirmed in the package, from the CR purpose.collatz_step, purpose.play, purpose.keep_results, scope.alone, scope.later
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d2fcf0c9fc8940a76020f2ef885a045ebbc82740c3e4bff581c472367d91ac07
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: f7f472ac0c419c72b634b006d8a35c4350ead63021f1a21ce1755f9b5a8144c3
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 73cc76a7b98ecf35ff862ec45a615747841e1566ea1133aa21c1baf659690cb2
  designer_said: profile.application_support: confirmed in the package, from the CR purpose.keep_results, policy.no_records, policy.result_log, privacy.result_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: b19e87c5979ea8bf2e00cb13fb1e4398944f505306deefcf363221e8902ac1b0
  designer_said: profile.application_support: confirmed in the package, from the CR purpose.keep_results, policy.no_records, policy.result_log, privacy.result_log
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: 50a2f24b1c47b3316952ac9732afd68e41db95b6e0379ac7b723192355e5bf73
  designer_said: profile.owner: confirmed in the package, from the CR scope.domain, term.collatz_conjecture
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 6af37f8b17fd8969dde1b10677a69ce05f4b12cce4cd26f243c64cb802b028d3
  designer_said: profile.authority: confirmed in the package, from the CR scope.domain, term.collatz_conjecture, scope.alone
  origin: pgc_constraint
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
  answer_digest: 160f241e60e29b65966532faf792c68fc797dc6343cd329695cfa236b649a008
  designer_said: actor.collatz_user: confirmed in the package, from the CR actor.collatz_user, term.name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 69366290cc1ac0f737e53584b6437ee911881b4a86af1ac21d02dafcf901d3e6
  designer_said: actor.collatz_user: confirmed in the package, from the CR actor.collatz_user, term.name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: e70be4adb982f06470ed6aa8f10b9bb9466816f490c6136746ef1c79e99a5a5d
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: abed3b498aa75f87ffd9068b3d91d9731d8593c450770a71d8d25808d54a0be0
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 83d12c1845e542a609d90cf615860c9a37192d5b44d089fa18729f56635fd646
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 1e82e229fefd8e4fdc23abe1fbdab315fbc350286f3a2ab05556c5bee129deaf
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 679ee831afe76c7a7032b659df79c3aa103a362863f7c55f471d9e5f0aeff090
  designer_said: subdomain.collatz_conjecture: confirmed in the package, from the CR scope.domain, term.collatz_conjecture, workflow.compute_sequence
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: d64ca29e0e573e80a566a45530434aaa82cc76bd74994291303aee9dde7c956d
  designer_said: subdomain.collatz_conjecture: confirmed in the package, from the CR scope.domain, term.collatz_conjecture, workflow.compute_sequence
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
  answer_digest: 369e39f0007a1e3a287863fcfa2196f1c22399543d1e73d15104a6a53c8f3c80
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 3cb4299e57346914670fe3ffda698994aa0bc4e775baf84abc02d393344aab28
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR actor.collatz_user, term.name, workflow.compute_sequence, term.collatz_conjecture, policy.check_order, policy.first_refusal, compute_sequence/input.start, compute_sequence/input.retry, compute_sequence/start, compute_sequence/step_budget, compute_sequence/rule.permission, compute_sequence/step.graph, compute_sequence/step.save, compute_sequence/end.complete, compute_sequence/end.budget, compute_sequence/end.loop, compute_sequence/end.too_large
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 2cd2305a659174fa52a60cb721a7aa79df19023e721e2079d57a53c698d10b83
  designer_said: compute_sequence/rule.valid_start: confirmed in the package, from the CR compute_sequence/input.positive_integer, compute_sequence/rule.valid_start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 49432e71b233caac3e88fcf9a14f1781982440aa944b6f9edf3fc1a870986212
  designer_said: compute_sequence/rule.valid_budget: confirmed in the package, from the CR compute_sequence/input.positive_integer, compute_sequence/rule.valid_budget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: b8e0bb1bee27b2f4dfd5a86c07bb7a14753dbcce790e87fd68c1b5188ee4536a
  designer_said: compute_sequence/rule.valid_start (decision), compute_sequence/rule.valid_budget (decision): confirmed in the package, from the CR compute_sequence/input.positive_integer, compute_sequence/rule.valid_budget; compute_sequence/input.positive_integer, compute_sequence/rule.valid_start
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
  answer_digest: 59529435f532dc77a2a0af469b2a88fea8bdacfbc3210a127fcc5aa05506482d
  designer_said: event.sequence_computed: confirmed in the package, from the CR event.sequence_computed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 955cadba26130caf1cd0e886a8e122659fdaefdcb9113179d3a96cd630ef218e
  designer_said: event.sequence_computed: confirmed in the package, from the CR event.sequence_computed
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 402356ff5152fbe9279d58ce668c2571d091c18b9f59ea1a1767cd150bbf8fbb
  designer_said: compute_sequence/case.seven: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.seven
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0f63362fb0e1f74d52286da8d36c42f0402074296f0dbc63bdce96d1bb41dec7
  designer_said: compute_sequence/case.zero: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.zero
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 688859590973278d0b5466171859d00c79c22e4be39910fff68f84ef21283134
  designer_said: compute_sequence/case.budget_reached: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_reached
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 964c0bbdda9b7e9b524c99bb5da5adb818bac9ca508e80b19e63abc222c30658
  designer_said: compute_sequence/case.one: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.one
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 64e5c3260f89f974bf9dc61768ea37f315c7b0c1f67aec5907b68785f48d5b6d
  designer_said: compute_sequence/case.negative: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.negative
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 31eb813e43f43567c3458c4d465bd8ec5996e971f670e147cd2cd7b935f98e51
  designer_said: compute_sequence/case.fraction: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.fraction
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 75fc269a0e353ab568f7d2bbf64beeafc6d02456ce8704ad12e19d1c5d3bf907
  designer_said: compute_sequence/case.letters: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.letters
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 31e434a5bcc13ef884bb797b3a3988b099a5c69cc56011824299281dd0a67cfe
  designer_said: compute_sequence/case.empty_start: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.empty_start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5066ac0f599b2892cf825e07abf70961fc256541d9608f6c59ae329c8b02fd0d
  designer_said: compute_sequence/case.loop: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.loop
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: dac4d66e0f42ce1220a25c9ed3c4e5d2619b42c8c0037a021a8779c04c8853f9
  designer_said: compute_sequence/case.budget_zero: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_zero
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3b9802a0a323f38f619d0f545c5e0cd9b76fd1a265f2f8d61665b9a69efc4334
  designer_said: compute_sequence/case.budget_negative: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_negative
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9f25d7a974a7e791c4ccb2b1650cbdb99c236c0ccce7fa4013bfd2996d61766f
  designer_said: compute_sequence/case.budget_fraction: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_fraction
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 692db58f9a6ce181f656af3a14160c2e072ed66640651b71479b60977cf97357
  designer_said: compute_sequence/case.budget_letters: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_letters
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b8b497c6faa41ac661398682b5e284107961893e066e6cfe8bb5610f729c29e3
  designer_said: compute_sequence/case.spaces_around: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.spaces_around
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8b6ac81801a0c74160714594a976b0516b875d5f701526233dfc63e4b4f3aa7a
  designer_said: compute_sequence/case.leading_zero: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.leading_zero
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7cdf5f04146e952390cd9cbadb2d4a83e469007f6c57184f20ea043dbcb08e90
  designer_said: compute_sequence/case.plus_sign: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.plus_sign
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4760c65fb1405a9c104b22007f2da1e6d4ba7f0d597bf74dab7e6c7607e67d32
  designer_said: compute_sequence/case.comma: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.comma
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2a05d1f7144cd6433a3b8d9424071fc7428b68c261915574b9992eab1a4bdb63
  designer_said: compute_sequence/case.exponent: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.exponent
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0219b77a4c11cb1381273f6b4134d27b16e4953a8932aecb933c540f37549c9f
  designer_said: compute_sequence/case.too_large_first_step: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.too_large_first_step
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e0ce9ae27afa5cabe8dde18b6a7902334c75323812904e08d1d36d3354b89192
  designer_said: compute_sequence/case.too_large_start: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.too_large_start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 19b2edf90e1c7f86685e29bca0bc094e7e73293f6ae66f20891c2691cc45c327
  designer_said: compute_sequence/case.stranger: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.stranger
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 680878a2ca2c2b9c9bffe0e662574a83fc509aab06ce504553461e23962282a2
  designer_said: compute_sequence/case.no_name: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.no_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: dc2be7d2fc7035e51fecd8f76fa466769557564fb831cce2cc8ae3874e0ee05d
  designer_said: compute_sequence/case.wrong_case: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.wrong_case
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 120dc272604a56283b17be7af23406cf567482890482e30cdf368b7e535d64c1
  designer_said: compute_sequence/case.spaces_in_name: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.spaces_in_name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 12cd208be01b2e0f3d760f154333ea7f3c6fe0bb305863ecd78d915e18767fb3
  designer_said: compute_sequence/case.last_allowed_step: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.last_allowed_step
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9e081858beac77deb52f3b01698373c859589a0a8959f548fe00f62709d06bd4
  designer_said: compute_sequence/case.blank_budget: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.blank_budget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 138470fa751c01576271b00c5b7bb05179dd9e00e7d1cd457922c7d1468fd69e
  designer_said: compute_sequence/case.stranger_first: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.stranger_first
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b97bd890b124bd60fdfa83309d66229066555f4e8e8f7df71a1815a66d4636c2
  designer_said: compute_sequence/case.start_before_budget: confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.start_before_budget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4470d5b506865ec4476bb06bb592083d4fe20ab22f3952826d796b59025af22c
  designer_said: compute_sequence/case.seven (decision), compute_sequence/case.zero (decision), compute_sequence/case.budget_reached (decision), compute_sequence/case.one (decision), compute_sequence/case.negative (decision), compute_sequence/case.fraction (decision), compute_sequence/case.letters (decision), compute_sequence/case.empty_start (decision), compute_sequence/case.loop (decision), compute_sequence/case.budget_zero (decision), compute_sequence/case.budget_negative (decision), compute_sequence/case.budget_fraction (decision), compute_sequence/case.budget_letters (decision), compute_sequence/case.spaces_around (decision), compute_sequence/case.leading_zero (decision), compute_sequence/case.plus_sign (decision), compute_sequence/case.comma (decision), compute_sequence/case.exponent (decision), compute_sequence/case.too_large_first_step (decision), compute_sequence/case.too_large_start (decision), compute_sequence/case.stranger (decision), compute_sequence/case.no_name (decision), compute_sequence/case.wrong_case (decision), compute_sequence/case.spaces_in_name (decision), compute_sequence/case.last_allowed_step (decision), compute_sequence/case.blank_budget (decision), compute_sequence/case.stranger_first (decision), compute_sequence/case.start_before_budget (decision): confirmed in the package, from the CR compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.blank_budget; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_fraction; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_letters; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_negative; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_reached; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.budget_zero; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.comma; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.empty_start; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.exponent; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.fraction; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.last_allowed_step; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.leading_zero; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.letters; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.loop; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.negative; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.no_name; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.one; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.plus_sign; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.seven; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.spaces_around; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.spaces_in_name; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.start_before_budget; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.stranger; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.stranger_first; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.too_large_first_step; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.too_large_start; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.wrong_case; compute_sequence/testing.defaults, compute_sequence/testing.notation, compute_sequence/case.zero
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
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-2
  cr: 0
  answer_digest: 645ecb0e0da860fc389d40ffe072bf6ae199ea8923f260261cfadde53f038105
  designer_said: computation.work_out_the_sequence: confirmed in the package, from the CR purpose.collatz_step, purpose.play, record.result_log.start, record.result_log.step_budget, record.result_log.sequence, record.result_log.largest_value, compute_sequence/step_budget, compute_sequence/input.positive_integer, compute_sequence/step.limit, compute_sequence/step.first, compute_sequence/branch.complete, compute_sequence/branch.loop, compute_sequence/branch.budget, compute_sequence/branch.even, compute_sequence/branch.odd, compute_sequence/step.next
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-2
  cr: 0
  answer_digest: 416287e07f9e2a59139d05b90f24d2e9661f88cf22323d988ed04e110d20107d
  designer_said: computation.work_out_the_sequence: confirmed in the package, from the CR purpose.collatz_step, purpose.play, record.result_log.start, record.result_log.step_budget, record.result_log.sequence, record.result_log.largest_value, compute_sequence/step_budget, compute_sequence/input.positive_integer, compute_sequence/step.limit, compute_sequence/step.first, compute_sequence/branch.complete, compute_sequence/branch.loop, compute_sequence/branch.budget, compute_sequence/branch.even, compute_sequence/branch.odd, compute_sequence/step.next
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-3
  cr: 0
  answer_digest: 5e8b1dfd3b78a0c707b1958057ed712a0d61c914f96b3896765df9f6f61cec41
  designer_said: effect.append_the_run: confirmed in the package, from the CR purpose.keep_results, policy.no_records, policy.result_log, record.result_log.start, record.result_log.step_budget, record.result_log.sequence, record.result_log.largest_value, privacy.result_log, compute_sequence/step.save
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-3
  cr: 0
  answer_digest: 4a3e3389598b0e03445b402515af67addfe387037b0e27d2d980c8243035cfdf
  designer_said: effect.append_the_run: confirmed in the package, from the CR purpose.keep_results, policy.no_records, policy.result_log, record.result_log.start, record.result_log.step_budget, record.result_log.sequence, record.result_log.largest_value, privacy.result_log, compute_sequence/step.save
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
  answer_digest: 7b312a85fe8125278ff82ee442bb04a86b577d8b2bf5484eebf4656c995444bc
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.request_identity, policy.check_order, policy.first_refusal
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: b16903915e533413a5c3e8e5db9ef8acb317003a5bea4e9040cf87d76af52db4
  designer_said: request.activity_trail: confirmed in the package, from the CR privacy.activity_trail, policy.request_identity, policy.check_order, policy.first_refusal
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
  answer_digest: 8df2d19f4942174669cb1b2985c7fe5aad463e1e43989f5633f1909425e857eb
  designer_said: binding.work_out_the_sequence: confirmed in the package, from the CR policy.result_log, compute_sequence/input.start
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 098d6ddfba4787ff65e1f80abfeb8770f229e2f28e17fbace9cbe2b41ec9477d
  designer_said: binding.append_the_run: confirmed in the package, from the CR policy.result_log, compute_sequence/input.start
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 33068e8690251bffb1e0b0386a0e5d8c21d25131c89492d3fbe134da68870924
  designer_said: binding.work_out_the_sequence (platform constraint), binding.append_the_run (platform constraint): confirmed in the package, from the CR policy.result_log, compute_sequence/input.start
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 489f7b00b0f6a2c9c1238d9e1859f0106d50e664998d6610d3f34e0a4738e6e2
  designer_said: term.start: confirmed in the package, from the CR record.result_log.start
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 02cfca8f490eec43b7706524bbdbd1f25a4318c9835fced4027067ebdef2af10
  designer_said: term.step_budget: confirmed in the package, from the CR record.result_log.step_budget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 86ac01995aad625602773bfa6b47cc785fa1c837e2c52c99801c48e6eeaf1f5e
  designer_said: term.sequence: confirmed in the package, from the CR record.result_log.sequence
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 7bc701d50fa5fab328018fba180c117dcb4491d5c2af72615b0b5c140b5c9caa
  designer_said: term.largest_value: confirmed in the package, from the CR record.result_log.largest_value
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: ecb36e49e4204683c9ae662f3841af209dc437e03d9c69a4e752e97713348d70
  designer_said: term.name: confirmed in the package, from the CR actor.collatz_user, term.name
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 308f7501353598f05d469d6ca59b3378f9e3e0c1dd1a4fafec2b5b3cd618d9ad
  designer_said: term.start (decision), term.step_budget (decision), term.sequence (decision), term.largest_value (decision), term.name (decision): confirmed in the package, from the CR actor.collatz_user, term.name; record.result_log.largest_value; record.result_log.sequence; record.result_log.start; record.result_log.step_budget
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 1
  answer_digest: c4f9389889273405cf57d95b4ca9e443eb5e3b580b4f98c6970cef074156ae7f
  designer_said: profile.authority: confirmed in the package, from the CR CR_1:scope.owner_principal
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 86004e12b2622ec462df7c4aea5eebaf2e971f9c8d7a24cfc2c1be912006e9c4
  designer_said: actor.collatz_user: confirmed in the package, from the CR CR_1:actor.collatz_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 2424335d3e2c86a95d0d5d81c5cc4f6da0a1ca7f234b0ce22d9893e4b4fe00e3
  designer_said: actor.collatz_user: confirmed in the package, from the CR CR_1:actor.collatz_user, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 7d7f1b8351a500c9e4a94233c8f0800a4b1c127ed0df35bb6db01ebf0bc0ef90
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR CR_1:workflow.compute_sequence, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 11b909a24bb435181cf7354eda7d38e3f382f008487cc97f0312e3a25473885b
  designer_said: workflow.compute_sequence: confirmed in the package, from the CR CR_1:workflow.compute_sequence, CR_1:scope.change
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
