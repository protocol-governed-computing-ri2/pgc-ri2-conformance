# DOMAIN_DECISIONS_WEB_WALLET

identity: `web_wallet::DOMAIN_DECISIONS_WEB_WALLET` · ledger `web_wallet::DOMAIN_LEDGER_WEB_WALLET`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 784755e69bf0333d7917c638fce57d7130f35482162727304e9b5c2a4c711c64
  designer_said: DN-1: confirmed in the package, from the CR Q1.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: 5038d02c0523c3e82d23833a8a91cee45da0e8adec3291a87cfbc8c718dac501
  designer_said: DN-2: confirmed in the package, from the CR Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q9.1, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: c78d7ebb0331f1e9e76b9b9ee5cd2c937f0fd25a37020e7e90ef5c4528cf62e6
  designer_said: WF-2: confirmed in the package, from the CR Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3bb58839f6b0c2d09ea4eb876d25d95b630c2980ba642758611249bb55061f2d
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: f1eee69a709fdc0943d4ef251c0c3e77cab2f8c88430dda45309a70be750d0bf
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 3fc944927b658281407028e5643d8b9927c4aa720fd0d54a8a2f0c5565ae084e
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 4b2081b18c0a50c2dc36aae2584ef46f37819178f4c3bebfe7ba00af0d615de3
  designer_said: DN-9: confirmed in the package, from the CR Q6.9
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: ae3bd268b40521a4ba0d2918528019e0bb0023251dafebef602c4a3473704437
  designer_said: DN-9: confirmed in the package, from the CR Q6.9
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 837767a47aae61d599d6a5bc0e3d3df793d6a0e655c64e9e91bc4faf349fccbe
  designer_said: DN-10: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 13faa96127dd48d5bedc5b619a014ab52f2016b9d01f39bf2c23de1037746aee
  designer_said: DN-10: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: 18f4239b09843954106d4e2aeb7a0390d3850e26f9bb49e48bfcdd865009e41b
  designer_said: DN-3: confirmed in the package, from the CR header
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 6af37f8b17fd8969dde1b10677a69ce05f4b12cce4cd26f243c64cb802b028d3
  designer_said: DN-4: confirmed in the package, from the CR Q2.11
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
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 2bf72acc6728bf42747c8c65a2a5d6bde71629579ed20859cf5f7ba015b7b20d
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q3.4, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: c0ace379909d63196b0735913a88f66f6025f91a72f1d89c9926db01ba8437a2
  designer_said: AC-1 (decision), AC-2 (decision): confirmed in the package, from the CR Q3.1, Q3.4, Q8.9; Q3.2, Q3.4, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: db207781921a83430b3d99a2d2b8ec4b1474f5e4c331434f90b0420285e9c24f
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: d33e17e74a3b27151579e9b56dffdb5e815f560cb690c4e381172f0f39aac734
  designer_said: WF-2: confirmed in the package, from the CR Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 6115bf6fd974baea1f164c0caa7f1bbe3c0fd34a1241e94a3456205b9535a027
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 8763d63c499f2442aa76f86a5b3f9d175fa8a734ef16c913a90fba0d81355b92
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 520eb896d9af6843449b43f6867a7d4119db8b52d62d1676dd7852ca7d88cbfc
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 131a971c49b41672f284512e58c318e471964ebefc589bdfafa33a1673e05c34
  designer_said: WF-2: confirmed in the package, from the CR Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: db216fc91c171a1b590d7c8cf3532c7954bb414adfb9361ec5261ed6ca4e114b
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d5c5862297f81bf35bf44cea733a6f44b9b48ffb03fa5f3c924fa1bb90f0846b
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: a0cd28a05a694b6a43efdea82f6797e4c98aa8a96fdb81942fc041c515780d8c
  designer_said: SD-1: confirmed in the package, from the CR Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: de58baa102e2b4411fed23d3f05277a434d11345924eadc346d2ba4ccc30089a
  designer_said: SD-2: confirmed in the package, from the CR Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 9fc6286be6589b0c2206ed797bc87614b10d3f52b934ddf433822008c49e9065
  designer_said: SD-1 (decision), SD-2 (decision): confirmed in the package, from the CR Q6.1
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
  answer_digest: 7fb8293d5c98b2494c47d03d8df9b9f200ca3c28ac6cee6d83dc6e46996ec1e7
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 7bb79a83676972073ad2ed799d47c170193d4b6493dbb706722e46f3dbf1ff2d
  designer_said: WF-2: confirmed in the package, from the CR Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: f45e82144a010673347e935eaa4baaabeae70b890c234cf6e03cdb74c5ebe3f3
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 2b42de6f23f208518c1a123eb3354ebb5a538b2a4ab6b18d6aceb2664770c7ad
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: eb48a6354cce70a6e65eb451f00a0b416f77b4000df54751feb008df2910d2d8
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.5, Q4.6, Q4.10, Q6.8, Q8.2, Q8.6, Q8.12; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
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
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.3, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 9cdb22ea909892b2738e6813b63f3b00a28a6cfb14b50628e97279265c34a3cc
  designer_said: EV-2: confirmed in the package, from the CR Q7.1, Q4.5, Q8.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: f2cef31e0ec71d1c6f470ffadd7782e04e5528f3cbf438b7c65bbb192147e1d5
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q4.4, Q4.8, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 6d715e6c51e63a4d43b362c290a54db2452fac9103934090feeef1d258e16f77
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: a5723c8de8f24f86a34268e3fee33cbce3dfa69c1c95019dd4674fa69bc34187
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision): confirmed in the package, from the CR Q7.1, Q4.3, Q8.5; Q7.1, Q4.4, Q4.8, Q8.7; Q7.1, Q4.5, Q8.6; Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d3472aa83b404c43a0f9a1066e72a45c02dbdde0bb990f63b2271e2c0870a670
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2efcf7fb6ccd9d069d3408c4be3a9ac3da46cf056c31b8e4a90c9c8e981a6c06
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6e03326045aa0e870370eb0229aa38c6c06b530b6efe9289bb1635368bb79278
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: dc618de3f665d9de54089860db66f52998f591651ff13c2227e3c433e4e338da
  designer_said: RN-4: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5e32403a64fbf277b41739311b4850b350d5a10e03645fd5473888d4429316b5
  designer_said: RN-5: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 887d2747a366e4fb98594887eda38490629df6461cc3092d9c0deb276bc6f4f1
  designer_said: RN-6: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5285977b11ebd6ec164f1a1874d6f6d8e1c5333c3dfc1b83276c0b76c87f8429
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 96f190c46608c072165633b4f2cee6577e013046594a1dbf3e94511ee0b41bf0
  designer_said: RN-8: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 95bafff1ee1cab49b1e34d28bf67af98f5b277f633389e02500ff0226b477e93
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 610ef98921ffe67feee2eb8154ce5bc6cdac51e6ef2cab31536bfda51bd3278f
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e8661db0177df72d9ce7d86c543cd1e3b1e4d487723af527261c74330c2ff6f5
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a680138e4f8cabc5d800ebe97c1599a4891586f9d0c9f890970d6e5ec32465ae
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision): confirmed in the package, from the CR Q10.10; Q10.11; Q10.12; Q10.2; Q10.3; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: e52821e7837b8168d074f2c250817de8636a7af5ed09dc8a0e034ddb2f5d7e4b
  designer_said: LS-1: confirmed in the package, from the CR Q4.1, Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 4074cf81e10c4b8b2d906ebf8507715ed6b73e558e6b5a31df0a3737add3e83e
  designer_said: LS-2: confirmed in the package, from the CR Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: bd1a72b21a42772a28de3c21f4bb674fdfb9daa309efa8e0eecc9f45fca3ce9a
  designer_said: LS-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 0cffce7a49f7aba8e29d15bc9d7335715d57292b3af1c4356067de7edaf3d640
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision): confirmed in the package, from the CR Q4.1, Q4.3; Q4.4; Q4.5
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
  answer_digest: e488ef359a6a9294fc5fa404c02b5c1cb56de05250317d2892c28e1bb3c8b448
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.3; Q6.3, Q2.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: c767d95115bbb65ee7300959da7023d08b7b0ba963401131f9d2cf53a6ed66d4
  designer_said: LC-2 (decision), RC-2 (decision): confirmed in the package, from the CR Q6.2, Q2.6, Q5.1; Q6.2, Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 7872e712dd4fe6fa79455f71000501c331f5794497cfe5e8b14c1bf695ed1785
  designer_said: LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.5; Q6.5, Q2.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 86c22b36c7afd73837f982f173185b6014acb55e15ac816670b6f266c004b71a
  designer_said: LC-1 (decision), RC-1 (decision), LC-2 (decision), RC-2 (decision), LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.2, Q2.6, Q5.1; Q6.2, Q4.5; Q6.3; Q6.3, Q2.5; Q6.5; Q6.5, Q2.7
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
  answer_digest: 0f5097d7420b551c77b021e5e9ff8e22625d200113e68058eb8e1434e675ff04
  designer_said: LK-1: confirmed in the package, from the CR Q6.4, Q2.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-4
  cr: 0
  answer_digest: 316226c416c8d78405308d92be503c9b280def7cf4356f7a3e663d28e5ce1a7b
  designer_said: LK-1: confirmed in the package, from the CR Q6.4, Q2.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 7887649a263e7ab0e1ca8b94989abb77d44395e74da763146eaf17b281ce881b
  designer_said: RQ-1: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 1a6764aea19c603d936bfd97753d3726afc657968572cb9c5da361cc72b166b7
  designer_said: RQ-1: confirmed in the package, from the CR Q6.9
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
  designer_said: SV-1: confirmed in the package, from the CR Q4.1, Q4.3, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: 35784055b890f2a2c21fb11f442a128934dafd5c85802133e50137bc4384e739
  designer_said: SV-2: confirmed in the package, from the CR Q4.5, Q4.6, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 0
  answer_digest: a18d41d1d68d8d3378792cd8734f777c4a5fd48f8ca375fe8d6ee87a547647b8
  designer_said: SV-1 (decision), SV-2 (decision): confirmed in the package, from the CR Q4.1, Q4.3, Q3.4; Q4.5, Q4.6, Q3.4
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
  designer_said: TM-1: confirmed in the package, from the CR Q6.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e0d7641f62b598c952ffcb90c3b304d589e5014af6616073389446f67e7b743f
  designer_said: TM-2: confirmed in the package, from the CR Q6.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: dde138727b8c21216d2c8de73ec9d1a557b14000f272b96c3c7caddcb9badae6
  designer_said: TM-3: confirmed in the package, from the CR Q6.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 5ea1457d3ee48a14860f343812192135d20a5cc80f6d8d74d395b74e275f0561
  designer_said: TM-4: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 748f1769de29e49ff12e9d53812fb31fdaefa1449d8b087bc3c25d6c4f784516
  designer_said: TM-5: confirmed in the package, from the CR Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: f73873112e759a12cd81209542db787675bcca80005304271c1f2cfecab7c7c8
  designer_said: TM-6: confirmed in the package, from the CR Q6.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: c9cdb786fa649aa53882e1e5cf8b30c51173cc868bd7fa398dbbe2e386a3f2a8
  designer_said: TM-7: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 45672027bb8c0702d2280d34a5314339a4572b03b684dd5c6cb1b8f8a3165c12
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision): confirmed in the package, from the CR Q6.11; Q6.12; Q6.13; Q6.14; Q6.15; Q6.16; Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
