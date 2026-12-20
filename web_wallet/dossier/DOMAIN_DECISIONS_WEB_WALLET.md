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
  answer_digest: 4590c8f4b65aa6768a7e9916cece155b1e5b69f9b76cda14bde84fe68e6f250a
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
  answer_digest: 582b455232f5d0ba5a258c6d941c7fc1a413bf47b50f681e65d6cd8a78baee0f
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d4b95a6d466a0228cd870075b7cc3a03bc2a5a07bc6354b92a2eef62dac942f9
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: a79172fe8ca11652fb705a2f177b17aa20211a743953306c5d50e7d017873ea4
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 1fd2a038544388e7dcafa63d1696b2ce09bd71434da13ddc0381df8ac0854ced
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: bfdf6cde6b2ff4c1a239e31073d1ae0dee92acac094591c44a96428304259b73
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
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
  answer_digest: bb62682aa3f7d16e2f5e7b2b1f5f4f39d085fc996efd9c2b175ad53323057225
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
  answer_digest: df873f26ef068cfa77616dc4edc2cb390a81237ef068c3ed7356e3e81eeace69
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: cbebf195d20d6c8ab7672d9984e8d450b981aa0e84c3aa9b1e5b2b39b636859f
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 14c8ba54fa29402cf1a3344f1e4927709b1d7ddb3aa7ff1ab9c0538600dbc30e
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 4af59532db66681167eeee0bcfe48001f341889b0796e4260a5618f3d1678cd2
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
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
  answer_digest: 39cc557743e0a204cb71af8392c2b036e79aa590228af7e0155ee5e5507ae40f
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
  answer_digest: a572bb732a222d268b4890cb058e886363e7e156cb3fd7b597efdadbd3fa3f70
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 170a7d436d07feffa8ad6299e8dd1ceccf1e972e6a6424ccb9142ca342affc71
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: d5beda2cb27354d7bdf3997117bdaef8f8c949820529a3f7eb192ec2a76c5702
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 281757f366091e804e5560ee437d959511594363356c8d79ea32ceed19e84c25
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 9a8dbef3e2eaa861223ac9261ae513fea194abbbaddc7f6534af9fc93d74e19c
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
  answer_digest: ea06d71dca25ba107779887590a7a7964691b1bdc5267652b98fdc26548b8189
  designer_said: SD-1 (decision), SD-2 (decision): confirmed in the package, from the CR Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: 4560df78e1785df6490004e8a644e97fa2062e06cf49adfd4d293293a4ecbc3f
  designer_said: DN-6: confirmed in the package, from the CR Q2.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 0
  answer_digest: a276a313004d49e2289776ee04f2ee59a652f17a9382ff984608b1d9a20bc782
  designer_said: DN-6: confirmed in the package, from the CR Q2.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0fe2349a26a8030130a6cbd28ad839d447586066e629b80d89ba13088621e2f4
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 109e32c5d0299ae54421454dece0b15ae4002b1c9594292bc5b9e741b24a6470
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d65106cedc440ce46123b4e3f5a318b1a576d0a7f5fcdca7b53d5875f3ca7842
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 42d07039c3b737a5196c5ac17a2e0e564666de23a1b711457b4f3b04bf558ca7
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: a5d69325d88fc92a25f52f4f58d1f7234faa60568832e073b2805a1fc2dd1a31
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision): confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c4c6b64e2d68fc6fb377686c83f935799a22f21c64bfd575b80a21e2a51af497
  designer_said: RU-2: confirmed in the package, from the CR Q4.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: ae262b69f8c48b813d869a382639d515a87cc2426fe1dfcfff20e6e256a0e3e0
  designer_said: RU-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e5022ccc4cf6b25884528f3e06dd99aae7fb95a4d172874c5554feb072dbce80
  designer_said: RU-4: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c708dc4d345c44e0befad189ea50ad585e36bf1a437df4735652001a16e31f2c
  designer_said: RU-5: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e4b076eab39e7144f23e2238ae7b40d2576c27bb155c96b409bf6805f686f973
  designer_said: RU-2 (decision), RU-3 (decision), RU-4 (decision), RU-5 (decision): confirmed in the package, from the CR Q4.4; Q4.8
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
  answer_digest: 77f56e52149f43733f668c7cf8fa87abd36314179bef2474de9b2e5ccd91a58e
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q4.4, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 3ae328f35a325725654b090b9b7c60ea9b17b29b5006b457c13de5af72d170cd
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q4.4, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 60df464dc23a5b3ba5339e2ea204278cd570f529481c1a65728c94dbda0f2f1f
  designer_said: EV-7: confirmed in the package, from the CR Q7.1, Q4.4, Q8.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 3fe4ffa139bbd926abef0ae82cb06d4ce63535b5cda61818c532a54691e4c419
  designer_said: EV-1 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision): confirmed in the package, from the CR Q7.1, Q4.3, Q8.5; Q7.1, Q4.4, Q4.8, Q8.7; Q7.1, Q4.4, Q8.20; Q7.1, Q4.4, Q8.21; Q7.1, Q4.4, Q8.22; Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: fd105c1a132fe21863d620c442686b46ae904d352fd5c9199dbeb94cf82a32b2
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a14cc274213f9541c6cd04e319a39c32814b1ce41069b2f6ce2a4a2815fe77fc
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d9712b4c2ec34f08f48fd88442ebd8aa7fbf5e789e23b3e0f34a1a4f1c3ec44e
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 40bd19ee2a45c32a0f6f0a003b0431db75270291ffb9b5e08c8c3bf9eb49b24a
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d80d16d5c89f47676e9a92d1a29668e8ecc7db3a1e258903ec3341abaf05fb01
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b74daf69427201de81428031c7e36519f25c4cadd0a233a19769380e6095dc61
  designer_said: RN-12: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d02aa9fd62900db2e8ae745820504b87eeb062ab419e3a3dcecba12cde3ce925
  designer_said: RN-13: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e2e0b1980a9bb363f3e4312e3ab2ab59588ed78f941a124ccca8bcb87cadf7e5
  designer_said: RN-14: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 84f3a9f04f770d0bee330a05d8d47804bf33cec56b7c63e134630f6df6d3dd01
  designer_said: RN-15: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: beb1fdf343f9558aca9150c1e9904b146e71fdb8c2390e2b7abb71dcb3867b2a
  designer_said: RN-16: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 093d4baf5639053736dfe2861924b297537506e95f2f72dc5da1f422868be8c6
  designer_said: RN-17: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 960ce9f5b0e1932926cafc2a0533f69f21fa0b61d307729fcadb6abe4c14955c
  designer_said: RN-18: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 724b013f8d3a4145884377a28d85175f4ec7287d1b1b75833a0e8d0e35df7218
  designer_said: RN-19: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2eacc32eee14f5aaf93fd6a888d0c6d13ec1f412492280c4043a10648c582241
  designer_said: RN-20: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ca3cb8397c589116462c4800a8f079fe23a25ac254506bf47614ebf3f08f57bf
  designer_said: RN-21: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 8eab2ceae62274de1ad848bbcf3bbd1501746eaf786d5ad7a3d31e3a05d81c39
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-7 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision): confirmed in the package, from the CR Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.2; Q10.20; Q10.21; Q10.22; Q10.3; Q10.4; Q10.8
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
  answer_digest: d1d07d5e3dc68d060f5662a129a4ce103b8400a956eb18a23bdcb8a1bf0d8304
  designer_said: LS-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 5edfb8a6172f84aa680f0dfca49bf513d0723cb0faec33a074e71f702c9e663c
  designer_said: LS-4: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 4c7be8ced0b7eb1f5e3adf6fc1b1fc381c2f6a2a4bfe8df958ae8f96656baa76
  designer_said: LS-5: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: c56a9bdcd4842063e9cf5a26d5469c137e14bfd8cc0e55b0ab3b59a2965e3959
  designer_said: LS-1 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision): confirmed in the package, from the CR Q4.1, Q4.3; Q4.4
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
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.2, Q6.3, Q6.4, Q2.5, Q2.6, Q5.1; Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: dd8f8c6bd74492a66f154bc549efc56574f8b2a985cde6f226aa77892b593273
  designer_said: LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.5; Q6.5, Q2.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 5111d181643fdd4dc654fca52dcb14b42e3a9ae391b1f19ed229070b0691cf5e
  designer_said: LC-1 (decision), RC-1 (decision), LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.2, Q6.3, Q6.4, Q2.5, Q2.6, Q5.1; Q6.3; Q6.5; Q6.5, Q2.7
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
  designer_said: RQ-1: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 1d4df9f91ab67f9726a89b7f5326e25ce4fb184905a0daa588755aae035ab404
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
  answer_digest: 9e51f631e45bc5ce5b0e730e95deea462b3564a8cf329f457d0aef5379bc5b81
  designer_said: SV-1: confirmed in the package, from the CR Q4.1, Q4.3, Q3.4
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
  answer_digest: fba3d995644fadbe1818f481c5f7d38c6c6bf739b6d54bb412ff19888303a5cd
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
  answer_digest: f43da7ae3cd6a34321c037f2ac3c26edbb26ba5c49fad8ea389ee8e722b37afb
  designer_said: TM-7: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 381a6fe76985099ce325f7e227d4e8736b66ec80cb460a38b406c36808e82471
  designer_said: TM-8: confirmed in the package, from the CR Q6.5, Q2.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6851d5335781c2dffdb5160b1b2e0db66b7d3c9c227f09f37c67745895d9738d
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision): confirmed in the package, from the CR Q6.11; Q6.12; Q6.13; Q6.14; Q6.15; Q6.16; Q6.17; Q6.5, Q2.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 1
  answer_digest: 206bd216bbc7e293b6e4c32c74c264b5a0ab982b194d42ce2f1a001807a51407
  designer_said: DN-2: confirmed in the package, from the CR CR_1:Q9.1, CR_1:Q9.2, CR_1:Q9.3, CR_1:Q9.4, CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 582b455232f5d0ba5a258c6d941c7fc1a413bf47b50f681e65d6cd8a78baee0f
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: d4b95a6d466a0228cd870075b7cc3a03bc2a5a07bc6354b92a2eef62dac942f9
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: a79172fe8ca11652fb705a2f177b17aa20211a743953306c5d50e7d017873ea4
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 1fd2a038544388e7dcafa63d1696b2ce09bd71434da13ddc0381df8ac0854ced
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 945340238bdc4c4a8631e397101f95b0170497647aaa863014f401eafa8a052f
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: a09b16a72ed5b8fb267f31cad80a6d14c9dc2c7e51ff4f853628ce6b6ee1247c
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: ad1272c258e9897a94ccb8b62de668f3c50a8c48547ef403ebdba15c1159c74a
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q3.4, Q8.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 2bf72acc6728bf42747c8c65a2a5d6bde71629579ed20859cf5f7ba015b7b20d
  designer_said: AC-2: confirmed in the package, from the CR Q3.2, Q3.4, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 3cf406f49fefdedeb5428e1d4cda788f66cd1ad85142eb329fef5b20df69397f
  designer_said: AC-3: confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 00abf281f8d95d152d76039a4e755e3ee50b1224c150b13cb57a4149e6ea0f85
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision): confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.3; Q3.1, Q3.4, Q8.9; Q3.2, Q3.4, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: db207781921a83430b3d99a2d2b8ec4b1474f5e4c331434f90b0420285e9c24f
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 6115bf6fd974baea1f164c0caa7f1bbe3c0fd34a1241e94a3456205b9535a027
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 8763d63c499f2442aa76f86a5b3f9d175fa8a734ef16c913a90fba0d81355b92
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: df873f26ef068cfa77616dc4edc2cb390a81237ef068c3ed7356e3e81eeace69
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: cbebf195d20d6c8ab7672d9984e8d450b981aa0e84c3aa9b1e5b2b39b636859f
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 14c8ba54fa29402cf1a3344f1e4927709b1d7ddb3aa7ff1ab9c0538600dbc30e
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 1a20b6266836783ed307a56708f82de43f4fcf1f14cdf7e48403013f64c52c52
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: dea8bea1ad5f25fefcac0c2b30ab070b58f094cc3e6f00d16d928c634f301869
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 39cc557743e0a204cb71af8392c2b036e79aa590228af7e0155ee5e5507ae40f
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: a572bb732a222d268b4890cb058e886363e7e156cb3fd7b597efdadbd3fa3f70
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 170a7d436d07feffa8ad6299e8dd1ceccf1e972e6a6424ccb9142ca342affc71
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: d5beda2cb27354d7bdf3997117bdaef8f8c949820529a3f7eb192ec2a76c5702
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: f3b58db31db7faa41e86fc9979c94aba6130cc8b0ddd3b2614d700a86e3b6f74
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 4449b45759daa4401f0d63203adf95d62a861cea72d7a0c35ac03ffc3f5abdc1
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: d418b2a020d12cc553f5723b959fa05fa14854d06453f2c52d58aec275d0a5a1
  designer_said: DN-6: confirmed in the package, from the CR CR_1:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 47c9f4ed4782b2c3ef3429fc4cbe049d2178b937894d4256cb20306662706bd6
  designer_said: DN-6: confirmed in the package, from the CR CR_1:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 0fe2349a26a8030130a6cbd28ad839d447586066e629b80d89ba13088621e2f4
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 109e32c5d0299ae54421454dece0b15ae4002b1c9594292bc5b9e741b24a6470
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: d65106cedc440ce46123b4e3f5a318b1a576d0a7f5fcdca7b53d5875f3ca7842
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 42d07039c3b737a5196c5ac17a2e0e564666de23a1b711457b4f3b04bf558ca7
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 0a97546c6334400592e35e3a025f3c9e43d26ddacd563552b951e4bfbf68962c
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 4b39805e35fa57fa180eadbfabe4a2180df6f226c84a8e2a9ece272b7396c80a
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 2c8bab17dce57e53f7c3cebdf3482e70eab07ca2bb615249739904a0a25fb623
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.3, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: f2cef31e0ec71d1c6f470ffadd7782e04e5528f3cbf438b7c65bbb192147e1d5
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q4.4, Q4.8, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 6d715e6c51e63a4d43b362c290a54db2452fac9103934090feeef1d258e16f77
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 77f56e52149f43733f668c7cf8fa87abd36314179bef2474de9b2e5ccd91a58e
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q4.4, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 3ae328f35a325725654b090b9b7c60ea9b17b29b5006b457c13de5af72d170cd
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q4.4, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 60df464dc23a5b3ba5339e2ea204278cd570f529481c1a65728c94dbda0f2f1f
  designer_said: EV-7: confirmed in the package, from the CR Q7.1, Q4.4, Q8.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 5a5c8aeef6ccb696f4f63e3d1517d3a298e7c0004876e60b8d183beb585b9789
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: f8dac87f3895f2f9c18701f3d558be2cf0f40b52f4f3144139ca4aefdf43e4c0
  designer_said: EV-1 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2; Q7.1, Q4.3, Q8.5; Q7.1, Q4.4, Q4.8, Q8.7; Q7.1, Q4.4, Q8.20; Q7.1, Q4.4, Q8.21; Q7.1, Q4.4, Q8.22; Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: fd105c1a132fe21863d620c442686b46ae904d352fd5c9199dbeb94cf82a32b2
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a14cc274213f9541c6cd04e319a39c32814b1ce41069b2f6ce2a4a2815fe77fc
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d9712b4c2ec34f08f48fd88442ebd8aa7fbf5e789e23b3e0f34a1a4f1c3ec44e
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 40bd19ee2a45c32a0f6f0a003b0431db75270291ffb9b5e08c8c3bf9eb49b24a
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d80d16d5c89f47676e9a92d1a29668e8ecc7db3a1e258903ec3341abaf05fb01
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: b74daf69427201de81428031c7e36519f25c4cadd0a233a19769380e6095dc61
  designer_said: RN-12: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: d02aa9fd62900db2e8ae745820504b87eeb062ab419e3a3dcecba12cde3ce925
  designer_said: RN-13: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e2e0b1980a9bb363f3e4312e3ab2ab59588ed78f941a124ccca8bcb87cadf7e5
  designer_said: RN-14: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 84f3a9f04f770d0bee330a05d8d47804bf33cec56b7c63e134630f6df6d3dd01
  designer_said: RN-15: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: beb1fdf343f9558aca9150c1e9904b146e71fdb8c2390e2b7abb71dcb3867b2a
  designer_said: RN-16: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 093d4baf5639053736dfe2861924b297537506e95f2f72dc5da1f422868be8c6
  designer_said: RN-17: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 960ce9f5b0e1932926cafc2a0533f69f21fa0b61d307729fcadb6abe4c14955c
  designer_said: RN-18: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 724b013f8d3a4145884377a28d85175f4ec7287d1b1b75833a0e8d0e35df7218
  designer_said: RN-19: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2eacc32eee14f5aaf93fd6a888d0c6d13ec1f412492280c4043a10648c582241
  designer_said: RN-20: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ca3cb8397c589116462c4800a8f079fe23a25ac254506bf47614ebf3f08f57bf
  designer_said: RN-21: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 2475f20a9678cd78432ea9a9c57238ddaef40daf7971f0a947b16253ac444888
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f016817ff4d3f63c9f42f01f6a41f1ce64572149e9659ad0d483cc97ac580ab2
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a92cdd3b59a674c256fe225fa60a2f5b21095d026110b8c9d65ef9884a359fb7
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 84b8e27d33739c62d4e711f74fb8c0e894e757f05fa28e43bd5bd79a02f63c14
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-7 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision): confirmed in the package, from the CR CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.2; Q10.20; Q10.21; Q10.22; Q10.3; Q10.4; Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: d189bdf708270c5269e36c49893cf8121ffd55f2af44f0d73201b85dc148abc2
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.2, Q6.3, Q6.4, Q2.5, Q2.6, Q5.1; Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: efa4c2d8df3d8835b3a6ef49f19f8b41603ec2af297e1cbb090bd314b487e8d8
  designer_said: LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2; Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 1
  answer_digest: f93f7a9f551b038d1609297199400ed130d9e4851673bb1971b6eba5fd09a9d9
  designer_said: LC-1 (decision), RC-1 (decision), LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2; Q6.2, Q6.3, Q6.4, Q2.5, Q2.6, Q5.1; Q6.3; Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 5dc1f0f6307bd821d0f6bca91f1305509ec1612a5ead12a2293efd040eaf2d7f
  designer_said: RQ-1: confirmed in the package, from the CR CR_1:Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 1
  answer_digest: 99a929be33a82ace68d99d4050c2be9e741e345f8234bab3b806ee90632474ff
  designer_said: RQ-1: confirmed in the package, from the CR CR_1:Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 2
  answer_digest: 454ba1fca19007b287d45f36cedd051f690d755dac408019d89e9ac70f262f4b
  designer_said: DN-2: confirmed in the package, from the CR CR_2:Q9.1, CR_2:Q9.2, CR_2:Q9.3, CR_2:Q9.4, CR_2:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 582b455232f5d0ba5a258c6d941c7fc1a413bf47b50f681e65d6cd8a78baee0f
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: d4b95a6d466a0228cd870075b7cc3a03bc2a5a07bc6354b92a2eef62dac942f9
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: a79172fe8ca11652fb705a2f177b17aa20211a743953306c5d50e7d017873ea4
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 1fd2a038544388e7dcafa63d1696b2ce09bd71434da13ddc0381df8ac0854ced
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 945340238bdc4c4a8631e397101f95b0170497647aaa863014f401eafa8a052f
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 6ba7a6678ae5c70b49cbdbe3a2db1b5855b7ab5ee1d4f6a55b51427d3a427647
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 2
  answer_digest: 15e7f38807e29cb1f93bd179595918ca5bef083fcdd4e759d1825025cdf26b01
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: db207781921a83430b3d99a2d2b8ec4b1474f5e4c331434f90b0420285e9c24f
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 6115bf6fd974baea1f164c0caa7f1bbe3c0fd34a1241e94a3456205b9535a027
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 8763d63c499f2442aa76f86a5b3f9d175fa8a734ef16c913a90fba0d81355b92
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: df873f26ef068cfa77616dc4edc2cb390a81237ef068c3ed7356e3e81eeace69
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: cbebf195d20d6c8ab7672d9984e8d450b981aa0e84c3aa9b1e5b2b39b636859f
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 14c8ba54fa29402cf1a3344f1e4927709b1d7ddb3aa7ff1ab9c0538600dbc30e
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 1a20b6266836783ed307a56708f82de43f4fcf1f14cdf7e48403013f64c52c52
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 22271b8430f213a651f78d6d6d2e2b787fa9273f303a274688ff68a3d9091e30
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 2
  answer_digest: 63ef370292c66f3a89c92f7a55642bfba70a1cea4413d9ad4f9fe2e08ab08572
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 39cc557743e0a204cb71af8392c2b036e79aa590228af7e0155ee5e5507ae40f
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: a572bb732a222d268b4890cb058e886363e7e156cb3fd7b597efdadbd3fa3f70
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 170a7d436d07feffa8ad6299e8dd1ceccf1e972e6a6424ccb9142ca342affc71
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: d5beda2cb27354d7bdf3997117bdaef8f8c949820529a3f7eb192ec2a76c5702
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: f3b58db31db7faa41e86fc9979c94aba6130cc8b0ddd3b2614d700a86e3b6f74
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: 1a9064b74955a8e7b757ff170628e5730ee05a72f6c3c1ce81794719f5a1937b
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 2
  answer_digest: c7783ccea1e0eddb75bbfc1e099aea90ef4769b48eac10b072c00a2a8d25733e
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 2
  answer_digest: 81d6c68527daa6e8135416b50fbc209557ba06704144a188012f55155fdefe7a
  designer_said: DN-6: confirmed in the package, from the CR CR_2:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 2
  answer_digest: e95a83141083e414a7ba4dd744687a614caf10c64ae6f591634a4c078290a78f
  designer_said: DN-6: confirmed in the package, from the CR CR_2:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 0fe2349a26a8030130a6cbd28ad839d447586066e629b80d89ba13088621e2f4
  designer_said: WF-3: confirmed in the package, from the CR Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 109e32c5d0299ae54421454dece0b15ae4002b1c9594292bc5b9e741b24a6470
  designer_said: WF-5: confirmed in the package, from the CR Q4.4, Q6.5, Q8.17, Q8.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: d65106cedc440ce46123b4e3f5a318b1a576d0a7f5fcdca7b53d5875f3ca7842
  designer_said: WF-6: confirmed in the package, from the CR Q4.4, Q6.5, Q8.18, Q8.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 42d07039c3b737a5196c5ac17a2e0e564666de23a1b711457b4f3b04bf558ca7
  designer_said: WF-7: confirmed in the package, from the CR Q4.4, Q6.5, Q8.19, Q8.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 0a97546c6334400592e35e3a025f3c9e43d26ddacd563552b951e4bfbf68962c
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 75cc3b3ec7b81ae6ba7b47149665479b5aa095983afabf3ac0f1d30f4b598b40
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 65adb74698656710be35f0268e9f92e0b5a77e76a794bdcf7b1cc84cae37ba30
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.4, Q4.8, Q4.10, Q6.6, Q8.3, Q8.7, Q8.13; Q4.4, Q6.5, Q8.17, Q8.23; Q4.4, Q6.5, Q8.18, Q8.24; Q4.4, Q6.5, Q8.19, Q8.25; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 2c8bab17dce57e53f7c3cebdf3482e70eab07ca2bb615249739904a0a25fb623
  designer_said: EV-1: confirmed in the package, from the CR Q7.1, Q4.3, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: f2cef31e0ec71d1c6f470ffadd7782e04e5528f3cbf438b7c65bbb192147e1d5
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q4.4, Q4.8, Q8.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 6d715e6c51e63a4d43b362c290a54db2452fac9103934090feeef1d258e16f77
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 77f56e52149f43733f668c7cf8fa87abd36314179bef2474de9b2e5ccd91a58e
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q4.4, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 3ae328f35a325725654b090b9b7c60ea9b17b29b5006b457c13de5af72d170cd
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q4.4, Q8.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 60df464dc23a5b3ba5339e2ea204278cd570f529481c1a65728c94dbda0f2f1f
  designer_said: EV-7: confirmed in the package, from the CR Q7.1, Q4.4, Q8.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 5a5c8aeef6ccb696f4f63e3d1517d3a298e7c0004876e60b8d183beb585b9789
  designer_said: EV-8: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: c7c70005f66ec1c2eef63c21f629a0bbc4cf58d7f7b0dcef706d9e476b6a0ef3
  designer_said: EV-9: confirmed in the package, from the CR CR_2:Q7.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 2
  answer_digest: 55295f2514b970c076c9644435c9b2b96768780d7acb0add747a511d3cc28ec2
  designer_said: EV-1 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2; CR_2:Q7.1, CR_2:Q8.2; Q7.1, Q4.3, Q8.5; Q7.1, Q4.4, Q4.8, Q8.7; Q7.1, Q4.4, Q8.20; Q7.1, Q4.4, Q8.21; Q7.1, Q4.4, Q8.22; Q7.1, Q8.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: fd105c1a132fe21863d620c442686b46ae904d352fd5c9199dbeb94cf82a32b2
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a14cc274213f9541c6cd04e319a39c32814b1ce41069b2f6ce2a4a2815fe77fc
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d9712b4c2ec34f08f48fd88442ebd8aa7fbf5e789e23b3e0f34a1a4f1c3ec44e
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 40bd19ee2a45c32a0f6f0a003b0431db75270291ffb9b5e08c8c3bf9eb49b24a
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d80d16d5c89f47676e9a92d1a29668e8ecc7db3a1e258903ec3341abaf05fb01
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b74daf69427201de81428031c7e36519f25c4cadd0a233a19769380e6095dc61
  designer_said: RN-12: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: d02aa9fd62900db2e8ae745820504b87eeb062ab419e3a3dcecba12cde3ce925
  designer_said: RN-13: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: e2e0b1980a9bb363f3e4312e3ab2ab59588ed78f941a124ccca8bcb87cadf7e5
  designer_said: RN-14: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 84f3a9f04f770d0bee330a05d8d47804bf33cec56b7c63e134630f6df6d3dd01
  designer_said: RN-15: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: beb1fdf343f9558aca9150c1e9904b146e71fdb8c2390e2b7abb71dcb3867b2a
  designer_said: RN-16: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 093d4baf5639053736dfe2861924b297537506e95f2f72dc5da1f422868be8c6
  designer_said: RN-17: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 960ce9f5b0e1932926cafc2a0533f69f21fa0b61d307729fcadb6abe4c14955c
  designer_said: RN-18: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 724b013f8d3a4145884377a28d85175f4ec7287d1b1b75833a0e8d0e35df7218
  designer_said: RN-19: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2eacc32eee14f5aaf93fd6a888d0c6d13ec1f412492280c4043a10648c582241
  designer_said: RN-20: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: ca3cb8397c589116462c4800a8f079fe23a25ac254506bf47614ebf3f08f57bf
  designer_said: RN-21: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 2475f20a9678cd78432ea9a9c57238ddaef40daf7971f0a947b16253ac444888
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f016817ff4d3f63c9f42f01f6a41f1ce64572149e9659ad0d483cc97ac580ab2
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: a92cdd3b59a674c256fe225fa60a2f5b21095d026110b8c9d65ef9884a359fb7
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b8ccc95b493b4e77ac58133b1d7ac34747efbe24ee766910f40afa5efb8e611a
  designer_said: RN-33: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: de631a4925c6655b073d23ce63003a9dbbd3c3ec5fac505885b3082ecc5c4490
  designer_said: RN-34: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: b630079639538b1e676ab931d96921b3a1c6e9f37311cdc7df0595941c3bbce5
  designer_said: RN-35: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: f5eafca6eea1c5543fe532b4ce3d2b247a61e256328dc6a51fde9ce49dc32a4e
  designer_said: RN-36: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 2
  answer_digest: 272a38f3af5460eed4a225bbeefef74c431f2d3172045836cdfde85d3a737318
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-7 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision): confirmed in the package, from the CR CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.2; Q10.20; Q10.21; Q10.22; Q10.3; Q10.4; Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: e52821e7837b8168d074f2c250817de8636a7af5ed09dc8a0e034ddb2f5d7e4b
  designer_said: LS-1: confirmed in the package, from the CR Q4.1, Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 4a0f2d766b64c7fefdfc7d74fa932c1a1ccac1908ff6679cbd0d7494cae48651
  designer_said: LS-2: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: d1d07d5e3dc68d060f5662a129a4ce103b8400a956eb18a23bdcb8a1bf0d8304
  designer_said: LS-3: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 5edfb8a6172f84aa680f0dfca49bf513d0723cb0faec33a074e71f702c9e663c
  designer_said: LS-4: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 4c7be8ced0b7eb1f5e3adf6fc1b1fc381c2f6a2a4bfe8df958ae8f96656baa76
  designer_said: LS-5: confirmed in the package, from the CR Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 2
  answer_digest: 7d9463d9e2e3acaf964b563e6661fb1fb5e9e3ca3f9b56bd0f50268df082d742
  designer_said: LS-1 (decision), LS-2 (decision), LS-3 (decision), LS-4 (decision), LS-5 (decision): confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2; Q4.1, Q4.3; Q4.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: f26f4c63ff4116845cf9656ac2d9bda50d60d789f1a38f11e3aac1f296b67119
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR CR_2:Q5.1; CR_2:Q6.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: efa4c2d8df3d8835b3a6ef49f19f8b41603ec2af297e1cbb090bd314b487e8d8
  designer_said: LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2; Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 2
  answer_digest: 05b4834b4633f2a12537e1181977a345bee33a0ad1ef7eaf5dc87b97676f3443
  designer_said: LC-1 (decision), RC-1 (decision), LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR CR_1:Q6.1, CR_1:Q6.2; CR_2:Q5.1; CR_2:Q6.1; Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 2e49c003404b1b35c341033e184ea8319cac1ddfc567e354b9ce3d0821fa6481
  designer_said: RQ-1: confirmed in the package, from the CR CR_2:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 2
  answer_digest: 6812c7b779543ca1333a8b1d64b5891926a7e14dd27c90ff638d6b5c6fe87815
  designer_said: RQ-1: confirmed in the package, from the CR CR_2:Q6.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: b8d054f50c846699b9ed0420b256aaad7cc2b3a472ce0db8ca8562b177039c55
  designer_said: SV-1: confirmed in the package, from the CR Q4.1, Q4.3, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: 0c211252cf117973be2eb0a321e3e6847bb5a4f2cf45066ca3231bc3a78b1692
  designer_said: SV-2: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 2
  answer_digest: 694edac32029fde218b40f653acc615cdc048787383048914eb332baa5e17083
  designer_said: SV-1 (decision), SV-2 (decision): confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.5; Q4.1, Q4.3, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 3
  answer_digest: 688aeba56bcf7db7f65538882a70441a631ec1331a024c75171744f8fe7e81f1
  designer_said: DN-2: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q9.1, CR_3:Q9.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 1bba7256bc77211c7d8227c32f8541faefa4c92920b57ab5336cc57f8a9c5667
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: a445ca1afa0a302d829d1cb97de4fcfd9ce1262cc066bdf59d57035c297cfa4b
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: f9b9afa6d9d733af31368e772c509472809308a83920f716efa803ff5b08162d
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 606fb9aff0df2946b1c7fdfba114e9189aea6b18b5b9bdcf88c451d17a472d16
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 691f4e2f16af5e851b8e066be2db6026d957de79341573172c6a5484df554786
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 3f9a35a841387f279ae3b6fd47507ae2e528bba0353ef6aa487532e702624c34
  designer_said: WF-7: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 945340238bdc4c4a8631e397101f95b0170497647aaa863014f401eafa8a052f
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: 6ba7a6678ae5c70b49cbdbe3a2db1b5855b7ab5ee1d4f6a55b51427d3a427647
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 3
  answer_digest: b600fda2f7a5790c91252428326766288efe78339161657cbb6b25c6e4719d3d
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; CR_3:Q4.1, CR_3:Q4.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: c325b43c94ebd8baf898fc70b41ac006d71e1499cc1d93116e635822663099ff
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 71cf80a666d6a0adfba942a238447c955a7583aed5a34765abc37b17ee8e60db
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: ed01d0412c9abdc24aeba609679b021ee207757b09ea466db566e0698db9542b
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: d56c4317c6598733379ed84f5b22b45c2c5a44a90b0a3f2c483d20276911aa6e
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: bd34d50f40e61e50f59c366343a5f2025bfe2cac00f2a654118da31504bb98ce
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: ff3e8422d89b6ecc2fe851132b6a8d3e0b3a7e1dac72f9f35e17e146ed4be0f8
  designer_said: WF-7: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: f3b58db31db7faa41e86fc9979c94aba6130cc8b0ddd3b2614d700a86e3b6f74
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: 1a9064b74955a8e7b757ff170628e5730ee05a72f6c3c1ce81794719f5a1937b
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 3
  answer_digest: c230e58fdd56ef152635aeb9d85cf2828f5df723d8f82046f7f1b2b0ab4eee1e
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; CR_3:Q4.1, CR_3:Q4.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 1a60db864573c58d34fb564e2bae7b526435d6f84c2e16ab9e3cc6192b5e6cf9
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 768be55224374cd63bb8ac81a046d4e6a6968e9c07dea6b216ad3c8bdfeb50e9
  designer_said: WF-3: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: b1f74cb080e77f286f42b5a94d97f61c7cac8d75b68570800bd616c2294f1ba1
  designer_said: WF-4: confirmed in the package, from the CR Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 1f13102521680d23705440fcfb40b20557de0347a07c728c2a9033a08d22fa93
  designer_said: WF-5: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 6a113552202d3ca39b24f1ff36a5aa0db667b37b41ca21aa70089b8db181ab30
  designer_said: WF-6: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 544bd12e1130eb98521b23def843141bf247a375d304231d0cf31dd50974fa7b
  designer_said: WF-7: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 0a97546c6334400592e35e3a025f3c9e43d26ddacd563552b951e4bfbf68962c
  designer_said: WF-8: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 75cc3b3ec7b81ae6ba7b47149665479b5aa095983afabf3ac0f1d30f4b598b40
  designer_said: WF-9: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 3
  answer_digest: 0188d33b72d6792be7eb5adf396fda5863f2063b51587b2d047d336cb2613b44
  designer_said: WF-1 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.4; CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3, CR_2:Q4.4, CR_2:Q8.1, CR_2:Q8.2; CR_3:Q4.1, CR_3:Q4.2; Q4.1, Q4.2, Q4.3, Q4.10, Q4.11, Q5.1, Q5.2, Q8.1, Q8.5, Q8.11; Q4.9, Q4.10, Q4.13, Q8.4, Q8.8, Q8.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 8fb3ccea8f413c0c3226ed283516a13b8f03b378fd25f64df6faa636397ef23d
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: fd105c1a132fe21863d620c442686b46ae904d352fd5c9199dbeb94cf82a32b2
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a7f4c34f784f43016b5e56f6d740e93cdf8800c8aacbc8840d257d9e5f97754a
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a14cc274213f9541c6cd04e319a39c32814b1ce41069b2f6ce2a4a2815fe77fc
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d9712b4c2ec34f08f48fd88442ebd8aa7fbf5e789e23b3e0f34a1a4f1c3ec44e
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 40bd19ee2a45c32a0f6f0a003b0431db75270291ffb9b5e08c8c3bf9eb49b24a
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d80d16d5c89f47676e9a92d1a29668e8ecc7db3a1e258903ec3341abaf05fb01
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b74daf69427201de81428031c7e36519f25c4cadd0a233a19769380e6095dc61
  designer_said: RN-12: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d02aa9fd62900db2e8ae745820504b87eeb062ab419e3a3dcecba12cde3ce925
  designer_said: RN-13: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: e2e0b1980a9bb363f3e4312e3ab2ab59588ed78f941a124ccca8bcb87cadf7e5
  designer_said: RN-14: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 84f3a9f04f770d0bee330a05d8d47804bf33cec56b7c63e134630f6df6d3dd01
  designer_said: RN-15: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: beb1fdf343f9558aca9150c1e9904b146e71fdb8c2390e2b7abb71dcb3867b2a
  designer_said: RN-16: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 093d4baf5639053736dfe2861924b297537506e95f2f72dc5da1f422868be8c6
  designer_said: RN-17: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 960ce9f5b0e1932926cafc2a0533f69f21fa0b61d307729fcadb6abe4c14955c
  designer_said: RN-18: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 724b013f8d3a4145884377a28d85175f4ec7287d1b1b75833a0e8d0e35df7218
  designer_said: RN-19: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2eacc32eee14f5aaf93fd6a888d0c6d13ec1f412492280c4043a10648c582241
  designer_said: RN-20: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: ca3cb8397c589116462c4800a8f079fe23a25ac254506bf47614ebf3f08f57bf
  designer_said: RN-21: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 2475f20a9678cd78432ea9a9c57238ddaef40daf7971f0a947b16253ac444888
  designer_said: RN-30: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f016817ff4d3f63c9f42f01f6a41f1ce64572149e9659ad0d483cc97ac580ab2
  designer_said: RN-31: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: a92cdd3b59a674c256fe225fa60a2f5b21095d026110b8c9d65ef9884a359fb7
  designer_said: RN-32: confirmed in the package, from the CR CR_1:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b8ccc95b493b4e77ac58133b1d7ac34747efbe24ee766910f40afa5efb8e611a
  designer_said: RN-33: confirmed in the package, from the CR CR_2:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: de631a4925c6655b073d23ce63003a9dbbd3c3ec5fac505885b3082ecc5c4490
  designer_said: RN-34: confirmed in the package, from the CR CR_2:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: b630079639538b1e676ab931d96921b3a1c6e9f37311cdc7df0595941c3bbce5
  designer_said: RN-35: confirmed in the package, from the CR CR_2:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: f5eafca6eea1c5543fe532b4ce3d2b247a61e256328dc6a51fde9ce49dc32a4e
  designer_said: RN-36: confirmed in the package, from the CR CR_2:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 64671f568f23796cab19b850b79a2b754a023c413ee0cd903aee3ee36ab2ee5b
  designer_said: RN-37: confirmed in the package, from the CR CR_3:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d86c1c2b581fe78b0499cf29239bfedc0bea42e03f032c423944c4d10aa95fec
  designer_said: RN-38: confirmed in the package, from the CR CR_3:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: d7312306bdce88bc60b2894562032e4e514788078675860ab77eed28ea5e69af
  designer_said: RN-39: confirmed in the package, from the CR CR_3:Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 98f577c15096c819eb055373e650ef8f1b1e13acaab54735bd9968eff8150fae
  designer_said: RN-40: confirmed in the package, from the CR CR_3:Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 3
  answer_digest: 425b34aaf66d9e1c547a7aaf304dfba7f33e6ef89048f9be62d232d58481e135
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-7 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision), RN-37 (decision), RN-38 (decision), RN-39 (decision), RN-40 (decision): confirmed in the package, from the CR CR_1:Q10.2; CR_1:Q10.3; CR_1:Q10.4; CR_2:Q10.2; CR_2:Q10.3; CR_2:Q10.4; CR_2:Q10.5; CR_3:Q10.2; CR_3:Q10.3; CR_3:Q10.4; CR_3:Q10.5; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.2; Q10.20; Q10.21; Q10.22; Q10.3; Q10.4; Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
