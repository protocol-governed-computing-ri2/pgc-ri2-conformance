# DOMAIN_DECISIONS_WEB_CONTACTS

identity: `web_contacts::DOMAIN_DECISIONS_WEB_CONTACTS` · ledger `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 39226a0466312451b35bb0bab8f55908dc352b67ab034fd1b0f950df5eb64cdb
  designer_said: DN-1: confirmed in the package, from the CR Q1.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 1278309911fe718642071379f21c48f71c6765406ec556d4d1b00fee6a84d32a
  designer_said: DN-2: confirmed in the package, from the CR Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q2.11, Q2.12, Q2.13, Q2.14, Q2.15, Q2.16, Q2.17, Q2.18, Q2.19, Q9.1, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 5b3330632e32e8fe93192740e84e5abc30f32e65c71ca4f2acd2c45feb0e7ee8
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 14c6c96714b28eba8258b4502fc24de1ccac54a20537309db32a29486afcf331
  designer_said: DN-9: confirmed in the package, from the CR Q6.15
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 51acda5862a17ac3ed29a1aafaffd1dfdf466837f21950fbdf22cdb99dcfb56f
  designer_said: DN-9: confirmed in the package, from the CR Q6.15
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 401354b17cc0f20d7a12a3b43340450a8420314537816cc4f13456670936c273
  designer_said: DN-10: confirmed in the package, from the CR Q2.16, Q6.12, Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: fb7519614dc2dc2584a225b099cd3c1bda6cbb5c38432cf1dcb1424e30c389f6
  designer_said: DN-10: confirmed in the package, from the CR Q2.16, Q6.12, Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 584bc43da2807e0973eca1f613a363458d94f3cfbab42f01a3f0b23a1c1f19fa
  designer_said: DN-10 (decision): confirmed in the package, from the CR Q2.16, Q6.12, Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: a2d5568851ae4d0ec412c985340970034843feace50f8d3c921b4ae2740d493a
  designer_said: DN-3: confirmed in the package, from the CR header
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 6af37f8b17fd8969dde1b10677a69ce05f4b12cce4cd26f243c64cb802b028d3
  designer_said: DN-4: confirmed in the package, from the CR Q2.20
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
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: AC-3: confirmed in the package, from the CR Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 4fa424698a15ba03da9fd7e20c2d388a4737396714c0c0bd1a9c7a326da4847e
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision): confirmed in the package, from the CR Q3.1, Q3.4, Q8.13; Q3.2, Q8.14; Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 4d78fabfe99e608d6364d88f92ba94658b0df3c134395c47940f53121fac9676
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e2278d9394f26399db5ca79fe8071f41cb8285862bcb324d592dbe334d0bfc4a
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 3b9f74ea2358342cbd48cb9a499eac6aa70081040b502706fb3ca29703de8ed9
  designer_said: SD-1: confirmed in the package, from the CR Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 4107315a780acccb25756e36cdd5e2a580543e15272b4d9aad2d0682f53b80d0
  designer_said: SD-1: confirmed in the package, from the CR Q6.1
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
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ec833f0c9697782af4876c213f3edc01ba40b1293fe418fd216d368525220ea9
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 23950e6948f059529d6a29404e1f3926b622d017bd6aa7f711b4adc928a51f94
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 57baae48918fb50ccc3b4834cbbf8c3d25d8a85dab52bfac529dfe127d79548e
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: fbf1b253cc6e25445b62ea1f42fa1af1aef0491e95535e981c14bcfcbd94edba
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 113726ded97ca3d08dacebf069075ca2d39ac054baeb2dd981f911796206a696
  designer_said: RU-1: confirmed in the package, from the CR Q4.3, Q4.6, Q4.8, Q4.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: fa38a84426ee3de519b8d37e27b49cb9279b3e09bc719c4501e90d8ad69e324f
  designer_said: RU-2: confirmed in the package, from the CR Q4.3, Q4.4, Q4.5, Q4.14, Q4.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 9159d5426e67d82e4000136f877f9494c5968976176b0bc00d9389fa4a311634
  designer_said: RU-3: confirmed in the package, from the CR Q4.6, Q4.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 7be201a5d8e8ed9e31d59483dfa3f68482a3946ec972647928c1af49b4bbbfa1
  designer_said: RU-5: confirmed in the package, from the CR Q4.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 627d94d913aa56639af7df8b9e5481d51a39b268cf74c6c3d03516c58931a148
  designer_said: RU-1 (decision), RU-2 (decision), RU-3 (decision), RU-5 (decision): confirmed in the package, from the CR Q4.21; Q4.3, Q4.4, Q4.5, Q4.14, Q4.27; Q4.3, Q4.6, Q4.8, Q4.13; Q4.6, Q4.14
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
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: bdecbd31e7f9e8b20fa8ab0db99b466292a3d6fc92dbcffd7aefb2e196142cfa
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision): confirmed in the package, from the CR Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 926f8485f0c58dc993fa1cb6bab7823b5966b261eb618eae36c73a2ad5504808
  designer_said: RN-15: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ebc8717cb4d76f48b6f39a1e13be95438788e7865f1622966a6f6f082105ee08
  designer_said: RN-16: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5308f8bc8d2025e1dd7eb54d9ef1b007313ddbcace0fc27ce8da5f015ee8a6c9
  designer_said: RN-17: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 98b107335e56ea001b2cb2fea7e55b0e783ecf7b058ee7fb5f02b6d4f74756b3
  designer_said: RN-19: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 86880805b78746b9967d9503501180af6bb5efcc83d4040b153301cb1c991fe1
  designer_said: RN-20: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5d9c4bb1b7ee8245d29d9d42d9bd20da372489b29f2e919e9e1c064259171a24
  designer_said: RN-22: confirmed in the package, from the CR Q10.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 057b610a675c4a130968409292c353e7650941b0319153c87321f631919c347a
  designer_said: RN-23: confirmed in the package, from the CR Q10.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 136d3267422033c2ab2f74f64132b6d0d39f6ada72c3f807d9bddf346a795599
  designer_said: RN-24: confirmed in the package, from the CR Q10.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7b8135eae98a2aab3ee81b03e8f87aa4aa462c4194363847a49f289fe3d3dbfa
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision): confirmed in the package, from the CR Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.20; Q10.21; Q10.22; Q10.23; Q10.24; Q10.25; Q10.26; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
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
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2; Q6.9, Q4.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 6bd3e9388ad333245622ca6b325fc0e0a6f922af76b89a1d9d620ca675393256
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2; Q6.9, Q4.22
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
  answer_digest: 6b9224196e6f406f7ca090ca86cb517d560934a0fcd19c4cf5159e21be5a39e8
  designer_said: RQ-1: confirmed in the package, from the CR Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: cccea977d12106a9752d7117cbd4dd06deb16d58216e5a1e9cb8be738628e9d7
  designer_said: RQ-1: confirmed in the package, from the CR Q6.15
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
  designer_said: TM-1: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: TM-2: confirmed in the package, from the CR Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: TM-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: TM-4: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: TM-5: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: TM-6: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: TM-7: confirmed in the package, from the CR Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 7522a3ccf3e317e9cd1888364a18682cfa2b6e5a936fa70a1beef8edd5355fb7
  designer_said: TM-8: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: TM-9: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-10: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-11: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: TM-12: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 9f0b1a80a159cfd7e6b70cebd239514f54404e3f9b4d105372093d32ed3bc11f
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision): confirmed in the package, from the CR Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 1
  answer_digest: c743b46fae863d96deeeee9e625d20a5214a586d43ab0e842061a43d128914e0
  designer_said: DN-2: confirmed in the package, from the CR CR_1:Q9.1, CR_1:Q9.2, CR_1:Q9.3, CR_1:Q9.4, CR_1:Q9.5, CR_1:Q9.6, CR_1:Q9.9, CR_1:Q11.1, CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR CR_1:Q4.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: ec4cbecad41bd0e1c3decffdaf32bf7f05a553b8dc45c364b2cd8aed927c2a93
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.10; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 1
  answer_digest: ffa711648b4027e3d8e68b6b2e6cdda31c225ad10184b113b9830a8da352f819
  designer_said: DN-4: confirmed in the package, from the CR CR_1:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: AC-3: confirmed in the package, from the CR Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: AC-4: confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 2fa530d9e21a246f60a18a54e53dcc4a004e418681896bfa311f78ab0c474506
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision), AC-4 (decision): confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13; Q3.1, Q3.4, Q8.13; Q3.2, Q8.14; Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR CR_1:Q4.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 2b0d793baa6af2778602ce9df62702be7ce2f84319b07e019b67b5009acb4f80
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a2db4f5f383b1a971d68a85ad5d34e260646219f49dfa7f4dba0945be0767136
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 9a8c40f896e36587311cac739a437b76a788eb3721ff3aa66d386fec8c8d2431
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 29af95f9aad2448848542f792b8d3405842e2320795ac1b439577fdfe525358c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 7dc57bea0ab621ac7aad09ea6cec0908606430088d8d9ed49425587a5a8d296f
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: fbac126f48f8dcb0f3af479f5b453a1c2da5555da89229358528c843918da230
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: e159754591230607d1b6d98d983fd40229a40732c4adeed23c2fc3cccbbf5287
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.10; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR CR_1:Q4.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 6f3e5d0b25fd73a7b39c09073c1cbf512d121a627060e44790755b2838f0219f
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.10; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: b2222c74c3a66c00fe8331597ee8d13b6c7d4ba258cc0422555f625382ead116
  designer_said: DN-6: confirmed in the package, from the CR CR_1:Q2.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 5e041cbea887026045e34f9e4d92a56e2ccde5cb5c9a18d256b61891f77a8008
  designer_said: DN-6: confirmed in the package, from the CR CR_1:Q2.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 90aea3de018f190ee859b0c1cf4c6f9f0dcbeeb06ffa678178cca86d5d3a5cde
  designer_said: WF-3: confirmed in the package, from the CR CR_1:Q4.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 23950e6948f059529d6a29404e1f3926b622d017bd6aa7f711b4adc928a51f94
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 57baae48918fb50ccc3b4834cbbf8c3d25d8a85dab52bfac529dfe127d79548e
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b8937a9de91efa7fcc0da1d0a8e6f20447c736e8ddb69c64808aa322c8b1bcae
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.10; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: EV-7: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: EV-9: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: EV-10: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: EV-11: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: EV-12: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 642ea8b21f5f732104b5d35c0ffd515ebf2bfffe7ce24a5c6bd0a068bba39a93
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision), EV-10 (decision), EV-11 (decision), EV-12 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10; CR_1:Q7.1, CR_1:Q8.11; CR_1:Q7.1, CR_1:Q8.12; CR_1:Q7.1, CR_1:Q8.7; CR_1:Q7.1, CR_1:Q8.8; CR_1:Q7.1, CR_1:Q8.9; Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e6090b2c85492bf7270b6304b6466ff183f5a36e2afd64c375f13a2b28fcac5a
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: LS-2: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: LS-3: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: LS-4: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: LS-5: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: LS-6: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: 8a723eb4e6b8bf5de8427dee83045490acd8ba443449a755258650d1f6ebc71e
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision), LS-6 (decision): confirmed in the package, from the CR CR_1:Q4.2; CR_1:Q4.3, CR_1:Q4.8; CR_1:Q4.4, CR_1:Q4.8; CR_1:Q4.5, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: 43c2a5ca2e03cc415d8be76c68f2f7243b8b4108d2a08679a48240ac3733325d
  designer_said: DL-1: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 1
  answer_digest: b274164c9e4707a27c63f29ca2db7f647f756541a53824af9e06d54fe0e350bb
  designer_said: DL-1: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: b987a2987b2505c6f0a121667a3987c7498bb279cf3159a63cebeaba15e6010c
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2, CR_1:Q4.1, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.7; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: bb6a6388eadbe6b6bbb1fb5bc7f8eb5ff035bd2ffc605c213a01cd51a66b5451
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2, CR_1:Q4.1, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.7; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 3fb4e1b3595c24f10c41cb380ad50bf3bf587a4889450638abc23584a6038c37
  designer_said: RQ-1: confirmed in the package, from the CR CR_1:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 1bcd11dcf51065fafeafca7b3a801e14c3ef7e1adec6937626b6b359d56e7835
  designer_said: RQ-1: confirmed in the package, from the CR CR_1:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 809cae873ba03a6eafa2e191523a384c0adabe5798cd5499da2c91bd24542ebb
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: TM-1: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: TM-2: confirmed in the package, from the CR Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: TM-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: TM-4: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: TM-5: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: TM-6: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: TM-7: confirmed in the package, from the CR Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: d1491366030fec73049aac2d508f317b4e7c3326fe68893c2bc774571f3ce40f
  designer_said: TM-8: confirmed in the package, from the CR CR_1:Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: TM-9: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-10: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-11: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: TM-12: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: TM-13: confirmed in the package, from the CR CR_1:Q6.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: TM-14: confirmed in the package, from the CR CR_1:Q6.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 7d747b0f4b3f1fbfd1b30e7e60359d6f77a1595d339bfb22a44d46245d1904e3
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision): confirmed in the package, from the CR CR_1:Q6.5; CR_1:Q6.6; CR_1:Q6.7; Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 2
  answer_digest: bfb06299de25f61414f7a5ae23f4f85514f919beacf08e2742c462907bcf7dec
  designer_said: DN-2: confirmed in the package, from the CR CR_2:Q9.1, CR_2:Q9.2, CR_2:Q9.3, CR_2:Q9.4, CR_2:Q9.5, CR_2:Q9.6, CR_2:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 90aea3de018f190ee859b0c1cf4c6f9f0dcbeeb06ffa678178cca86d5d3a5cde
  designer_said: WF-3: confirmed in the package, from the CR CR_1:Q4.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 83285f1eea270f64cd75656fb91340cd606336324c0e5660e947d406b5f853ff
  designer_said: WF-5: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 57baae48918fb50ccc3b4834cbbf8c3d25d8a85dab52bfac529dfe127d79548e
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 0810be84fe7ef3b07442b54d09c3dc934d72e3e1278038dc2b741da08fea0a8f
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.10; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_2:Q4.1, CR_2:Q4.2; Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d73cc7b5f06d406fb7c2d28882e36d84ad0463b988c79293cc51cd58d467d325
  designer_said: RN-44: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d5e1236c5d7c74358dc7a28dd869ad95f48463f47fee31edff8a3f0499a41281
  designer_said: RN-45: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: af0ddad3cc28885fdee29d895c7064e30b8f9e8b7a402f8ecc98aa6d5bf33f33
  designer_said: RN-46: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 210173f143d2e0c954d113e34750422f83a28abe822c703653fbf51d91f1f6ed
  designer_said: RN-47: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 31ddbd9569c76e1b167b25162fd8a415b4ac603149ba0abd0ab136a3fc420dde
  designer_said: RN-48: confirmed in the package, from the CR CR_2:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 54b89401742a43c7359dcc60ca4bbd9cdff83498d94dbf19e4338e872e6b10cb
  designer_said: RN-49: confirmed in the package, from the CR CR_2:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 3a1072c8825b716dc934d064f943222b116dd1a687213569f0f3973d8e22fe3c
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision), RN-44 (decision), RN-45 (decision), RN-46 (decision), RN-47 (decision), RN-48 (decision), RN-49 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_2:Q10.6; CR_2:Q10.7; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 601a13b1235f8135ad0643f40321e59bcf87f31c87047d26509359f9488d07a7
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_2:Q6.1, CR_2:Q4.1; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: ec23f8ea11afd29319980a38a1ff952cc0bc3aa14218616f30c015b044ecb80f
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_2:Q6.1, CR_2:Q4.1; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 3
  answer_digest: c22adb58e7c1067f589ec228d54043660181fc2d1a4c7c6c03b5408c0c51a6d2
  designer_said: DN-2: confirmed in the package, from the CR CR_3:Q9.1, CR_3:Q9.2, CR_3:Q9.3, CR_3:Q9.4, CR_3:Q9.5, CR_3:Q9.6, CR_3:Q9.7, CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: f5bc2397975506b1a9363e191609f60e7062d63a8f9ea920e1e0fb6b9ac1aaaf
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_3:Q4.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 2b0d793baa6af2778602ce9df62702be7ce2f84319b07e019b67b5009acb4f80
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: a2db4f5f383b1a971d68a85ad5d34e260646219f49dfa7f4dba0945be0767136
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 9a8c40f896e36587311cac739a437b76a788eb3721ff3aa66d386fec8c8d2431
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 29af95f9aad2448848542f792b8d3405842e2320795ac1b439577fdfe525358c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 7dc57bea0ab621ac7aad09ea6cec0908606430088d8d9ed49425587a5a8d296f
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: fbac126f48f8dcb0f3af479f5b453a1c2da5555da89229358528c843918da230
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: 908e4917c6d453f575022c41d2d8b0f498709ac653a9017a57c30892819efc23
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 3
  answer_digest: f6a963708056cea3111309de1fae76f788aecc8d5d11d454306c20053bdd6398
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_3:Q4.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 712b932d71b7c4adaaa275bde1bf7295e226f6ff269417f63c27d0f4615539c4
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_3:Q4.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: 6cf53d37d0b73e1543ce364c0674a048830ce3fff627c99173849b51e0139cf8
  designer_said: DN-6: confirmed in the package, from the CR CR_3:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: ccd54ebe9ce1e90e3dfe292ee718ee08b8a46f422fce66158bf39e01bb0e0bbc
  designer_said: DN-6: confirmed in the package, from the CR CR_3:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: fb07dd9898607735706d8c71b056e171aee9d5e9a18eed3acd4dafca1f7cdf2a
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: aff12e5a508dda50f32f9ec7cf9a17880b7cb1604123096baf1aa5275821b94f
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 605ce25ecb5ea30b6c6a3498b8ded6a436f3c6886fc05767dcb8a6638f3acd30
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 755e2bd0899bcf747d7daf12dbd01ef6b2299d4518cd319eee9b1cd17f1810de
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_3:Q4.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: EV-7: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: EV-9: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: EV-10: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: EV-11: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: EV-12: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: EV-13: confirmed in the package, from the CR CR_3:Q7.1, CR_3:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 3
  answer_digest: 0746c3cb4de83e8caf5068e8e6b74b0fab9c69ff4301843fc4518ddee3eaaaa1
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision), EV-10 (decision), EV-11 (decision), EV-12 (decision), EV-13 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10; CR_1:Q7.1, CR_1:Q8.11; CR_1:Q7.1, CR_1:Q8.12; CR_1:Q7.1, CR_1:Q8.7; CR_1:Q7.1, CR_1:Q8.8; CR_1:Q7.1, CR_1:Q8.9; CR_3:Q7.1, CR_3:Q8.2; Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d73cc7b5f06d406fb7c2d28882e36d84ad0463b988c79293cc51cd58d467d325
  designer_said: RN-44: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d5e1236c5d7c74358dc7a28dd869ad95f48463f47fee31edff8a3f0499a41281
  designer_said: RN-45: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: af0ddad3cc28885fdee29d895c7064e30b8f9e8b7a402f8ecc98aa6d5bf33f33
  designer_said: RN-46: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 210173f143d2e0c954d113e34750422f83a28abe822c703653fbf51d91f1f6ed
  designer_said: RN-47: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 31ddbd9569c76e1b167b25162fd8a415b4ac603149ba0abd0ab136a3fc420dde
  designer_said: RN-48: confirmed in the package, from the CR CR_2:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 54b89401742a43c7359dcc60ca4bbd9cdff83498d94dbf19e4338e872e6b10cb
  designer_said: RN-49: confirmed in the package, from the CR CR_2:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a7a188ee961230d67e5f07182e5368550f456b756557e8f8fb103b80858d8d45
  designer_said: RN-50: confirmed in the package, from the CR CR_3:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b120ee8a2d0ead5aa07723e2ec0becc2315edf1c2a8118ca19fbfd06b98dbe9f
  designer_said: RN-51: confirmed in the package, from the CR CR_3:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 30cb630563fc63b63b595d7ed55faa2c154467edc769dda9ad1c87907abc16bc
  designer_said: RN-52: confirmed in the package, from the CR CR_3:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f8762a25d3420cd7335dcfd451276702f1e8c20e997c928078ba667d25d7bdfe
  designer_said: RN-53: confirmed in the package, from the CR CR_3:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: c8a187d2216a85c4f766c1f43233d42e615f4324649e9bd0567c2126eb44008a
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision), RN-44 (decision), RN-45 (decision), RN-46 (decision), RN-47 (decision), RN-48 (decision), RN-49 (decision), RN-50 (decision), RN-51 (decision), RN-52 (decision), RN-53 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_2:Q10.6; CR_2:Q10.7; CR_3:Q10.2; CR_3:Q10.3; CR_3:Q10.4; CR_3:Q10.5; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 71f59d301311414df6785aab81b595f5c061e43436f96380689a2737923dc747
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_3:Q6.1, CR_3:Q4.1, CR_3:Q4.4; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 3
  answer_digest: 96e1dfe650d1ca62c2010b7d243c9bd1f608479e2ad14bb3b7e8dd5e28b80f6b
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_3:Q6.1, CR_3:Q4.1, CR_3:Q4.4; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 3
  answer_digest: fbbc796fbe6f261553c828244f11aaad385d44a0bf48e4d8198178950523e6c3
  designer_said: RQ-1: confirmed in the package, from the CR CR_3:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 3
  answer_digest: 310da8449ab1b05c10b043cf848fc4311736432679ceba4894f530492c8a2ed0
  designer_said: RQ-1: confirmed in the package, from the CR CR_3:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: TM-1: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: TM-2: confirmed in the package, from the CR Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: TM-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: TM-4: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: TM-5: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: TM-6: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: TM-7: confirmed in the package, from the CR Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: fd1526200547031c56c9d00d94a16484335a9aefc6e2031f99eb57db89170987
  designer_said: TM-8: confirmed in the package, from the CR CR_3:Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: TM-9: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-10: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-11: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: TM-12: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: TM-13: confirmed in the package, from the CR CR_1:Q6.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: TM-14: confirmed in the package, from the CR CR_1:Q6.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: TM-15: confirmed in the package, from the CR CR_3:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 3
  answer_digest: 44a82830cffd3e7187e812044fd3b9dbe07afb8cbfcfcef624d32e86b325f1b5
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision): confirmed in the package, from the CR CR_1:Q6.6; CR_1:Q6.7; CR_3:Q6.3; CR_3:Q6.4; Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 4
  answer_digest: ae8adc04804d629e6d3771d0fc007e89da9072ac009ce73b1b5da840efbb8522
  designer_said: DN-2: confirmed in the package, from the CR CR_4:Q9.1, CR_4:Q9.2, CR_4:Q9.3, CR_4:Q9.4, CR_4:Q9.5, CR_4:Q9.6, CR_4:Q4.1, CR_4:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: d85a4108ffd78981c8fdd0b24096e3488aa0aa4218a1c385e459c2ecc864d155
  designer_said: WF-5: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: WF-15: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 4
  answer_digest: ee2ddcb744fc0bb23fe6c77a68f559f5a198b2823306c87ed5eb265a9ebdb0fd
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_4:Q4.2; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: AC-3: confirmed in the package, from the CR Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: AC-4: confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: be769b81491be332a0901880cb6d380d0b8c3745517863cf57100b9942d7259e
  designer_said: AC-5: confirmed in the package, from the CR CR_4:Q3.1, CR_4:Q3.2, CR_4:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 4
  answer_digest: f851934b26c75a1a338d5a458ff3fb543a657c728a67baa05c00aef6d7d946e2
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision), AC-4 (decision), AC-5 (decision): confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13; CR_4:Q3.1, CR_4:Q3.2, CR_4:Q8.7; Q3.1, Q3.4, Q8.13; Q3.2, Q8.14; Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 2b0d793baa6af2778602ce9df62702be7ce2f84319b07e019b67b5009acb4f80
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: a2db4f5f383b1a971d68a85ad5d34e260646219f49dfa7f4dba0945be0767136
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 9a8c40f896e36587311cac739a437b76a788eb3721ff3aa66d386fec8c8d2431
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 29af95f9aad2448848542f792b8d3405842e2320795ac1b439577fdfe525358c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 7dc57bea0ab621ac7aad09ea6cec0908606430088d8d9ed49425587a5a8d296f
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: fbac126f48f8dcb0f3af479f5b453a1c2da5555da89229358528c843918da230
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 908e4917c6d453f575022c41d2d8b0f498709ac653a9017a57c30892819efc23
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 9009ea00318f0fef23d737301dac7a40b81c7f15c608710d0df2c150c4e6d7b3
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: 2e95651fc8b696a3a7f1f3a34953e1a9fbf0638fd4c6670f3d0ef3cdd6d640c9
  designer_said: WF-15: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 4
  answer_digest: f5c5345e10a0924796c155ead26b1c34aea44989cfec02eb8d9a020dacc081e9
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_4:Q4.2; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: WF-15: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 4
  answer_digest: dfdcb3af496deec39452c708a9ffbd63c395685450248eca44d22ec9eeafce0d
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_4:Q4.2; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 4
  answer_digest: e6fb5eed6e22e832f1d6068c327ad5839df7afa811586fe9a71185a604882d03
  designer_said: DN-6: confirmed in the package, from the CR CR_4:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 4
  answer_digest: b7c9cc0dc925c84fa4cd86d6456d8cdd2b2b0ab3b4ecce0771ed933296073a45
  designer_said: DN-6: confirmed in the package, from the CR CR_4:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: e53283af2f8bb48b3cc0d1cc7e3021e9c2473efce851720842533aea18fe73cc
  designer_said: WF-3: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 2e352106803974ca1eaeb879ae5f3cc2b0bf0a731e389b89ab28cb11614e329d
  designer_said: WF-5: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 5d2438251eb1e77c0944449bb313e7f0173e650ab97f61baeaf85fdd58015c07
  designer_said: WF-6: confirmed in the package, from the CR CR_4:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: f86d9bcc01dffbf6d329451b22c9ebdfcec6cee0974e745159a98ff3595d7d1a
  designer_said: WF-12: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: 11aecb4586e6427aa0a7dca74d314a5cd5625ed0473aaf719611ae36f0baa2f4
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: ab79dea5f8d8debcdd3d404dea402e2b096f0fffe298adc3ac210d5b37bb2c85
  designer_said: WF-15: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 4
  answer_digest: b1f4b7f9021feb68d28ef94c9a6f2202968faf968ce6a3fbd15386e158e7c602
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.2, CR_1:Q4.12, CR_1:Q8.6, CR_1:Q8.12, CR_1:Q8.20; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_4:Q4.2; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q4.5, CR_4:Q8.2, CR_4:Q8.4, CR_4:Q8.6; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: EV-7: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: EV-9: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: EV-10: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: EV-11: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: EV-12: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: EV-13: confirmed in the package, from the CR CR_3:Q7.1, CR_3:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: EV-14: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: EV-15: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 4
  answer_digest: 92b7a84107db073dd6c24fa358e40b77c6c4269fdd5afc35a71a975d993c0473
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision), EV-10 (decision), EV-11 (decision), EV-12 (decision), EV-13 (decision), EV-14 (decision), EV-15 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10; CR_1:Q7.1, CR_1:Q8.11; CR_1:Q7.1, CR_1:Q8.12; CR_1:Q7.1, CR_1:Q8.7; CR_1:Q7.1, CR_1:Q8.8; CR_1:Q7.1, CR_1:Q8.9; CR_3:Q7.1, CR_3:Q8.2; CR_4:Q7.1, CR_4:Q8.3; CR_4:Q7.1, CR_4:Q8.4; Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: d73cc7b5f06d406fb7c2d28882e36d84ad0463b988c79293cc51cd58d467d325
  designer_said: RN-44: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: d5e1236c5d7c74358dc7a28dd869ad95f48463f47fee31edff8a3f0499a41281
  designer_said: RN-45: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: af0ddad3cc28885fdee29d895c7064e30b8f9e8b7a402f8ecc98aa6d5bf33f33
  designer_said: RN-46: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 210173f143d2e0c954d113e34750422f83a28abe822c703653fbf51d91f1f6ed
  designer_said: RN-47: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 31ddbd9569c76e1b167b25162fd8a415b4ac603149ba0abd0ab136a3fc420dde
  designer_said: RN-48: confirmed in the package, from the CR CR_2:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 54b89401742a43c7359dcc60ca4bbd9cdff83498d94dbf19e4338e872e6b10cb
  designer_said: RN-49: confirmed in the package, from the CR CR_2:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: a7a188ee961230d67e5f07182e5368550f456b756557e8f8fb103b80858d8d45
  designer_said: RN-50: confirmed in the package, from the CR CR_3:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: b120ee8a2d0ead5aa07723e2ec0becc2315edf1c2a8118ca19fbfd06b98dbe9f
  designer_said: RN-51: confirmed in the package, from the CR CR_3:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 30cb630563fc63b63b595d7ed55faa2c154467edc769dda9ad1c87907abc16bc
  designer_said: RN-52: confirmed in the package, from the CR CR_3:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: f8762a25d3420cd7335dcfd451276702f1e8c20e997c928078ba667d25d7bdfe
  designer_said: RN-53: confirmed in the package, from the CR CR_3:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 98759e668ec407e17e85a12f4a219cc4e20bf444a2e2f05233114b1c3815aec3
  designer_said: RN-55: confirmed in the package, from the CR CR_4:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 626e46c67f5c3fd40ceaae7b7853e822ff426ec84f628b5355b9657dd6f4ce50
  designer_said: RN-56: confirmed in the package, from the CR CR_4:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 4439c0e296e3cc864ce95025d529c7c300f04e8581d5142d3d4aeaed42eef252
  designer_said: RN-57: confirmed in the package, from the CR CR_4:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 0fc504980f607e8c946757a556f67ec85126b97f8ac27eae513dc8f673f068aa
  designer_said: RN-58: confirmed in the package, from the CR CR_4:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: e5c2197ca69383cce9e61e2e59101392bf8fa39da15902a542bae50ab5522296
  designer_said: RN-59: confirmed in the package, from the CR CR_4:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: 14c939dce7147b053047d3730ddbc1c01851668fd417cbcaceb6f3cebacfec4d
  designer_said: RN-60: confirmed in the package, from the CR CR_4:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 4
  answer_digest: e7b02f8f51ad60e49d24972e0a08171263ada6947fe571f45a6c058f8bc5b0d5
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision), RN-44 (decision), RN-45 (decision), RN-46 (decision), RN-47 (decision), RN-48 (decision), RN-49 (decision), RN-50 (decision), RN-51 (decision), RN-52 (decision), RN-53 (decision), RN-55 (decision), RN-56 (decision), RN-57 (decision), RN-58 (decision), RN-59 (decision), RN-60 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_2:Q10.6; CR_2:Q10.7; CR_3:Q10.2; CR_3:Q10.3; CR_3:Q10.4; CR_3:Q10.5; CR_4:Q10.2; CR_4:Q10.3; CR_4:Q10.4; CR_4:Q10.5; CR_4:Q10.6; CR_4:Q10.7; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: LS-2: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: LS-3: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: LS-4: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: LS-5: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: LS-6: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: LS-7: confirmed in the package, from the CR CR_4:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 4
  answer_digest: 42a9dfa5811e2d2f7c5d03ae3af09cbd0a0f337e32afba0b74343b6249e68429
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision), LS-6 (decision), LS-7 (decision): confirmed in the package, from the CR CR_1:Q4.2; CR_1:Q4.3, CR_1:Q4.8; CR_1:Q4.4, CR_1:Q4.8; CR_1:Q4.5, CR_1:Q4.8; CR_4:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 4
  answer_digest: 8b7d3196f51ab5f3f97a34e87e678e9f9b7241068cb16cab4786118689709fac
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_4:Q6.1, CR_4:Q4.1, CR_4:Q4.2; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 4
  answer_digest: 2c84dc96001ec193c82464233a43e39172edbd366e0a9d5d7e275a1f62e6e94c
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_4:Q6.1, CR_4:Q4.1, CR_4:Q4.2; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 4
  answer_digest: dbc9ca8b6270c6c142ba5f26cc3a69f4961e29f09250ef766ab8891f96860bb2
  designer_said: RQ-1: confirmed in the package, from the CR CR_4:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 4
  answer_digest: 671112188b2bc7ebe72c4a4f935fb14ed0444f959831ed1a36d328c1c12ca425
  designer_said: RQ-1: confirmed in the package, from the CR CR_4:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 4
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 4
  answer_digest: c64bd8ccf52870bc76c5f00673bd319ca05d03f3908e49c914c63468fe692695
  designer_said: SV-2: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 4
  answer_digest: ea6a8fe56f4e07e7fbb5df153a1f5aa1ed6ff15b4f0ba6c01ba71272c6ec0475
  designer_said: SV-1 (decision), SV-2 (decision): confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: TM-1: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: TM-2: confirmed in the package, from the CR Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: TM-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: TM-4: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: TM-5: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: TM-6: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: TM-7: confirmed in the package, from the CR Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 5b547b325956f11702776c37c895dcc9c0a4fbfb9d4d15bc86f1bf00e391c72d
  designer_said: TM-8: confirmed in the package, from the CR CR_4:Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: TM-9: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-10: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-11: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: TM-12: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: TM-13: confirmed in the package, from the CR CR_1:Q6.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: TM-14: confirmed in the package, from the CR CR_1:Q6.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: TM-15: confirmed in the package, from the CR CR_3:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: dcebf1ca14a398c133b1d569cb391ccada29d1ba98e648043b54de58ae60399b
  designer_said: TM-16: confirmed in the package, from the CR CR_4:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 4
  answer_digest: 4857fbe322158e95ef26b39a72f09b7fa471f1deed84fb4063e850d150b61381
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision), TM-16 (decision): confirmed in the package, from the CR CR_1:Q6.6; CR_1:Q6.7; CR_3:Q6.4; CR_4:Q6.3; CR_4:Q6.4; Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 5
  answer_digest: ad67ddc91e18f6ed5da3382e39def5daf283cf7233f98321c9e80fe3ca6f376b
  designer_said: DN-2: confirmed in the package, from the CR CR_5:Q9.1, CR_5:Q9.2, CR_5:Q9.3, CR_5:Q9.4, CR_5:Q9.5, CR_5:Q9.6, CR_5:Q4.1, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 5367c5c7f3c3b3f1b743f28093c2c42e1f5013269fb5e06734200df63a6e9e6e
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 5
  answer_digest: 881111c05c4ded0b5b0459cc18eb6aff0c0f61fc15be00e7d3afbe8784cddbbe
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 2b0d793baa6af2778602ce9df62702be7ce2f84319b07e019b67b5009acb4f80
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: a2db4f5f383b1a971d68a85ad5d34e260646219f49dfa7f4dba0945be0767136
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 9a8c40f896e36587311cac739a437b76a788eb3721ff3aa66d386fec8c8d2431
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 29af95f9aad2448848542f792b8d3405842e2320795ac1b439577fdfe525358c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 7dc57bea0ab621ac7aad09ea6cec0908606430088d8d9ed49425587a5a8d296f
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 3d2ba48c7d1f5bb64586a6fdd578769179590a41009326645e0b3114ace402d3
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 908e4917c6d453f575022c41d2d8b0f498709ac653a9017a57c30892819efc23
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 9009ea00318f0fef23d737301dac7a40b81c7f15c608710d0df2c150c4e6d7b3
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 13b9848bc4c4825d1f11a406ec9569c46874d5f5c2ef4fd7e4cac274c0696537
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 5c37fda36b10cf74b2866b0dc19fcf252f61bf35e2b42c15dcb2afb7bae63a49
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 36ba56c12455c625208eda66ddaac8733a25c153fb212e9057c1de1d315db8a3
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 5
  answer_digest: 5cd6499c2d704be19e7e029aa2dea5822e727fb8b17882083cede0846cf5d373
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 5
  answer_digest: 31f849c079a6b6410a3eaaf81c1cb19a1e089dbcbdbb8c2a9e0bfc803dcacc2e
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 5
  answer_digest: c94935e952a386879c270c022973c41c6a44f26932edd27c064593c5a1eb6671
  designer_said: DN-6: confirmed in the package, from the CR CR_5:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 5
  answer_digest: 8a0c231e7d568327a5446ad6e289847e6ca5703ba59df10b4a9a54b01a84adce
  designer_said: DN-6: confirmed in the package, from the CR CR_5:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 522b8f2cbd1b2519ca039d23e5387a7a7c53c163d189e25ad5d09301a8f7799a
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: 11aecb4586e6427aa0a7dca74d314a5cd5625ed0473aaf719611ae36f0baa2f4
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 5
  answer_digest: c64b7cac75d6a045a2094862bc85e942e8a7e612fac0e120524c2ffa78d043c8
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: EV-7: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: EV-9: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: EV-10: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: EV-11: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: EV-12: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: EV-13: confirmed in the package, from the CR CR_3:Q7.1, CR_3:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: EV-14: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: EV-15: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: EV-16: confirmed in the package, from the CR CR_5:Q7.1, CR_5:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: EV-17: confirmed in the package, from the CR CR_5:Q7.1, CR_5:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 5
  answer_digest: 6027f09820bb96074eb559e1b5630ac90c9b71c9bc2aeaee0040a72f1c98418d
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision), EV-10 (decision), EV-11 (decision), EV-12 (decision), EV-13 (decision), EV-14 (decision), EV-15 (decision), EV-16 (decision), EV-17 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10; CR_1:Q7.1, CR_1:Q8.11; CR_1:Q7.1, CR_1:Q8.12; CR_1:Q7.1, CR_1:Q8.7; CR_1:Q7.1, CR_1:Q8.8; CR_1:Q7.1, CR_1:Q8.9; CR_3:Q7.1, CR_3:Q8.2; CR_4:Q7.1, CR_4:Q8.3; CR_4:Q7.1, CR_4:Q8.4; CR_5:Q7.1, CR_5:Q8.3; CR_5:Q7.1, CR_5:Q8.4; Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: d73cc7b5f06d406fb7c2d28882e36d84ad0463b988c79293cc51cd58d467d325
  designer_said: RN-44: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: d5e1236c5d7c74358dc7a28dd869ad95f48463f47fee31edff8a3f0499a41281
  designer_said: RN-45: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: af0ddad3cc28885fdee29d895c7064e30b8f9e8b7a402f8ecc98aa6d5bf33f33
  designer_said: RN-46: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 210173f143d2e0c954d113e34750422f83a28abe822c703653fbf51d91f1f6ed
  designer_said: RN-47: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 31ddbd9569c76e1b167b25162fd8a415b4ac603149ba0abd0ab136a3fc420dde
  designer_said: RN-48: confirmed in the package, from the CR CR_2:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 54b89401742a43c7359dcc60ca4bbd9cdff83498d94dbf19e4338e872e6b10cb
  designer_said: RN-49: confirmed in the package, from the CR CR_2:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: a7a188ee961230d67e5f07182e5368550f456b756557e8f8fb103b80858d8d45
  designer_said: RN-50: confirmed in the package, from the CR CR_3:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: b120ee8a2d0ead5aa07723e2ec0becc2315edf1c2a8118ca19fbfd06b98dbe9f
  designer_said: RN-51: confirmed in the package, from the CR CR_3:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 30cb630563fc63b63b595d7ed55faa2c154467edc769dda9ad1c87907abc16bc
  designer_said: RN-52: confirmed in the package, from the CR CR_3:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: f8762a25d3420cd7335dcfd451276702f1e8c20e997c928078ba667d25d7bdfe
  designer_said: RN-53: confirmed in the package, from the CR CR_3:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 98759e668ec407e17e85a12f4a219cc4e20bf444a2e2f05233114b1c3815aec3
  designer_said: RN-55: confirmed in the package, from the CR CR_4:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 626e46c67f5c3fd40ceaae7b7853e822ff426ec84f628b5355b9657dd6f4ce50
  designer_said: RN-56: confirmed in the package, from the CR CR_4:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 4439c0e296e3cc864ce95025d529c7c300f04e8581d5142d3d4aeaed42eef252
  designer_said: RN-57: confirmed in the package, from the CR CR_4:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 0fc504980f607e8c946757a556f67ec85126b97f8ac27eae513dc8f673f068aa
  designer_said: RN-58: confirmed in the package, from the CR CR_4:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: e5c2197ca69383cce9e61e2e59101392bf8fa39da15902a542bae50ab5522296
  designer_said: RN-59: confirmed in the package, from the CR CR_4:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 14c939dce7147b053047d3730ddbc1c01851668fd417cbcaceb6f3cebacfec4d
  designer_said: RN-60: confirmed in the package, from the CR CR_4:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 8d49d30f26a76341061b37962d13b7d0d32607d6a36cbe7c86d3ce0e10b7aa9b
  designer_said: RN-61: confirmed in the package, from the CR CR_5:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 928889086d69d4e310181402ebf320148d5e9dfaf9f71949323404795746e828
  designer_said: RN-62: confirmed in the package, from the CR CR_5:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: e9ee89af06f999b1b2bc07e7a536683ff1c30cd40ab0784fae7dad9d98a4df5d
  designer_said: RN-63: confirmed in the package, from the CR CR_5:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: eed29958f5772862bc7285d33ae300857bf81522cc72bcc796899109f22424ea
  designer_said: RN-64: confirmed in the package, from the CR CR_5:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c10d73b0247aaed5715d0c1d80385a4f803dd37ae9a95f3c97465b958d4c51e4
  designer_said: RN-65: confirmed in the package, from the CR CR_5:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: 1e85c517ea2d6e131759952a64829e44a283630a83f9d566193ce6e57280f2d5
  designer_said: RN-66: confirmed in the package, from the CR CR_5:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: c8d9696c566df97f8527b381aa74fa5203f42cc85723ff7d534cd505d9054821
  designer_said: RN-67: confirmed in the package, from the CR CR_5:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 5
  answer_digest: a0a6ca80562d0c7dd077b3efd49ecd478dbe849309c6aeff653f233481e8fa46
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision), RN-44 (decision), RN-45 (decision), RN-46 (decision), RN-47 (decision), RN-48 (decision), RN-49 (decision), RN-50 (decision), RN-51 (decision), RN-52 (decision), RN-53 (decision), RN-55 (decision), RN-56 (decision), RN-57 (decision), RN-58 (decision), RN-59 (decision), RN-60 (decision), RN-61 (decision), RN-62 (decision), RN-63 (decision), RN-64 (decision), RN-65 (decision), RN-66 (decision), RN-67 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_2:Q10.6; CR_2:Q10.7; CR_3:Q10.2; CR_3:Q10.3; CR_3:Q10.4; CR_3:Q10.5; CR_4:Q10.2; CR_4:Q10.3; CR_4:Q10.4; CR_4:Q10.5; CR_4:Q10.6; CR_4:Q10.7; CR_5:Q10.2; CR_5:Q10.3; CR_5:Q10.4; CR_5:Q10.5; CR_5:Q10.6; CR_5:Q10.7; CR_5:Q10.8; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: LS-2: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: LS-3: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: LS-4: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: LS-5: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: LS-6: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: LS-7: confirmed in the package, from the CR CR_4:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: LS-8: confirmed in the package, from the CR CR_5:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 9bebe41938438b7b2d8e406986199813ec4d401167f6b4496859c7b85d745ebd
  designer_said: LS-9: confirmed in the package, from the CR CR_5:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 5
  answer_digest: 337d0071aabc1be2fbf6b3ddabf8d3a37ddb6fdd7d1150f6b9d29780518717ae
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision), LS-6 (decision), LS-7 (decision), LS-8 (decision), LS-9 (decision): confirmed in the package, from the CR CR_1:Q4.2; CR_1:Q4.3, CR_1:Q4.8; CR_1:Q4.4, CR_1:Q4.8; CR_1:Q4.5, CR_1:Q4.8; CR_4:Q4.3; CR_5:Q4.1; CR_5:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 5
  answer_digest: 6393f8f4577ac934edd7c6405e59f9eb7f7065d64cecbf27d55fc82a12790b51
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_5:Q6.1, CR_5:Q4.1, CR_5:Q4.4, CR_5:Q4.6; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 5
  answer_digest: 3ecffe57bd1719e7a9fdc14aad3c450761cd45cd05dcc9897269d91f7ec7a24b
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_5:Q6.1, CR_5:Q4.1, CR_5:Q4.4, CR_5:Q4.6; Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 5
  answer_digest: 12f61e16f2a197f998895556fd1eaf73eedc6a1113de16caa39472ea9daa82b4
  designer_said: RQ-1: confirmed in the package, from the CR CR_5:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 5
  answer_digest: 4de8969c4a637806d93a8b6ee25d46bb393126025d3b6b6258321be19ae11aa8
  designer_said: RQ-1: confirmed in the package, from the CR CR_5:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 872826014160af7937ac08fc4955a3fbc85595bc27f2681ba6734bd12baf9176
  designer_said: TM-1: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 4ad06cd55592c16f14766566fa5299d6574cb33b0135dd457803bdfb7d2723e1
  designer_said: TM-2: confirmed in the package, from the CR Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: aa67cb34a0bdf50319f8a3f0fec9aba36d41dd37ae3fcb8491382f09ce01a9a3
  designer_said: TM-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: c77b8941c352efc4a55eb60de78a26f0a67125c2c0ced5d1dff93ba620ea3a09
  designer_said: TM-4: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: cadc3e0aaba039f5b95b455c4b33f618eeebfb8c0db8cf0a0620a400098172f8
  designer_said: TM-5: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 8fd0635c732337b5a3f1628a6ea0f82f0496698accbdda437c2d1f1e1e5e0e87
  designer_said: TM-6: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: baf19e1a893e480346a5e10a7425627591da454f7ac0b9100dc6be85e1c9b0cb
  designer_said: TM-7: confirmed in the package, from the CR Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 56675cdc9a5accb5dc6a611f26fde1ca0b895c1ddbd0f70c5841ebe69071dc67
  designer_said: TM-8: confirmed in the package, from the CR CR_5:Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 926d129893e62957e0e16baa0bdae767955fe19c924415e89840de1a2333d9d4
  designer_said: TM-9: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-10: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-11: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: b849c7ccab6fec546dc8f85a10d4fa1a4e4a25917d686fcd48e0dc5745278117
  designer_said: TM-12: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 6232d7aa28a99be3de17442de5d97336a8be92587638c08dc6e023a0a8e04dcb
  designer_said: TM-13: confirmed in the package, from the CR CR_1:Q6.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 92b31935191be3aef929ef9849eb6fa2f9ad6d2c1875bb924bef0f1783fdf6ad
  designer_said: TM-14: confirmed in the package, from the CR CR_1:Q6.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 829310efba3949be53fcbda838b31b36f3a39ff8aed177df9fbd259bf75be4fc
  designer_said: TM-15: confirmed in the package, from the CR CR_3:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: dcebf1ca14a398c133b1d569cb391ccada29d1ba98e648043b54de58ae60399b
  designer_said: TM-16: confirmed in the package, from the CR CR_4:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: f395ab80931ec40e65296616fac8887900aed0176da0086dd3a5637c33b8d5a0
  designer_said: TM-17: confirmed in the package, from the CR CR_5:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 5
  answer_digest: 1827757724c862cb252e2856f73ab9b4917c61260c228fc6db9d3a1cf6778798
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision), TM-16 (decision), TM-17 (decision): confirmed in the package, from the CR CR_1:Q6.6; CR_1:Q6.7; CR_3:Q6.4; CR_4:Q6.4; CR_5:Q6.3; CR_5:Q6.4; Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 6
  answer_digest: de646194b24f1fb9ec7ba98f9fe919b038790839c03a361183d9c9f460030dfb
  designer_said: DN-2: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q9.1, CR_6:Q9.2, CR_6:Q9.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: a48580c730628537f1a53554ad5122c7e344e575161b54addfe387d9042ca3a6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 5367c5c7f3c3b3f1b743f28093c2c42e1f5013269fb5e06734200df63a6e9e6e
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 3bdf9232c65f24ba676fe608123dfeaa30c245416ff085311d990c2782094b00
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 9c2d1aa7b32b30051fabc0c4cbcfaa1db0d2906328e64890d3fc9dc46a4dca14
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 4f3dfdad24290e4313e6f4ce068699f97f7fee3d8a7862804a9d0b89a11c5068
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 514c2ad51df82a3cd305fde9357393eeac97dbd387567a93ff902d5a1b3c82a9
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: f6c34cd71a902c15e5c7ba1d55f5cb36841e3c6798dca3619c2418d9b8d959d2
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 2b3065ea8e60e043c0fc71d2647913f7abd46c5c07a280f02d0a5556d91d7b2e
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 83cab88dd2fd8a1e6fd698993fc75efb67e833eb94c83a37190fa0a139a515bc
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: fb56d0679e5d2f3690f8b60ab97a82e3a5fac7d82117d1041f182407c73a404b
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: b413fbc4d74872e4653fd7c60b83c3044042cd3b494c1d15f154b858b1779e2a
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: ed1a5ef0176a8b80dcee0ef5f660e2c5023c9756ec0c2a2807e4e27d637017e8
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: 13a425d634fd12763bd4b833b1df77414ace367c411bc827f0f2ae24f227e984
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: df5c7bddc7efca4bb176da1bf1b0ee05f6e0eac29d9067092b7456907db950fe
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: bda87da81c51be4322a20dd03f4d6760f2c82be77a4b34549b89fdaa2c1ecd79
  designer_said: WF-18: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 6
  answer_digest: edd7cd44b6990262b705506a845eba9ce83866e9eb47a70a806dbf3d4c084391
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision), WF-18 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 29eef5bbc82a0f18b0ec16fe5405c8c664d68f6e20807e1cb5746bdd8d1325d6
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 81cae1c53dca8daca2d5c319ee64a06d1193d003a4a7754d150599f468cdc177
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 8cf94f18e710653fb8e4f1b133f3be2ea1e73a876602883321c9be7cc47ffa89
  designer_said: AC-3: confirmed in the package, from the CR Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: c7d8407265feecd83569ae6dd6914ca5bd7e63c049502363952225bd430b9fc1
  designer_said: AC-4: confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: be769b81491be332a0901880cb6d380d0b8c3745517863cf57100b9942d7259e
  designer_said: AC-5: confirmed in the package, from the CR CR_4:Q3.1, CR_4:Q3.2, CR_4:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: b4b1ad2338e037b7e905b83313f40fd1016c641535c70a84c3779b954aaeb95b
  designer_said: AC-6: confirmed in the package, from the CR CR_6:Q3.1, CR_6:Q3.2, CR_6:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 6
  answer_digest: 73bd9c0021dd50e6882bc8ac52306320a7b25d401179083c4a77fcf1301f60b6
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision), AC-4 (decision), AC-5 (decision), AC-6 (decision): confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.13; CR_4:Q3.1, CR_4:Q3.2, CR_4:Q8.7; CR_6:Q3.1, CR_6:Q3.2, CR_6:Q8.3; Q3.1, Q3.4, Q8.13; Q3.2, Q8.14; Q3.3, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 51b7ff7eed5d198d6cea8e9c60a570c8154c30d15ffe9e96815d953204873377
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: df87ecdbd099f4e3d2ebb315ac7ea85d7531229bd807fba99f62e14566f144ca
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 2bdb10ed73e62d2ab68ffeaf500503735771c0c8bbdb850f1589e4499c57a0de
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 4423a6fd98e56c1bea00dc700c7ecc792a75f7764f12f7e217ea720b494da2a8
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 2b0d793baa6af2778602ce9df62702be7ce2f84319b07e019b67b5009acb4f80
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: a2db4f5f383b1a971d68a85ad5d34e260646219f49dfa7f4dba0945be0767136
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 9a8c40f896e36587311cac739a437b76a788eb3721ff3aa66d386fec8c8d2431
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 29af95f9aad2448848542f792b8d3405842e2320795ac1b439577fdfe525358c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 7dc57bea0ab621ac7aad09ea6cec0908606430088d8d9ed49425587a5a8d296f
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 3d2ba48c7d1f5bb64586a6fdd578769179590a41009326645e0b3114ace402d3
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 908e4917c6d453f575022c41d2d8b0f498709ac653a9017a57c30892819efc23
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 9009ea00318f0fef23d737301dac7a40b81c7f15c608710d0df2c150c4e6d7b3
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 13b9848bc4c4825d1f11a406ec9569c46874d5f5c2ef4fd7e4cac274c0696537
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 5c37fda36b10cf74b2866b0dc19fcf252f61bf35e2b42c15dcb2afb7bae63a49
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: 36ba56c12455c625208eda66ddaac8733a25c153fb212e9057c1de1d315db8a3
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: c8395753f7a3fe47f98642b346b3525652f28a3c872ce5e8a18e45c25ab6982d
  designer_said: WF-18: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 6
  answer_digest: cddcb11121cf1d1c8a8e8e396fba8c4c3352ef0955af3874fd65e362a9b0c7bb
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision), WF-18 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9be4b51f98ce2be33651801d9422aa6af834a1974bf1715dbad6499610fca66f
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: e43477ff04d164b076c00ecac09568fb90b703444e71309bf60e4a81f284b75b
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 69781558efff0e5a4c4c9b36137895d97125509ce0beaaca8234cefafaed2c35
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 06f8eaa3234c1c8c37b83a70ee62f3b7e1ac189da3e745f71405951d0511cbb8
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 9d9739d8b87d2a546601bcad47b67a7a52396f61b1fad9f46a2562369eb77153
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: cda8a3239bc15af1f1a487c82fb0b3c1211b0db63a9efdfa80dcaf5e7cfc1c0c
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: bd7f205495ce8ed40b6eb0ebe9ed21c1fd18842ebecdcceb6c82f6750722079c
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 47dc31ca0ed85a70b7e4135f6dcf6775ccacd4188c00d1f06a56faddb9b8cde5
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 749f181ba3ba15c3fab98c06508f18939ad9d5ef2daf95edc09ecb9f32ea5def
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 2db55e3f1908275c8f0f460eb06acd3a659cf821a174e6747b8b25cd65ae089f
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: d43e045d49502ce2a99d274ededb475f7015bfa7da14ed6e0f58a7b9306c3d69
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 82bcc02a989c3dcd7e0635035e83675a9044ee9a4f6e3569f7105015d93eaf24
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 62730f82a742b137889bbd21f98d0cfc2ea752a7a25ed343d1a153473bf2f677
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: c0f83fc69107d4c0997ddda61e08896d5e08e22ec6c843eec970ab345b6c51ca
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: 15c747519876a3adc40466f5820b055bb2642b10bb1dd8d4f14a532a8981f34a
  designer_said: WF-18: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 6
  answer_digest: eaf5de336a746f27468f471ec24e7454362c6e13cf88e8822908497509825587
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision), WF-18 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 6
  answer_digest: 1446530f3f21e346035d39f89550b855438ab28707b2f79d7cca0812e430323b
  designer_said: DN-6: confirmed in the package, from the CR CR_6:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 6
  answer_digest: f54d19ff307b0f32e9eaa0b55ae4e04d02e08664125b1a8af177e2a40ce1aee3
  designer_said: DN-6: confirmed in the package, from the CR CR_6:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 9b385c84be55c2a49fdb3d3c2fc8f3260ced92eedebd57eecde08788553eece6
  designer_said: WF-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: dded442490691b98f6b8d0fdf4335622789aaaaa27dd116b280d725eb1571686
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 250dcc01731260cc82bff87ddf408cb7119ddf6cdb70ad8bc76aff50c1de40b6
  designer_said: WF-3: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 02ea7bd82f6835ce4a13c3773c2f9f6093c3b6a713f48b5b0bb5a58e0eee786c
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 522b8f2cbd1b2519ca039d23e5387a7a7c53c163d189e25ad5d09301a8f7799a
  designer_said: WF-5: confirmed in the package, from the CR CR_5:Q4.6, CR_5:Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 35bd3c853e3753442e9087fb6d160217e7bc33f7bb2c3d7959888cc9f46b9edd
  designer_said: WF-6: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: b143996574f65c6332483e5220600cde0e29a8ea0a47012e7ea5f4fbfdaec573
  designer_said: WF-7: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: ab45a05ba7da135f07114485b4960e0cda7a1e8044da48ec4afa8333dcdf2d71
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 89245c76f94a57d791238cb3967838b364c687fc671bf50760435694a7c386c1
  designer_said: WF-9: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 925333f7a406d46e34c86b3727f4509eed1a04e61a127b2e7dfc59cbaf320ef7
  designer_said: WF-10: confirmed in the package, from the CR CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: cdd972290b929f96da944470cf6171de11fbf65335ce8ca255f9cb7052e8c48b
  designer_said: WF-11: confirmed in the package, from the CR CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: ff087cf48bee8e9f499d8b4e2cfa3f1b24c7dd584a8b469708c85d7450af2fcf
  designer_said: WF-12: confirmed in the package, from the CR CR_5:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: de7eacfaefc70696a858c8fb449f068aa1123e481aaf459052dc6c73a0853bd8
  designer_said: WF-13: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: 11aecb4586e6427aa0a7dca74d314a5cd5625ed0473aaf719611ae36f0baa2f4
  designer_said: WF-14: confirmed in the package, from the CR CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: e33dd0a3611e29ab05523ce612cd66a285f68988ecb42164db53da7e611a7f37
  designer_said: WF-15: confirmed in the package, from the CR CR_5:Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: f79ec0cf69396f56686f9dc7482b1d749b674139f8570816987685d0e678f6ba
  designer_said: WF-16: confirmed in the package, from the CR CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: b14bd66ea43285f10dedea5e0d685062464ed20624a4e2d4247921418634be16
  designer_said: WF-17: confirmed in the package, from the CR CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: c68062c2e49fbd1d6851aece355d28c19cc4bcaf074596c1c4f0edd356ed98c4
  designer_said: WF-18: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 6
  answer_digest: f4693c042c00e84eecbc6a7aacebc7256cb1f0cf70459a32df1c094b1aa0fb78
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision), WF-10 (decision), WF-11 (decision), WF-12 (decision), WF-13 (decision), WF-14 (decision), WF-15 (decision), WF-16 (decision), WF-17 (decision), WF-18 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q9.7; CR_1:Q4.3, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.1, CR_1:Q8.7, CR_1:Q8.15; CR_1:Q4.4, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q4.13, CR_1:Q8.2, CR_1:Q8.8, CR_1:Q8.16; CR_1:Q4.5, CR_1:Q4.8, CR_1:Q4.12, CR_1:Q8.3, CR_1:Q8.9, CR_1:Q8.17; CR_1:Q4.6, CR_1:Q4.12, CR_1:Q8.4, CR_1:Q8.10, CR_1:Q8.18; CR_1:Q4.7, CR_1:Q4.12, CR_1:Q8.5, CR_1:Q8.11, CR_1:Q8.19; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3, CR_3:Q4.6, CR_3:Q8.1, CR_3:Q8.2, CR_3:Q8.3; CR_4:Q4.1, CR_4:Q4.5, CR_4:Q8.1, CR_4:Q8.3, CR_4:Q8.5; CR_5:Q4.1, CR_5:Q4.2, CR_5:Q4.5, CR_5:Q8.1, CR_5:Q8.3, CR_5:Q8.5; CR_5:Q4.3; CR_5:Q4.4, CR_5:Q4.5, CR_5:Q8.2, CR_5:Q8.4, CR_5:Q8.6; CR_5:Q4.6; CR_5:Q4.6, CR_5:Q4.7; CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.3, CR_6:Q4.5, CR_6:Q8.1, CR_6:Q8.2, CR_6:Q8.4; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: fd46cbbce63f088f879e047df15fb55dbe4fc08518444f0fe5e4efebc74589a9
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.10, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: b390ffefe8cb51880c7546e9e4583292ca3d17a7803d7b2b6db5183e4f81550b
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 78ef59cc1ff58b89eb9a48f6a8c3ebb0c54b96322d5b8d5888b599c931b2968d
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 2c8c4c89f6c4fba5773b4179b8ab507ea76df7850073aaf8e574820f2a52293c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 167dd6846db52d7f5683aaa04a84a26aa29b8c9cd54cb30fedf27ab6c2c27f09
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 8f57cf80aa0d36c5a2e127a3eca967ccd39f2c0d8e08af1befe1a3693c7c4d19
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 602749fd6d9a447905f25433059363585db69a18c14fc2bf0c19eb623e0b0d91
  designer_said: EV-7: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 30e184bc4026ddaf36d484e141727badea858229353734ffcba03b162187d30a
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 81a3f74ae82549ac3ecfa152259b941f95bb98c38091b9ff908a60a9b75481bb
  designer_said: EV-9: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 7c4bf5b49f18dbc6fcd90a19ac9e08affc719983a3856fcbc1468adcfd674024
  designer_said: EV-10: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 57dd360873234daa39c7dc6b00a55332507ed026dcb89d40f320f691d47baf0e
  designer_said: EV-11: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: c51c9c2326f5a6c5b03241bd8758a590b3c898ef5e797e9c0a512f5b5eb4f65b
  designer_said: EV-12: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 748e77e9eee7a46cc1f41517d5c294ffc53500684a2e4e13bf2bf91ad5e23f17
  designer_said: EV-13: confirmed in the package, from the CR CR_3:Q7.1, CR_3:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 37c321885edbbcb25b9238791b5694619448538cfbef22a9f85aa0bfbd4b38b4
  designer_said: EV-14: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: a64befdffb35c5aa7755b9c7875294ad96adcf2265e98a641a31dfe95b72a390
  designer_said: EV-15: confirmed in the package, from the CR CR_4:Q7.1, CR_4:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 04eb2c0ff6196a328b08315cd59d020e6ebaf735af719cf14dc2d454b95cccf9
  designer_said: EV-16: confirmed in the package, from the CR CR_5:Q7.1, CR_5:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: f80a988cf9f8f641fc11b0400cf2734325d7f03e31e48b5ee77f6a9023f0d86e
  designer_said: EV-17: confirmed in the package, from the CR CR_5:Q7.1, CR_5:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: 0f3f50a5e6593027d592e621529ea136969b9ce4c09cd2884807a96f670bbdd6
  designer_said: EV-18: confirmed in the package, from the CR CR_6:Q7.1, CR_6:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 6
  answer_digest: e8eb18702671db9378bdc3d1ad2a5e829c21ac08b978ee4050737d2a114557cb
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision), EV-10 (decision), EV-11 (decision), EV-12 (decision), EV-13 (decision), EV-14 (decision), EV-15 (decision), EV-16 (decision), EV-17 (decision), EV-18 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.10; CR_1:Q7.1, CR_1:Q8.11; CR_1:Q7.1, CR_1:Q8.12; CR_1:Q7.1, CR_1:Q8.7; CR_1:Q7.1, CR_1:Q8.8; CR_1:Q7.1, CR_1:Q8.9; CR_3:Q7.1, CR_3:Q8.2; CR_4:Q7.1, CR_4:Q8.3; CR_4:Q7.1, CR_4:Q8.4; CR_5:Q7.1, CR_5:Q8.3; CR_5:Q7.1, CR_5:Q8.4; CR_6:Q7.1, CR_6:Q8.2; Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 339c58f5bf24ebc4a517f44e5ee9fa844adf1dea528a108289b4e75f50d4efe6
  designer_said: RN-1: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5f61802a3a0a6a97c2b105b50058169177e92182b14666cdf1d390af66f2e337
  designer_said: RN-2: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0bcb62c896bff1a39fa7c14b26362cf980b3396ca3e7b46b4163db2856ec47ff
  designer_said: RN-3: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b2ed401a274477d026a6fe531182a0316ebf9fb331d3db9e5700f15e64b5e6d5
  designer_said: RN-4: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 802f5c7f837cb23d3a645d28d61ee5bbd78e69ea4721439d2aaeb2d26eb8f76e
  designer_said: RN-5: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 2d7d846cd0b70ef73c6a8437b8e0f76bcd0664b2b6c2f5416b5e48a190ff9570
  designer_said: RN-6: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 38bbd8b611e30064c3c2e754211c946f4d6f3e3d9db2e137d42fdd75ffb49057
  designer_said: RN-7: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 23dfb4f8646d90ca97dd874f9b1aec4857a6ac4fe6504e74bf8c146a2651e23b
  designer_said: RN-8: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f348785396c5c5ff158b8bae4d7a76679f296376244cb95ba2035f210e290b08
  designer_said: RN-9: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f73f9dde24dc2cec74dbd2fb924bb84305130123eb4292da1f96bee58278a0fe
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: db23c54fd3d45309664d2e97c5d71725e2c5382b586643712228d1874cf34289
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 722364d325d88ee4164b714caa7c7ba4d0ff1aeb25a95c80859410b026e14f3a
  designer_said: RN-15: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 642dccd20d4c5b7713d24a2958dabfdf791e91fc8ce8af025634b31adca0872f
  designer_said: RN-16: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0cc736d629d067ee34140abf04108229b3b20472a6a497f6b2148ea02393f96b
  designer_said: RN-17: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: acee4b57222b13e09fc9e423dbc04716585ce3ec0c374e819650425be098a669
  designer_said: RN-18: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b97a2e26ca26f484225bee4489356f664edf47a378d1dbe7f96931097dd724ca
  designer_said: RN-19: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 3fc02c22bc81ac6f6d32c27b97d1aa6bba2b6c15bce75b1e12d15d1b197ab9b3
  designer_said: RN-20: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-21: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 7e874171a463870f3f668e4bf56d3a98b5585e5bed793cdfc1893ecabf003ffc
  designer_said: RN-22: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c2da9acdd0defe1db065ada7917c4a0645be997b0d06420cf9834d55d2e999a5
  designer_said: RN-23: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: db0509652ec11647736f1d4aff44419cb3fb531b303894627d509139d47ef260
  designer_said: RN-24: confirmed in the package, from the CR CR_1:Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1ad42921d2d37a16310becf46b8f3a9e4546d2d154d21cb9ca926db9842e096b
  designer_said: RN-25: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 6abe7cfc796d237d291d4be5a0caecc88300ddb6197edbb665f8c6276f0b2b7b
  designer_said: RN-26: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 80559587daa5a328451860ec407e5f7a88e1d29c1c7744a74030ff0cc373e446
  designer_said: RN-27: confirmed in the package, from the CR Q10.29, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 43d66d16f612df93241894afa3bca293052b1a31e13c9ed47bb659a62782b9e7
  designer_said: RN-28: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 06b3dd012eb45e95157c8bf47068f6934cb1aaee3be76890205d9284a5eb1746
  designer_said: RN-29: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: d3f2e1de58734d8c3b827a4931cac882b04ade822728276b6851ffd08d38d052
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: fc80357751cf068eaa0231d7f68c2df7447e48191401d01391c699092614cc27
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 72c533094c19aa75d60f637e0cbd4b416ef671ed013e0603a0118b1d02e053a8
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: e7da6148d628be8bc59494e80976e5a1bfdc8cd88d7214147b45550594fdc2bc
  designer_said: RN-33: confirmed in the package, from the CR CR_1:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: db686756af8103fd2272b9b8e5d1c1910d02db137f068b94e0caccb9df7a92b2
  designer_said: RN-34: confirmed in the package, from the CR CR_1:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 5b704c892bf7f7cd18816c88e1c416c96a73e9383216e8007a0d68b51096fdb0
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 88c3648ce300b9bc8483e578cd9b63afa2f29eeb5a06b193a779a0dc458033b7
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1c296cfcdea402b5cdd2e3a17ee3df6a101db1b5f79d2473adaa4ba3e8bb02c0
  designer_said: RN-37: confirmed in the package, from the CR CR_1:Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 6c9cdeffdefa47c520257490fb417bdeb47d4af1503dc297a4453f86bc3e9e56
  designer_said: RN-38: confirmed in the package, from the CR CR_1:Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 96ac28e0e84a9bceffddb47b0b0549b0c2d18c51f89c8cdeeb4bfb33a94be6cf
  designer_said: RN-39: confirmed in the package, from the CR CR_1:Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1a9d60841e776586fb76aae381b53595fcdf8afb6dc5ba26576110c4dcfc31bd
  designer_said: RN-40: confirmed in the package, from the CR CR_1:Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c2ba97275d3fd217054b171bf2594ca0f3a73d592d659217503a947b0a29730b
  designer_said: RN-41: confirmed in the package, from the CR CR_1:Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4b118601a893ba0689a6778d457367dd017082afd8e52303bc0e49c8a4d195d6
  designer_said: RN-42: confirmed in the package, from the CR CR_1:Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 3ed7fd1ea01c133bc093aa9b047c58a6c2be30fc36a68a02f6312c719da5504b
  designer_said: RN-43: confirmed in the package, from the CR CR_1:Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: d73cc7b5f06d406fb7c2d28882e36d84ad0463b988c79293cc51cd58d467d325
  designer_said: RN-44: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: d5e1236c5d7c74358dc7a28dd869ad95f48463f47fee31edff8a3f0499a41281
  designer_said: RN-45: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: af0ddad3cc28885fdee29d895c7064e30b8f9e8b7a402f8ecc98aa6d5bf33f33
  designer_said: RN-46: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 210173f143d2e0c954d113e34750422f83a28abe822c703653fbf51d91f1f6ed
  designer_said: RN-47: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 31ddbd9569c76e1b167b25162fd8a415b4ac603149ba0abd0ab136a3fc420dde
  designer_said: RN-48: confirmed in the package, from the CR CR_2:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 54b89401742a43c7359dcc60ca4bbd9cdff83498d94dbf19e4338e872e6b10cb
  designer_said: RN-49: confirmed in the package, from the CR CR_2:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: a7a188ee961230d67e5f07182e5368550f456b756557e8f8fb103b80858d8d45
  designer_said: RN-50: confirmed in the package, from the CR CR_3:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: b120ee8a2d0ead5aa07723e2ec0becc2315edf1c2a8118ca19fbfd06b98dbe9f
  designer_said: RN-51: confirmed in the package, from the CR CR_3:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 30cb630563fc63b63b595d7ed55faa2c154467edc769dda9ad1c87907abc16bc
  designer_said: RN-52: confirmed in the package, from the CR CR_3:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: f8762a25d3420cd7335dcfd451276702f1e8c20e997c928078ba667d25d7bdfe
  designer_said: RN-53: confirmed in the package, from the CR CR_3:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 98759e668ec407e17e85a12f4a219cc4e20bf444a2e2f05233114b1c3815aec3
  designer_said: RN-55: confirmed in the package, from the CR CR_4:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 626e46c67f5c3fd40ceaae7b7853e822ff426ec84f628b5355b9657dd6f4ce50
  designer_said: RN-56: confirmed in the package, from the CR CR_4:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 4439c0e296e3cc864ce95025d529c7c300f04e8581d5142d3d4aeaed42eef252
  designer_said: RN-57: confirmed in the package, from the CR CR_4:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 0fc504980f607e8c946757a556f67ec85126b97f8ac27eae513dc8f673f068aa
  designer_said: RN-58: confirmed in the package, from the CR CR_4:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: e5c2197ca69383cce9e61e2e59101392bf8fa39da15902a542bae50ab5522296
  designer_said: RN-59: confirmed in the package, from the CR CR_4:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 14c939dce7147b053047d3730ddbc1c01851668fd417cbcaceb6f3cebacfec4d
  designer_said: RN-60: confirmed in the package, from the CR CR_4:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 8d49d30f26a76341061b37962d13b7d0d32607d6a36cbe7c86d3ce0e10b7aa9b
  designer_said: RN-61: confirmed in the package, from the CR CR_5:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 928889086d69d4e310181402ebf320148d5e9dfaf9f71949323404795746e828
  designer_said: RN-62: confirmed in the package, from the CR CR_5:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: e9ee89af06f999b1b2bc07e7a536683ff1c30cd40ab0784fae7dad9d98a4df5d
  designer_said: RN-63: confirmed in the package, from the CR CR_5:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: eed29958f5772862bc7285d33ae300857bf81522cc72bcc796899109f22424ea
  designer_said: RN-64: confirmed in the package, from the CR CR_5:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c10d73b0247aaed5715d0c1d80385a4f803dd37ae9a95f3c97465b958d4c51e4
  designer_said: RN-65: confirmed in the package, from the CR CR_5:Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 1e85c517ea2d6e131759952a64829e44a283630a83f9d566193ce6e57280f2d5
  designer_said: RN-66: confirmed in the package, from the CR CR_5:Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: c8d9696c566df97f8527b381aa74fa5203f42cc85723ff7d534cd505d9054821
  designer_said: RN-67: confirmed in the package, from the CR CR_5:Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 29421ca0a7d0a6246036ac57de3d63eac86679422d78bbb3718d1ddb2cceed02
  designer_said: RN-68: confirmed in the package, from the CR CR_6:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 07ffbbdae3382a0c577b4a40416596fea7b32359f44519689ffefc3474d8a7e4
  designer_said: RN-69: confirmed in the package, from the CR CR_6:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 6
  answer_digest: 8a0442f09ef1e6e36f675feea283eed9f387df5658ab68727c32ee9eb16bd28a
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision), RN-41 (decision), RN-42 (decision), RN-43 (decision), RN-44 (decision), RN-45 (decision), RN-46 (decision), RN-47 (decision), RN-48 (decision), RN-49 (decision), RN-50 (decision), RN-51 (decision), RN-52 (decision), RN-53 (decision), RN-55 (decision), RN-56 (decision), RN-57 (decision), RN-58 (decision), RN-59 (decision), RN-60 (decision), RN-61 (decision), RN-62 (decision), RN-63 (decision), RN-64 (decision), RN-65 (decision), RN-66 (decision), RN-67 (decision), RN-68 (decision), RN-69 (decision): confirmed in the package, from the CR CR_1:Q10.1; CR_1:Q10.10; CR_1:Q10.11; CR_1:Q10.12; CR_1:Q10.13; CR_1:Q10.14; CR_1:Q10.15; CR_1:Q10.16; CR_1:Q10.17; CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_1:Q10.5; CR_1:Q10.6; CR_1:Q10.7; CR_1:Q10.8; CR_1:Q10.9; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_2:Q10.6; CR_2:Q10.7; CR_3:Q10.2; CR_3:Q10.3; CR_3:Q10.4; CR_3:Q10.5; CR_4:Q10.2; CR_4:Q10.3; CR_4:Q10.4; CR_4:Q10.5; CR_4:Q10.6; CR_4:Q10.7; CR_5:Q10.2; CR_5:Q10.3; CR_5:Q10.4; CR_5:Q10.5; CR_5:Q10.6; CR_5:Q10.7; CR_5:Q10.8; CR_6:Q10.2; CR_6:Q10.3; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.20; Q10.23; Q10.27; Q10.28; Q10.29, Q4.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 5482fc82c125c853bb22bc25f7a1fb237f69b2a7862fe93f761e699d9d40784e
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: b0ddedbc233ff1c1f759307a9eb1534b3b288f20c587f6d8ce436cf59b3098d8
  designer_said: LS-2: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 6366e15c5890c7a30c418dfff64824f95e9ffc294c1680824f3f18cf4e139c95
  designer_said: LS-3: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 511b9e39e88c49bc3429eec8676d5cad21511599a4c0983828bc4ab1e69987f6
  designer_said: LS-4: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 4c7a91bed2414bb98ad023067cbbb26d1cecda4e98d9007f1cd4472ec6edc9aa
  designer_said: LS-5: confirmed in the package, from the CR CR_1:Q4.4, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 5c006154d472873075f3173242eef9be61cb3ab45cdc97834567bbe256e4c7bf
  designer_said: LS-6: confirmed in the package, from the CR CR_1:Q4.5, CR_1:Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 885a216bc3e24bef5ec51dc49e9af1e804114ba59d5360ee085637f848a81e50
  designer_said: LS-7: confirmed in the package, from the CR CR_4:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 0e50789cbbf5c8bf1c2cca7eccc6ca4451d751c2fcabbfba2e4fe86929c72c30
  designer_said: LS-8: confirmed in the package, from the CR CR_5:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 9bebe41938438b7b2d8e406986199813ec4d401167f6b4496859c7b85d745ebd
  designer_said: LS-9: confirmed in the package, from the CR CR_5:Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: c2e7ac53362a9140ddc75e5109c8f9d29d3659b5afd97dca7f0f576d0068df1a
  designer_said: LS-10: confirmed in the package, from the CR CR_6:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 6
  answer_digest: 20b518826527b8388fb318497098157006eba52645e0ac18dbabab85d25240f9
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision), LS-6 (decision), LS-7 (decision), LS-8 (decision), LS-9 (decision), LS-10 (decision): confirmed in the package, from the CR CR_1:Q4.2; CR_1:Q4.3, CR_1:Q4.8; CR_1:Q4.4, CR_1:Q4.8; CR_1:Q4.5, CR_1:Q4.8; CR_4:Q4.3; CR_5:Q4.1; CR_5:Q4.4; CR_6:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 6
  answer_digest: 73a49054906ab6bf95d46182dd976c07f2668efc748934298f3f5b5ecf899147
  designer_said: RQ-1: confirmed in the package, from the CR CR_6:Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 6
  answer_digest: f51e8f625e18683842092bb76a67f0c9cceb5f728a7f47673b696b626781bd8b
  designer_said: RQ-1: confirmed in the package, from the CR CR_6:Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 6
  answer_digest: 1c287cce0f7764b023dd279e36732daa806e411a99b966c3aa8fa16afa8b8cb5
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 6
  answer_digest: c64bd8ccf52870bc76c5f00673bd319ca05d03f3908e49c914c63468fe692695
  designer_said: SV-2: confirmed in the package, from the CR CR_4:Q4.3, CR_4:Q4.4, CR_4:Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 6
  answer_digest: fb910b257fdadab8ca01d50dec5e06029b3d2c57f10d68edc50a6b8167398372
  designer_said: SV-3: confirmed in the package, from the CR CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.4, CR_6:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 6
  answer_digest: 8d0ceeb93948e4222b70c97c99728f10ff94329979c639d3270c1d5321d8d954
  designer_said: SV-1 (decision), SV-2 (decision), SV-3 (decision): confirmed in the package, from the CR CR_1:Q4.2, CR_1:Q4.15, CR_1:Q3.2, CR_1:Q9.8; CR_4:Q4.3, CR_4:Q4.4, CR_4:Q8.8; CR_6:Q4.1, CR_6:Q4.2, CR_6:Q4.4, CR_6:Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
