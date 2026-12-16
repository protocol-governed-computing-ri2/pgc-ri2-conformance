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
  answer_digest: d6aaf3ef4e9527687243059218fd71315478b3ea8ce42ad07fb8bbd6d216f342
  designer_said: DN-2: confirmed in the package, from the CR Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q2.11, Q2.12, Q2.13, Q2.14, Q2.15, Q2.16, Q2.17, Q9.1, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d9ea33da9c932d487f02fdf90c7b55847a921bcfa3ca0d26a98cd6c31a719e60
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fb19fe98a6a38fa5ab2317faf7899c1bbd5d1d0e75fa1e4013daafd97a80704b
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: fef47e32967ce0a8c8590991d27b24499edde56679a9e6c838ca351a7b561f58
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 8a7c5a9a226c81e51466c6a97b3eb8e4b65b329a5fa67891c7939b1d6f3e9ba5
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 46d53e831502b888e40ed6af8dafefc98a7517cd2a8f2713f75e040e0b6191f1
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 469627b353fae058c66cbc89c5f06312209841af34f579b859531587ebda5629
  designer_said: WF-6: confirmed in the package, from the CR Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: beb914804a85efe0029fa26cf0ea4ec027d325a4271c120afdc8ae8c332b8eb1
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18; Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19; Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 14c6c96714b28eba8258b4502fc24de1ccac54a20537309db32a29486afcf331
  designer_said: DN-9: confirmed in the package, from the CR Q6.14
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 51acda5862a17ac3ed29a1aafaffd1dfdf466837f21950fbdf22cdb99dcfb56f
  designer_said: DN-9: confirmed in the package, from the CR Q6.14
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: fb7519614dc2dc2584a225b099cd3c1bda6cbb5c38432cf1dcb1424e30c389f6
  designer_said: DN-10: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 621a4b800d3906a88cd2e9415d01461e6d7a7142a05a2d3b9a54a7c9ef29ccc3
  designer_said: DN-10: confirmed in the package, from the CR Q6.14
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
  designer_said: DN-4: confirmed in the package, from the CR Q2.18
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
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.3, Q8.13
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
  answer_digest: 4f5613b58173b6e7aa01f634740f0d41c8e0db10e32d40ef8e03a516770aa323
  designer_said: AC-1 (decision), AC-2 (decision): confirmed in the package, from the CR Q3.1, Q3.3, Q8.13; Q3.2, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 137552fc7755293564080f42a2ad3c828b41936b6c035cd767df128976af58c8
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8467139a64ad8cda87f8ed149f8f26dd53f41db125fc3bc92e4433a942542a0d
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: ebe585fdcb37db771ab10c15650892962053be30996867ff0f26890512fef591
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 4d1e73f5a157a8b7afbab27d7ff11467e40079d8f2e7ce716d56757cf15e6439
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 04f15478f6e07891715e0f6c14f18df38a13b9ec7c39a547060f5b094ee01a80
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 9361d37b404adbead9cc0d0d155157cddf84221999afefce58558f9760babde4
  designer_said: WF-6: confirmed in the package, from the CR Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: cd70ffe23511ee0f5860fc7d3529401cd2f32475c66fb2b5967c1f7439db5910
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18; Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19; Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 38132ecea19a541e574359cd3d0c4dc43bc883ac30414052863c46c9efce2b25
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 53571ecea0291e678b538b17a6b20d84ff4a10753715f4e6b30346fb217e4cb9
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9eacf0c2973fd1c6b5d50ede22bb14f86a0b3abe503d3c78bd41b611c05bca02
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e12232742ed3e615db4b05230a3023f16323434f96fd864e13c08ff4c02f8056
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 25412f9f8905d438db0c830b1a8d05d0a2ed2cdede84a6d805693d980c7da087
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d096730bc6d2cf3493c1c40c5229d063d093b083f1a537ce89e83ace9b121329
  designer_said: WF-6: confirmed in the package, from the CR Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 0cbe2a961101ae66a654b692caf989878895abc4759ad74585f56f87bf6c3757
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18; Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19; Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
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
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 7d4d5328cfca5bf925cb4cf431878ba5e9ba8540bb1c6a8bdee657de18d234a6
  designer_said: WF-2: confirmed in the package, from the CR Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: f782e430d7957dbdf9d9a8bb030f372c7560fc92b55ea0087b857a12bf86a96d
  designer_said: WF-3: confirmed in the package, from the CR Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 23cbf92c375096c3b9116c9cbbff08ad2fd98163732aaa47339e57ba1a4f0192
  designer_said: WF-4: confirmed in the package, from the CR Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 9253c7fe2874f36072fae8c7afe31e37747d94899233a86d28e5df7566e87d40
  designer_said: WF-5: confirmed in the package, from the CR Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 124527fed90539a8bfd16f2aa08f3435d5a7a4e54104179401752b6f9b3f0a92
  designer_said: WF-6: confirmed in the package, from the CR Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: fa8c5fe61048af03fdd723e3439ea1f41400124dbf5628f71605add835c2263c
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15; Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16; Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17; Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18; Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19; Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20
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
  answer_digest: 55ace2c05d963f07084e6415eb1a23ca92fab6cfac1ac74954d8ad52dae0b966
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: b23bab684f6096e474679710340d3738fce948b073f07ce2dd0757d2b6179f2e
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision): confirmed in the package, from the CR Q7.1, Q4.10, Q8.7; Q7.1, Q8.10; Q7.1, Q8.11; Q7.1, Q8.12; Q7.1, Q8.8; Q7.1, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4302750fa2d5f51d83f8998226da9b0d8cd0a4d78dce10538e4aa457d098162a
  designer_said: RN-1: confirmed in the package, from the CR Q10.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8233087eeaec609f7ce47d7509fc1ae8308bf16e3be720fc3e7b2115ce0473b8
  designer_said: RN-2: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0081f30d96ffd000a7b445c52f52e95a58b3afcdc26a5faf998519d7ea755ee6
  designer_said: RN-3: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 1f2ff7d09ddb2d286c8a1ee5ff4ea190726c53d1e9bfdb323c2f450e6af7d8ef
  designer_said: RN-4: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a22e39933f7039415c89e413d14e68aed6e62157a64c9a177eea95ff36efccb6
  designer_said: RN-5: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 19213ef9e2641acdc85c96b28c3b5e8b33966e9e6a6e088f80372c25bc361cd3
  designer_said: RN-6: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: cad918d7f98c25d8901a3d022ab2a289c9cb8c42a8237aeb0449e3cd2610acb3
  designer_said: RN-7: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6069d25dad963c08f51aeba3c47956e356223b27fa66d7751b98778a7366ab86
  designer_said: RN-8: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 98884a6ae9c459f8c17a3171913ae24f49ded7f9cc8a6eadebcfc7f220e3448d
  designer_said: RN-9: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bbd9841995d4e542119a706bab92eb6c8e7e12ac40e6b1839a39e43cb4ae13cb
  designer_said: RN-10: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: bf48c9dff169e597acdb7a2876646a9e152844005e75eedd9fbb7ad470a14652
  designer_said: RN-11: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7de738b209fbb07985a6449a6c2d6398663992202d4b3dad3ac148e328ee99c3
  designer_said: RN-12: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 770a241659fa6d91574769bd59fd9b47817cf7f33061f83640c590370019c1b3
  designer_said: RN-13: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: eeee8a8566f4b6bc7b02e08250426111ea44831d06c47dc8252196d2317333af
  designer_said: RN-14: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 80745e6529ee207b0ddeeda9a717cc55ebbc2d6def9f8e867acb12eba16c1372
  designer_said: RN-15: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e65ceae47f8c037223cdeb13a41328744f81efb551c2e140d9c3a1b18084254d
  designer_said: RN-16: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: afbecc2b69b95ebcd19f9c7af52cdf43ab2e13e6748e27dd04f05998f5921c37
  designer_said: RN-17: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 91a18af6020ad836d0dd20793bdf1b4ec72bc6c78407e634ac5c049fdd242168
  designer_said: RN-18: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: eb4fe8f74a30ffb766e0b0d0b778ffcb2445882bb0e8e0bb2d105f76670b085d
  designer_said: RN-19: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a8b8692de86bd5463a4903b232cdcd82d6ce6d14f4818393432bf9117db44608
  designer_said: RN-20: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 366905b00f2b0108301f28050b27472b58151a4e5b181036ab8353a4ec780cd1
  designer_said: RN-21: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9b7355bbf63bf86001505067dfc764e1f0226045ad49abece1ff801c5e39a135
  designer_said: RN-22: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 40bb2c8b53bcbd63364fed0e29dbe122db00127c2569bb49677477aed1c2b55c
  designer_said: RN-23: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 45412c6bd3e94e592f48531fb0d190595ac83ede93aa69f9f3a2f34f7a8f3cf4
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision): confirmed in the package, from the CR Q10.1; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.2; Q10.20; Q10.21; Q10.22; Q10.23; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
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
  answer_digest: a4af09ecd10a851f2f6eaf6d38613d7733b9bbaf9042e39354a2534eec35d0fa
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1; Q6.9, Q4.22, Q4.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 5fd8dea167c61e76fcc20c15cbe54540c16dcef123755ae48236205610edd43a
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1; Q6.9, Q4.22, Q4.23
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
  answer_digest: 2b3f0edeec7911145cc3d3e27a03f1bf318cf61344091df34a2ef546075df55a
  designer_said: RQ-1: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 456d623d2dbaced788b97f13b03b1bf8c6781b6aa2a738bc7b8514dada0dce8b
  designer_said: RQ-1: confirmed in the package, from the CR Q6.14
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
  designer_said: TM-1: confirmed in the package, from the CR Q6.16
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
  answer_digest: f0ffd35c732a91e2c3952cd7614061f7e3870315bda8adfdedfd15f1f1f2c456
  designer_said: TM-5: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 98ca7a63b55138ebb21005db91a750fc054ea870db29e4d96e6253159f32729d
  designer_said: TM-6: confirmed in the package, from the CR Q6.18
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
  answer_digest: d0590eb68ec6f663b8c8ee1e6c9f91bfb7aae28eed6d6d4d77eec0cc98419aac
  designer_said: TM-8: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: a4a4c4fb4a172d0e0acdd84ac8fb70f59cb7340f57fb303e23917736af3af860
  designer_said: TM-9: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 557527ca9926ff40362255d9592889b1dbf422ebe037925d54a82d9d9075c023
  designer_said: TM-10: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 9a04ec9d571d2709bac1d66aac438fa04f8fb47667d18ca5eaf8eb6cbd2be0bb
  designer_said: TM-11: confirmed in the package, from the CR Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 41aefa1fdb031e10458d7d6d6e087645611160144526ecd1444c1b0aaafd7c5e
  designer_said: TM-12: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8857eb5d57eafb13e5d142efe2a10fd79fac2de009e184c33d6d53068e5599e2
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision): confirmed in the package, from the CR Q4.3; Q4.4; Q4.5; Q4.7; Q6.16; Q6.17; Q6.18; Q6.19; Q6.20; Q6.21; Q6.22; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
