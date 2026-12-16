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
  answer_digest: 1cd2b9cbbd9ed85578d083e05ccdbfd56515b1b319aa986e83b63692ebf557f1
  designer_said: DN-2: confirmed in the package, from the CR Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q2.11, Q2.12, Q2.13, Q2.14, Q2.15, Q2.16, Q2.17, Q2.18, Q2.19, Q9.1, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d9ea33da9c932d487f02fdf90c7b55847a921bcfa3ca0d26a98cd6c31a719e60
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
  answer_digest: 489d7488fcb8432879b8578c8a72fc9897fbafef5ff1df343107bec3ab7e5e39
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
  answer_digest: 137552fc7755293564080f42a2ad3c828b41936b6c035cd767df128976af58c8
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
  answer_digest: 4d1e73f5a157a8b7afbab27d7ff11467e40079d8f2e7ce716d56757cf15e6439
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
  answer_digest: 279a09227da237efb3122063c88c8a2a42c77d8e9d2daa0798d86e6e71cfdef1
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19; Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 693f0bd6901c54fa138430a49fb733ae638de7c30135aa5b07805c36d28cd202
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
  answer_digest: be15ce2cbb2f284ac71da162a8b196e0bf0dca3af814f895fbc1e203512bea3b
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
  answer_digest: 7d34cbba4754bf7076df300b7180b43588d88723b16f84c886a05ceb363585e3
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 7d4d5328cfca5bf925cb4cf431878ba5e9ba8540bb1c6a8bdee657de18d234a6
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0816ce0f3dc59f756a4cc82c64428a113a3850a369cec54293b32d9cce9d41d4
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 23cbf92c375096c3b9116c9cbbff08ad2fd98163732aaa47339e57ba1a4f0192
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ee2b7836252b72f9cbad308f0ca782873e0d32d18d57b947cc5147a5ec5d4aa5
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: ac5fdbb591e46100a729b6e13af7a545d2edd4f73a4a70337e146d6e03dbbc8a
  designer_said: WF-6: confirmed in the package, from the CR Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 882fd31669b16ab4c618ffaf16e9e61f0191b04dc98902e272b8a09ac1f4cc5c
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
  answer_digest: 28aee95423a85b246506ba104164c28738fa7933a8282859fb47fd8b22887322
  designer_said: RU-4: confirmed in the package, from the CR Q4.7, Q4.14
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
  answer_digest: 98975aabb5f774e5588a56a50d259dd00a8fe9c7c0243bfd069bc50bf8049897
  designer_said: RU-1 (decision), RU-2 (decision), RU-3 (decision), RU-4 (decision), RU-5 (decision): confirmed in the package, from the CR Q4.21; Q4.3, Q4.4, Q4.5, Q4.14, Q4.27; Q4.3, Q4.6, Q4.8, Q4.13; Q4.6, Q4.14; Q4.7, Q4.14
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
  answer_digest: 9f7f123504e805d21cf0ca9ecd277a6fcc6c314eeca70f1f3c94524420c1f4d8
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
  answer_digest: a62f3203a886659f6bf2d3911bcde9d89d9db552af3bdb86a944296f505786e6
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
  answer_digest: 96096fd41f25f3bb3f842981280864013a5692ac206d012662c20217b68c55d3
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
  answer_digest: 3a56c51d936a7dff51b1c4675f17e4e1a8cab4eb724a35a2a929e61e3203e842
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
  answer_digest: e6bb98adda0e9784dca40996c0db987713399dd75dbb4f679df167b0d2a0700a
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision): confirmed in the package, from the CR Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.20; Q10.21; Q10.22; Q10.23; Q10.24; Q10.25; Q10.26; Q10.27; Q10.28; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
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
  answer_digest: f212fc48f381d99d36efe6b348e1a3d444e444310bc21178d3e1f09aea37450d
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2; Q6.9, Q4.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: ddde7f375a0f9fc7045f6b5c7a3e0370d449b14f41e1db43cb0d11ee4cf1da54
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
  answer_digest: 93e0d8b68a0f1882669ed65c9f1a838de5eaa6bd676c3c0776fe7af7a973d770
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
  answer_digest: 517af71ed2a26fa7682aae01e882959d88c708247d929b40983885d170246274
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision): confirmed in the package, from the CR Q4.3; Q4.4; Q4.5; Q4.7; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.23; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
