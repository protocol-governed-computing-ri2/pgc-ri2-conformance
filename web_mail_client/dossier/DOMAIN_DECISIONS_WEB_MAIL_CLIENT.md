# DOMAIN_DECISIONS_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_DECISIONS_WEB_MAIL_CLIENT` · ledger `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 20e25280ea20c91b9ce02286276b338a26481d141f5620c242ed4e4725a5914b
  designer_said: DN-1: confirmed in the package, from the CR Q1.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: dad5561c135623147e543e9f22bc472a34e979f7be8cbf2b0127bdd1c980485b
  designer_said: DN-2: confirmed in the package, from the CR Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q11.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 01ef66ba7036de889bde81b49f4c86f408062adc351ed38c07e20d260c97d654
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 94bc737b338c71f26552f229aa41074e4d9cb95710a1d439d4781a0c7e1c1ff1
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: cb0c424efdb01b56b94868cafcb4e6ad44bdd7f2d210341160b01f755b3c76c6
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 95b08f15c61f9a9416ffaeee6a458527218575a49904723629bfb732116bdb03
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 8be5e1f875122310cdee1a26de812a715e684566e2ac3e9e20a2c9b3be1574c2
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 210f6731ddcb0e5a830d3914062de01e56d418f24b0ada45e1302324547d5119
  designer_said: DN-6: confirmed in the package, from the CR Q6.2, Q6.4, Q4.1, Q3.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 6d3e54a437d0b32d038e208fea4453e6a1e4c41cdd38f32bd4c30fa80186cf49
  designer_said: DN-6: confirmed in the package, from the CR Q6.2, Q6.4, Q4.1, Q3.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 2eb5c5af8377438f8e2a5e09a2937e1132c7a5c75f15ca966c01eb5dc43ed1cc
  designer_said: DN-6 (decision): confirmed in the package, from the CR Q6.2, Q6.4, Q4.1, Q3.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: c9ec73aed8827baadb243c6f75aace624e0d17a8af1f5234be03a18e6d5ce9a8
  designer_said: DN-3: confirmed in the package, from the CR header, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: 6af37f8b17fd8969dde1b10677a69ce05f4b12cce4cd26f243c64cb802b028d3
  designer_said: DN-4: confirmed in the package, from the CR Q2.4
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
  answer_digest: 797649cc2394c9b415dbe45a44acb968dd23ea626a76101ff631e7c217b508f9
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q4.8, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 9f71965bc847d5c014fb090916c8d6210cc982dacfbe6921eded3465acf561b2
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q4.8, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 63e479d2e52eb8cabbb724ceff43f0b8e5337543a5aa157b0eb6d9a6e9e3e8a4
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 97adbd79fca06f6f3c57909ba88a27956986d67645b81b7a08b081e110d31ec2
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 00e48b23b910cbe5c58952de7beb43082905bfefb2ab964650a199f55bf2fa3a
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0a4bbc94511cdba9e7b978b9691c4eb15eb50bbfea520e5edb66b3a5279630ec
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: d95cb63d2b076fd4bb77ffd5d32f93fe4f4354f2e3656281c9f6ad2902205c79
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: f2db2110c57724e84f2090c84e184e6a39858b22eaecbee32e9348e1907a9f72
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 836a64c01d74460d09ebb2f4a91c5d6f44d7b66c2390aba9ccce91c229efebd1
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 3518b1593461b62f4321c70975945582ce85ba3591bffc28cbbb78552c85dcf7
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 84282cb8e54f9540ca2cea9ab726e733502ccad7af30eda5700094414f595b9c
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: e15d41a67a961d44a9dd21379dc3c45d31a51092f73f1dd127026f69249dc962
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
  designer_said: no block of the package feeds it: confirmed empty in the package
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
  answer_digest: 1b82dd5f0f38ab3fa98df372a113a037b12a94e55f917ab3e175c59f8247c7da
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: acbd038d7ed8e8942c018fa8d3ab49ebc052cfcefd677129d7a049bf59b34e3f
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 82698e9fab0b4c5c8be975748b957aba2e2039ad814da4fcfbaa78e09dda5c2c
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d98773e5cfd3ec81f3a1074066ca3bf71e73c1f34087f838473ad1dd95ede9c0
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 309865e3b0a2b3d4d3ea535ff30f7ea2075295f6bba580ecb66ced6eeef976a4
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision): confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 8fa5d4918df0eee8a1dbf4ee3a7b3b93d92ec5ddb5c66a12970cfa84abaaa9df
  designer_said: RU-1: confirmed in the package, from the CR Q4.5, Q4.9, Q4.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: e5e30ec4530bfe1ce284ae75bc6318b0d7feca04e7ce21c0a99d680571d6101b
  designer_said: RU-2: confirmed in the package, from the CR Q4.21, Q4.25
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: c1ef1145f13c0be7f50a1fce1936ec65524576df92cb89d73c24475118866c04
  designer_said: RU-3: confirmed in the package, from the CR Q4.33, Q4.38
  origin: designer_confirmed_translation
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: acced4fabdc7854189fdcc1a53be2515ee9ceafaaff04091c3befb1f9ab5ee38
  designer_said: RU-4: confirmed in the package, from the CR Q4.34, Q4.39
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 09e059c6f4adb13b5b757a37fc99e952fa8584b650374344f6eaa9b531a0a690
  designer_said: RU-5: confirmed in the package, from the CR Q4.48, Q4.54
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 215795f22cbe77674cdad08f2ce60783ce01c5dc9e495cc98d30b9d905cee660
  designer_said: RU-1 (decision), RU-2 (accepted default), RU-3 (accepted default), RU-4 (decision), RU-5 (decision): confirmed in the package, from the CR Q4.21, Q4.25; Q4.33, Q4.38; Q4.34, Q4.39; Q4.48, Q4.54; Q4.5, Q4.9, Q4.14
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
  answer_digest: 0f6d2c92edf518a43c571234816b5632cf65796b203a4eb6cc4141e09815531a
  designer_said: EV-1: confirmed in the package, from the CR Q7.10, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: e2525ab5878ed8df599431fa807ee3e5fe798d76b6a4950b023cfb7d19970676
  designer_said: EV-2: confirmed in the package, from the CR Q7.11, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: dd25a7d6b0bfcbcc3beda5772e1510289ff74234823f819fe3d2e21ff3e63070
  designer_said: EV-3: confirmed in the package, from the CR Q7.12, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 091a9902d6c65d3c86e2b5441e0f13af01ee7fe0e1aa92c1b885cf513e63c69d
  designer_said: EV-4: confirmed in the package, from the CR Q7.13, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: fe7a4f8c273555649f65deda9b821f45017ee42b4bc2f8f381d90ed83e2ef4bf
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision): confirmed in the package, from the CR Q7.10, Q11.3; Q7.11, Q11.3; Q7.12, Q11.3; Q7.13, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6483786485dbc4e1975c45c49ad0eab4bfee765a16787578fb987275abb1616e
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 379518102c9e4f1e2c4a8dd3e0badae0b1531151637e5e483fb761fd00a33cbf
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5d05e40d6f9cdc013921e7724dd97a661b47405c5992a62b1f7ac165ad4d67fa
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a99d6fe0ebb25a50c2d9ee7378f05619d861c7cdaa1cc3c89dfcb01487709ae3
  designer_said: RN-4: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0d3b2a772a35c7cc729949e4c966f6e9fb287545a79b88fb197e8d156c326f7d
  designer_said: RN-5: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e5944df17fc9f37cd76880d42ba79c73c85e389573662787c6cabc08e63743ab
  designer_said: RN-6: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9f0302352740453aed86a5b65daa5c51ce3e121167aad69d3d8c96d7931cbace
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 5e8c5e52d4811cab1624fb6e104ffda8ab14132dcceaeca69ef808b3132e94c3
  designer_said: RN-8: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f96fc5468b247ff4d67c511ecc301616714b32c22289f4070da1385fe0d4e105
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4551618dc5b72c08e12922ead5b3858afdebfcc9ba8b3de6428416df4d84d8a0
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e95718f6ad49908cde581ae5dde4dac90146c4aebb94b8c6a121ca707c442d87
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0715acd02b56affb92aece7ba992280096556c216ef7517901321445d669871e
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 04dc8d09a4a4e3e94bc11d9b71c1506bca12c91dfb521a83abfe043721f389f1
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ca67f73327d15b21df368e745a87b0323af319e682c189981d78f8b1cec314e3
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0bb993e9da3c7b2833d0c20ce3c5e98010f712c9f985bc018e4c269d21a29763
  designer_said: RN-15: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 60f111664f3f129c24fdddc82883a11f9d954c5114a6bf0f7c20afa0078b6547
  designer_said: RN-16: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 37db1c93a5795f32079ff0de061bbdb1729cd32a24ed015dd2413d927178fc7e
  designer_said: RN-17: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: efb64586ec508f6ee470f47eae11d7cb72a0d184ee19c0c60fa6483ba61712b8
  designer_said: RN-18: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 140d30c3f913481dc54dfa0ac751af8c21ec7becaf7dede911b146608a612fe2
  designer_said: RN-19: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 49307613ec0d4fde4f356e8065b5cc09b937c4528c581edea6aabf2bac0381f1
  designer_said: RN-20: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a5e6a53067b789b73448d3c179920c006f649c8238f5e19cda595be3e0fe6f40
  designer_said: RN-21: confirmed in the package, from the CR Q10.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c8d95a8b9fa68baaa390d75f57f67ad2dac9abf24ed5117854f5f46d43d3d6de
  designer_said: RN-22: confirmed in the package, from the CR Q10.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9f4246526d06a86e89f79b21f51e154e891348b6180812153854c199ee473b48
  designer_said: RN-23: confirmed in the package, from the CR Q10.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f77a1d2f718699d9bfe2081a2f7469f825f631c3b03bbec2b3b7c5ac7aa0a775
  designer_said: RN-24: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 71ac8de6462f3b11633fd4f972c3a31fa36f350219376aca7ca6aeffee44ef70
  designer_said: RN-25: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 471d279ac1fd77826605ee292055b3e4e373b2952ae3b3f36bdae7a25367dadc
  designer_said: RN-26: confirmed in the package, from the CR Q10.29
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 198763844eb60872870cdf798b17e0b1adf6f8620ea4029f5914c44752f3d69b
  designer_said: RN-27: confirmed in the package, from the CR Q10.31
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 00364f424a463951d751276f7cc763f1ffe6cbbcecbdf952fedcd3f2057fb055
  designer_said: RN-28: confirmed in the package, from the CR Q10.32
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c5fb7f5ef1617e9b91e78b1b713b381d2c21ee30fa0f2a201bae85cb0616e40b
  designer_said: RN-29: confirmed in the package, from the CR Q10.33
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 32e82e709260189756c3f560790641a07b813dc447eac5fba2e0bee2e0d273d1
  designer_said: RN-30: confirmed in the package, from the CR Q10.34
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 668289029b8c18b2048f104062bff3019ad3e6b0f50d87c3bf0c4354bd2b61f9
  designer_said: RN-31: confirmed in the package, from the CR Q10.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 11ef8ee285928a6f8f25b583bbdeab92c0bd631d46f80ef3aa4ec91f7b81bf7f
  designer_said: RN-32: confirmed in the package, from the CR Q10.36
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e5e11104a1595a2359ce043ef51865d894d91b9501fad9ca3b69a1dfcafd6d40
  designer_said: RN-33: confirmed in the package, from the CR Q10.37
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: a157d472976d2c8af6190269c198fa33ca4a00f635e3f9145428232e6c1fcc77
  designer_said: RN-34: confirmed in the package, from the CR Q10.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 85a37c4c964bc81a62d5e7ff73a762db222b646a10eefc5c1cc4be2631a6c4de
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision): confirmed in the package, from the CR Q10.10; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.2; Q10.20; Q10.21; Q10.22; Q10.23; Q10.24; Q10.25; Q10.26; Q10.27; Q10.28; Q10.29; Q10.3; Q10.31; Q10.32; Q10.33; Q10.34; Q10.35; Q10.36; Q10.37; Q10.38; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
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
  answer_digest: 76fc9b2cb407d823c8788a071f1f4a720aab188cb85b068c9971200985f8ff19
  designer_said: RQ-1: confirmed in the package, from the CR Q6.32, Q6.33, Q10.31, Q10.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: dec61d23d73834622ebdd118131c494c1472e7b598caebdedf12feba1b9a90d5
  designer_said: RQ-1: confirmed in the package, from the CR Q6.32, Q6.33, Q10.31, Q10.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: d56be5cab5cda27e53308caf97685a99055ce8f4210deb5934ecc7d820dab3bf
  designer_said: OS-1: confirmed in the package, from the CR Q4.6, Q4.9, Q4.10, Q4.11, Q4.12, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: f3e4db766b988ea11dd6e3a20843c422a3ee91d86e697b624e0dd0575f9c62f2
  designer_said: OS-2: confirmed in the package, from the CR Q4.22, Q4.25, Q4.26, Q4.27, Q4.28, Q5.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 01ae0249e16b6b9abb63bf0d96df244b035f1b000f054df176ffbb2c5b525ad6
  designer_said: OS-3: confirmed in the package, from the CR Q4.35, Q4.40, Q4.41, Q4.42, Q4.43
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 9771f281f063acde6b1685ca86bcbeb4cfa058442abe1f501a228fc3fc204159
  designer_said: OS-4: confirmed in the package, from the CR Q4.51, Q4.55, Q4.56, Q4.57
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 0
  answer_digest: 934efdfccb23eb5d2e261e09cbf047bd5e4d6e35dec698f4fac7cc81242b8224
  designer_said: OS-1 (decision), OS-2 (decision), OS-3 (decision), OS-4 (decision): confirmed in the package, from the CR Q4.22, Q4.25, Q4.26, Q4.27, Q4.28, Q5.3; Q4.35, Q4.40, Q4.41, Q4.42, Q4.43; Q4.51, Q4.55, Q4.56, Q4.57; Q4.6, Q4.9, Q4.10, Q4.11, Q4.12, Q5.1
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
  answer_digest: a9b1c70ab91f7e6179b064cd4093bcc7cb0defbfc9bfde15c2a3ddfb11843365
  designer_said: BD-1: confirmed in the package, from the CR Q4.6, Q6.1
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 25684725fa3c30f4a962e3b8a0c9a9be055accd318c5fd22b9e6e5ae77740022
  designer_said: BD-2: confirmed in the package, from the CR Q4.22, Q6.21
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 6d065a57a548ac5e6115e596833c6f4e254d84988201ddf3b72fd00548b1e556
  designer_said: BD-3: confirmed in the package, from the CR Q4.35, Q6.27
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 02a4840862483d9c03f3ea328cdb421ef4e9cfba6fec79c3cabf5ac5aadc87a3
  designer_said: BD-4: confirmed in the package, from the CR Q4.51, Q6.31
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 0
  answer_digest: 357cf44c0c99f174131cff2798bfff317490d95f49cfc8d9391754df937abd68
  designer_said: BD-1 (platform constraint), BD-2 (platform constraint), BD-3 (platform constraint), BD-4 (platform constraint): confirmed in the package, from the CR Q4.22, Q6.21; Q4.35, Q6.27; Q4.51, Q6.31; Q4.6, Q6.1
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6fd40236bcf20815fdfda798f0e1f8edf727c853866f9bbdd614f661bd9ff50b
  designer_said: TM-1: confirmed in the package, from the CR Q6.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e8436f38e8707d2aab276ce62481809dc85a83fc35d38587030c7118708a0ed2
  designer_said: TM-2: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b689101d67a315cb872426d7deb4790f4d4f4d9f967f2e97163bad9af44a213c
  designer_said: TM-3: confirmed in the package, from the CR Q6.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: becc479cd2def76cde6659d14409d11df8258f64f795453e07f5e9662bd423ba
  designer_said: TM-4: confirmed in the package, from the CR Q6.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 2cd519e9d7f6c62e4e107173a2d1630a55926b20817f217959cf43b35ae70d93
  designer_said: TM-5: confirmed in the package, from the CR Q6.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: e6b789c7baf78c19702abe07acf7c7300a29b2e691989afde8d7f2aecdd91783
  designer_said: TM-6: confirmed in the package, from the CR Q6.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 221a8a1bce7fee912538830ce9f881d2d648157803e7a9070b8d70cc1522f4f2
  designer_said: TM-7: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 486541bc82d2fe9273aba3c412c6d60d01bf130d5cd17e3d8308e051d7cc10e2
  designer_said: TM-8: confirmed in the package, from the CR Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: ec9b9293395b176b87b9320e8e126ba92b30766c268c139d98f544483375dfbe
  designer_said: TM-9: confirmed in the package, from the CR Q6.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 1bc341d2ce1387375d310717a2ebf4fa658f944d56c8af84bb73e8889ce531f7
  designer_said: TM-10: confirmed in the package, from the CR Q6.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 44449ba085d2f53c13de03de1073057ad2f654779abb0c349140d830dbc04d2f
  designer_said: TM-11: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6b625e768134a53b5ec6af07bbb6c9758597eea455032be718688d1c463ac4eb
  designer_said: TM-12: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8127ab9b429f96d9690b61684048253c9c85c4979cfa3a2827fb4ad9da10a4d2
  designer_said: TM-13: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 7b36cd1f6f1e32e307cf0f4c6ced13fd6712e057ec9e14c6dcf6996c4627da9d
  designer_said: TM-14: confirmed in the package, from the CR Q6.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 2c962f237e364e61471b2836b4a6f1296d4c91c7ae98ac763cf49303f8ef0a43
  designer_said: TM-15: confirmed in the package, from the CR Q6.36
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4a268624479ff3274648bac1868d1d3eb846a7ad5e26c8726c7a53b263c38bf9
  designer_said: TM-16: confirmed in the package, from the CR Q6.37
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: a31877362e8a67235302842c262a58d291b1dfd26284fc9b6cd6710503233fec
  designer_said: TM-17: confirmed in the package, from the CR Q6.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 3a0d286ab90706b70bb12c2dfb1bc441fa5ed95bb6937f368e28a35bc6a3612e
  designer_said: TM-18: confirmed in the package, from the CR Q6.39
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4055f8c4874cef372d048169faf18964ac7a2baf5c643c16d679788c4ec4dfa3
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision), TM-16 (decision), TM-17 (decision), TM-18 (decision): confirmed in the package, from the CR Q6.10; Q6.11; Q6.12; Q6.13; Q6.14; Q6.15; Q6.16; Q6.18; Q6.19; Q6.20; Q6.26; Q6.35; Q6.36; Q6.37; Q6.38; Q6.39; Q6.8; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 1
  answer_digest: 7b897ae17338319ddcfa0221787a7a562ac7961ad29979a97d6f1cbfee7c1d89
  designer_said: DN-2: confirmed in the package, from the CR CR_1:Q9.2, CR_1:Q9.3, CR_1:Q9.4, CR_1:Q11.1, CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 01ef66ba7036de889bde81b49f4c86f408062adc351ed38c07e20d260c97d654
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 94bc737b338c71f26552f229aa41074e4d9cb95710a1d439d4781a0c7e1c1ff1
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: cb0c424efdb01b56b94868cafcb4e6ad44bdd7f2d210341160b01f755b3c76c6
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 95b08f15c61f9a9416ffaeee6a458527218575a49904723629bfb732116bdb03
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: bc2aa942d39fc1a9b31463c83875c671cda0b08528be9c8ec4f9d03d0861e4cb
  designer_said: WF-5: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 1
  answer_digest: 74ca8d4a6cd3ced5643b6ea9a0172cc1543c4721d3c0d4bcfc8af61b7940f29b
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5; Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 1
  answer_digest: 557be5bb27f84d03ac910faf6577730d0410cc6c920023ff0698bbc1adc0d45f
  designer_said: DN-4: confirmed in the package, from the CR CR_1:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 797649cc2394c9b415dbe45a44acb968dd23ea626a76101ff631e7c217b508f9
  designer_said: AC-1: confirmed in the package, from the CR Q3.1, Q4.8, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: ad1272c258e9897a94ccb8b62de668f3c50a8c48547ef403ebdba15c1159c74a
  designer_said: AC-2: confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 1
  answer_digest: 488ebd616e57d53cd6fdb5fd8cd33d156d86ceeb882a477802819d47788034e4
  designer_said: AC-1 (decision), AC-2 (decision): confirmed in the package, from the CR CR_1:Q3.1, CR_1:Q3.2, CR_1:Q8.4; Q3.1, Q4.8, Q5.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 63e479d2e52eb8cabbb724ceff43f0b8e5337543a5aa157b0eb6d9a6e9e3e8a4
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 97adbd79fca06f6f3c57909ba88a27956986d67645b81b7a08b081e110d31ec2
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 00e48b23b910cbe5c58952de7beb43082905bfefb2ab964650a199f55bf2fa3a
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 0a4bbc94511cdba9e7b978b9691c4eb15eb50bbfea520e5edb66b3a5279630ec
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: a3588703410297a90fed606bba7b893c15b575cc4a4266c60b4b2afb5c48dfaf
  designer_said: WF-5: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 1
  answer_digest: 09edf0860fd3c447aae7035723974c552aa393e42a6c4eec4f8ab3cb885f764f
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5; Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: f2db2110c57724e84f2090c84e184e6a39858b22eaecbee32e9348e1907a9f72
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 836a64c01d74460d09ebb2f4a91c5d6f44d7b66c2390aba9ccce91c229efebd1
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 3518b1593461b62f4321c70975945582ce85ba3591bffc28cbbb78552c85dcf7
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 84282cb8e54f9540ca2cea9ab726e733502ccad7af30eda5700094414f595b9c
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 517d75c9ed1c05fef0dfe1f3a9f76897ab4ff5d4dee490500d28e1fbe97ef54a
  designer_said: WF-5: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 1
  answer_digest: 967a81cc75ccc68b51fa1dc40f452cc677de06ee34b94d636a9ae7ffbf30501f
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5; Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: b2222c74c3a66c00fe8331597ee8d13b6c7d4ba258cc0422555f625382ead116
  designer_said: DN-8: confirmed in the package, from the CR CR_1:Q2.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 1
  answer_digest: 5e041cbea887026045e34f9e4d92a56e2ccde5cb5c9a18d256b61891f77a8008
  designer_said: DN-8: confirmed in the package, from the CR CR_1:Q2.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 1b82dd5f0f38ab3fa98df372a113a037b12a94e55f917ab3e175c59f8247c7da
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: acbd038d7ed8e8942c018fa8d3ab49ebc052cfcefd677129d7a049bf59b34e3f
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 82698e9fab0b4c5c8be975748b957aba2e2039ad814da4fcfbaa78e09dda5c2c
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: d98773e5cfd3ec81f3a1074066ca3bf71e73c1f34087f838473ad1dd95ede9c0
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: b7b31c82f66cf3aad2856daa0f75910ebb9cb5bbea3de8bfef17e14fd3f6e7d6
  designer_said: WF-5: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 1
  answer_digest: 27752abec476329705e6d01e3c395fdda14957e7f71f84a90add4f6aef1e69e2
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.2, CR_1:Q4.3, CR_1:Q4.4, CR_1:Q4.5, CR_1:Q4.6, CR_1:Q4.8, CR_1:Q4.10, CR_1:Q4.11, CR_1:Q8.1, CR_1:Q8.2, CR_1:Q8.3, CR_1:Q9.5; Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 0f6d2c92edf518a43c571234816b5632cf65796b203a4eb6cc4141e09815531a
  designer_said: EV-1: confirmed in the package, from the CR Q7.10, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: e2525ab5878ed8df599431fa807ee3e5fe798d76b6a4950b023cfb7d19970676
  designer_said: EV-2: confirmed in the package, from the CR Q7.11, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: dd25a7d6b0bfcbcc3beda5772e1510289ff74234823f819fe3d2e21ff3e63070
  designer_said: EV-3: confirmed in the package, from the CR Q7.12, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 091a9902d6c65d3c86e2b5441e0f13af01ee7fe0e1aa92c1b885cf513e63c69d
  designer_said: EV-4: confirmed in the package, from the CR Q7.13, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: f725ae61ec962cd703147c2ba8ad5b0687733a5b89ef4f9fbfed704fa623b671
  designer_said: EV-5: confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 1
  answer_digest: 36d21030d02a4cb333c3d6ab929cea69ae10a6e7acb6880eec5160dbdf5569ad
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision): confirmed in the package, from the CR CR_1:Q7.1, CR_1:Q8.2; Q7.10, Q11.3; Q7.11, Q11.3; Q7.12, Q11.3; Q7.13, Q11.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 6483786485dbc4e1975c45c49ad0eab4bfee765a16787578fb987275abb1616e
  designer_said: RN-1: confirmed in the package, from the CR Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 379518102c9e4f1e2c4a8dd3e0badae0b1531151637e5e483fb761fd00a33cbf
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5d05e40d6f9cdc013921e7724dd97a661b47405c5992a62b1f7ac165ad4d67fa
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a99d6fe0ebb25a50c2d9ee7378f05619d861c7cdaa1cc3c89dfcb01487709ae3
  designer_said: RN-4: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0d3b2a772a35c7cc729949e4c966f6e9fb287545a79b88fb197e8d156c326f7d
  designer_said: RN-5: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e5944df17fc9f37cd76880d42ba79c73c85e389573662787c6cabc08e63743ab
  designer_said: RN-6: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9f0302352740453aed86a5b65daa5c51ce3e121167aad69d3d8c96d7931cbace
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 5e8c5e52d4811cab1624fb6e104ffda8ab14132dcceaeca69ef808b3132e94c3
  designer_said: RN-8: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f96fc5468b247ff4d67c511ecc301616714b32c22289f4070da1385fe0d4e105
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 4551618dc5b72c08e12922ead5b3858afdebfcc9ba8b3de6428416df4d84d8a0
  designer_said: RN-10: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e95718f6ad49908cde581ae5dde4dac90146c4aebb94b8c6a121ca707c442d87
  designer_said: RN-11: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0715acd02b56affb92aece7ba992280096556c216ef7517901321445d669871e
  designer_said: RN-12: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 04dc8d09a4a4e3e94bc11d9b71c1506bca12c91dfb521a83abfe043721f389f1
  designer_said: RN-13: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: ca67f73327d15b21df368e745a87b0323af319e682c189981d78f8b1cec314e3
  designer_said: RN-14: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 0bb993e9da3c7b2833d0c20ce3c5e98010f712c9f985bc018e4c269d21a29763
  designer_said: RN-15: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 60f111664f3f129c24fdddc82883a11f9d954c5114a6bf0f7c20afa0078b6547
  designer_said: RN-16: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 37db1c93a5795f32079ff0de061bbdb1729cd32a24ed015dd2413d927178fc7e
  designer_said: RN-17: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: efb64586ec508f6ee470f47eae11d7cb72a0d184ee19c0c60fa6483ba61712b8
  designer_said: RN-18: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 140d30c3f913481dc54dfa0ac751af8c21ec7becaf7dede911b146608a612fe2
  designer_said: RN-19: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 49307613ec0d4fde4f356e8065b5cc09b937c4528c581edea6aabf2bac0381f1
  designer_said: RN-20: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a5e6a53067b789b73448d3c179920c006f649c8238f5e19cda595be3e0fe6f40
  designer_said: RN-21: confirmed in the package, from the CR Q10.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c8d95a8b9fa68baaa390d75f57f67ad2dac9abf24ed5117854f5f46d43d3d6de
  designer_said: RN-22: confirmed in the package, from the CR Q10.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9f4246526d06a86e89f79b21f51e154e891348b6180812153854c199ee473b48
  designer_said: RN-23: confirmed in the package, from the CR Q10.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f77a1d2f718699d9bfe2081a2f7469f825f631c3b03bbec2b3b7c5ac7aa0a775
  designer_said: RN-24: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 71ac8de6462f3b11633fd4f972c3a31fa36f350219376aca7ca6aeffee44ef70
  designer_said: RN-25: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 471d279ac1fd77826605ee292055b3e4e373b2952ae3b3f36bdae7a25367dadc
  designer_said: RN-26: confirmed in the package, from the CR Q10.29
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 198763844eb60872870cdf798b17e0b1adf6f8620ea4029f5914c44752f3d69b
  designer_said: RN-27: confirmed in the package, from the CR Q10.31
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 00364f424a463951d751276f7cc763f1ffe6cbbcecbdf952fedcd3f2057fb055
  designer_said: RN-28: confirmed in the package, from the CR Q10.32
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: c5fb7f5ef1617e9b91e78b1b713b381d2c21ee30fa0f2a201bae85cb0616e40b
  designer_said: RN-29: confirmed in the package, from the CR Q10.33
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 32e82e709260189756c3f560790641a07b813dc447eac5fba2e0bee2e0d273d1
  designer_said: RN-30: confirmed in the package, from the CR Q10.34
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 668289029b8c18b2048f104062bff3019ad3e6b0f50d87c3bf0c4354bd2b61f9
  designer_said: RN-31: confirmed in the package, from the CR Q10.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 11ef8ee285928a6f8f25b583bbdeab92c0bd631d46f80ef3aa4ec91f7b81bf7f
  designer_said: RN-32: confirmed in the package, from the CR Q10.36
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: e5e11104a1595a2359ce043ef51865d894d91b9501fad9ca3b69a1dfcafd6d40
  designer_said: RN-33: confirmed in the package, from the CR Q10.37
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: a157d472976d2c8af6190269c198fa33ca4a00f635e3f9145428232e6c1fcc77
  designer_said: RN-34: confirmed in the package, from the CR Q10.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 35bec112dc41ef3768bfb153bfcacc10a0e22db1e0a94ad23eebb82d8152035f
  designer_said: RN-35: confirmed in the package, from the CR CR_1:Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: f976bd4397820790ce47478584b8525c59c377630f73204c58ea48833419dd9a
  designer_said: RN-36: confirmed in the package, from the CR CR_1:Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 1
  answer_digest: 9a32eb009f94e3ea85f1362295fb0aecc8b24fb2a3320a615c3026bcf67d6a3e
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision), RN-35 (decision), RN-36 (decision): confirmed in the package, from the CR CR_1:Q10.2; CR_1:Q10.3; Q10.10; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.2; Q10.20; Q10.21; Q10.22; Q10.23; Q10.24; Q10.25; Q10.26; Q10.27; Q10.28; Q10.29; Q10.3; Q10.31; Q10.32; Q10.33; Q10.34; Q10.35; Q10.36; Q10.37; Q10.38; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: c6be0341e720fdade1d9e029acc8fa1115816760ab51be344c2fb3526ea748f8
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 1
  answer_digest: bf8924a5417c01dce4f1842b56d8d348cb2580ec3707f9b09ba9f40e9de20a6f
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: d56be5cab5cda27e53308caf97685a99055ce8f4210deb5934ecc7d820dab3bf
  designer_said: OS-1: confirmed in the package, from the CR Q4.6, Q4.9, Q4.10, Q4.11, Q4.12, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: f3e4db766b988ea11dd6e3a20843c422a3ee91d86e697b624e0dd0575f9c62f2
  designer_said: OS-2: confirmed in the package, from the CR Q4.22, Q4.25, Q4.26, Q4.27, Q4.28, Q5.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: 01ae0249e16b6b9abb63bf0d96df244b035f1b000f054df176ffbb2c5b525ad6
  designer_said: OS-3: confirmed in the package, from the CR Q4.35, Q4.40, Q4.41, Q4.42, Q4.43
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: 9771f281f063acde6b1685ca86bcbeb4cfa058442abe1f501a228fc3fc204159
  designer_said: OS-4: confirmed in the package, from the CR Q4.51, Q4.55, Q4.56, Q4.57
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: 8ba1b24fe797ca45b5b2d2efe5b0e84260224304106011e5c17a76db189a4b2a
  designer_said: OS-5: confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-6
  cr: 1
  answer_digest: e46bfea10208c32a300b4aed28bfb5a7a0412a02ea9390dd82d0e2f17a212e3d
  designer_said: OS-1 (decision), OS-2 (decision), OS-3 (decision), OS-4 (decision), OS-5 (decision): confirmed in the package, from the CR CR_1:Q4.3, CR_1:Q4.5; Q4.22, Q4.25, Q4.26, Q4.27, Q4.28, Q5.3; Q4.35, Q4.40, Q4.41, Q4.42, Q4.43; Q4.51, Q4.55, Q4.56, Q4.57; Q4.6, Q4.9, Q4.10, Q4.11, Q4.12, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 60863d52f6b24398c75f856d5c609b6fad40ee0be739ea08970b0cfe8d715501
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.6, CR_1:Q3.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 1
  answer_digest: 03e95da155ca7f9b5ce5576753246828625cbe3271ba569d0aed8a73b39ea2ac
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.6, CR_1:Q3.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: a9b1c70ab91f7e6179b064cd4093bcc7cb0defbfc9bfde15c2a3ddfb11843365
  designer_said: BD-1: confirmed in the package, from the CR Q4.6, Q6.1
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: 25684725fa3c30f4a962e3b8a0c9a9be055accd318c5fd22b9e6e5ae77740022
  designer_said: BD-2: confirmed in the package, from the CR Q4.22, Q6.21
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: 6d065a57a548ac5e6115e596833c6f4e254d84988201ddf3b72fd00548b1e556
  designer_said: BD-3: confirmed in the package, from the CR Q4.35, Q6.27
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: 02a4840862483d9c03f3ea328cdb421ef4e9cfba6fec79c3cabf5ac5aadc87a3
  designer_said: BD-4: confirmed in the package, from the CR Q4.51, Q6.31
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: 0909571d3935838efb7b4d6192526a74cd99f78ba9566c8a90003aa334401836
  designer_said: BD-5: confirmed in the package, from the CR CR_1:Q4.3
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: M-1
  cr: 1
  answer_digest: 0fe0c44af78167fa030caa09c2341765b310ae52910950714a42f7397c23afc4
  designer_said: BD-1 (platform constraint), BD-2 (platform constraint), BD-3 (platform constraint), BD-4 (platform constraint), BD-5 (platform constraint): confirmed in the package, from the CR CR_1:Q4.3; Q4.22, Q6.21; Q4.35, Q6.27; Q4.51, Q6.31; Q4.6, Q6.1
  origin: pgc_constraint
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 6fd40236bcf20815fdfda798f0e1f8edf727c853866f9bbdd614f661bd9ff50b
  designer_said: TM-1: confirmed in the package, from the CR Q6.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: e8436f38e8707d2aab276ce62481809dc85a83fc35d38587030c7118708a0ed2
  designer_said: TM-2: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: b689101d67a315cb872426d7deb4790f4d4f4d9f967f2e97163bad9af44a213c
  designer_said: TM-3: confirmed in the package, from the CR Q6.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: becc479cd2def76cde6659d14409d11df8258f64f795453e07f5e9662bd423ba
  designer_said: TM-4: confirmed in the package, from the CR Q6.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 2cd519e9d7f6c62e4e107173a2d1630a55926b20817f217959cf43b35ae70d93
  designer_said: TM-5: confirmed in the package, from the CR Q6.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: e6b789c7baf78c19702abe07acf7c7300a29b2e691989afde8d7f2aecdd91783
  designer_said: TM-6: confirmed in the package, from the CR Q6.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 221a8a1bce7fee912538830ce9f881d2d648157803e7a9070b8d70cc1522f4f2
  designer_said: TM-7: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 486541bc82d2fe9273aba3c412c6d60d01bf130d5cd17e3d8308e051d7cc10e2
  designer_said: TM-8: confirmed in the package, from the CR Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: ec9b9293395b176b87b9320e8e126ba92b30766c268c139d98f544483375dfbe
  designer_said: TM-9: confirmed in the package, from the CR Q6.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 1bc341d2ce1387375d310717a2ebf4fa658f944d56c8af84bb73e8889ce531f7
  designer_said: TM-10: confirmed in the package, from the CR Q6.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 44449ba085d2f53c13de03de1073057ad2f654779abb0c349140d830dbc04d2f
  designer_said: TM-11: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 6b625e768134a53b5ec6af07bbb6c9758597eea455032be718688d1c463ac4eb
  designer_said: TM-12: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 8127ab9b429f96d9690b61684048253c9c85c4979cfa3a2827fb4ad9da10a4d2
  designer_said: TM-13: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 7b36cd1f6f1e32e307cf0f4c6ced13fd6712e057ec9e14c6dcf6996c4627da9d
  designer_said: TM-14: confirmed in the package, from the CR Q6.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 2c962f237e364e61471b2836b4a6f1296d4c91c7ae98ac763cf49303f8ef0a43
  designer_said: TM-15: confirmed in the package, from the CR Q6.36
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 4a268624479ff3274648bac1868d1d3eb846a7ad5e26c8726c7a53b263c38bf9
  designer_said: TM-16: confirmed in the package, from the CR Q6.37
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: a31877362e8a67235302842c262a58d291b1dfd26284fc9b6cd6710503233fec
  designer_said: TM-17: confirmed in the package, from the CR Q6.38
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 3a0d286ab90706b70bb12c2dfb1bc441fa5ed95bb6937f368e28a35bc6a3612e
  designer_said: TM-18: confirmed in the package, from the CR Q6.39
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: c42300bd779598d439dd255cfba5dd8311b1f1270f16eca83df72b089244b6ea
  designer_said: TM-19: confirmed in the package, from the CR CR_1:Q6.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: e4addec151eee0facf8f00092a023fde019c2e80e9547e75b0f25ea6e4766174
  designer_said: TM-20: confirmed in the package, from the CR CR_1:Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 1
  answer_digest: 4a30a4f0a4d1f1c97bd56401c90b1f7520a0fcd26dc221fa3919ba2637df9bfb
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision), TM-16 (decision), TM-17 (decision), TM-18 (decision), TM-19 (decision), TM-20 (decision): confirmed in the package, from the CR CR_1:Q6.4; CR_1:Q6.5; Q6.10; Q6.11; Q6.12; Q6.13; Q6.14; Q6.15; Q6.16; Q6.18; Q6.19; Q6.20; Q6.26; Q6.35; Q6.36; Q6.37; Q6.38; Q6.39; Q6.8; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 1b82dd5f0f38ab3fa98df372a113a037b12a94e55f917ab3e175c59f8247c7da
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: acbd038d7ed8e8942c018fa8d3ab49ebc052cfcefd677129d7a049bf59b34e3f
  designer_said: WF-2: confirmed in the package, from the CR Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 82698e9fab0b4c5c8be975748b957aba2e2039ad814da4fcfbaa78e09dda5c2c
  designer_said: WF-3: confirmed in the package, from the CR Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: d98773e5cfd3ec81f3a1074066ca3bf71e73c1f34087f838473ad1dd95ede9c0
  designer_said: WF-4: confirmed in the package, from the CR Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 56429c7bcd17401225f7f70604e00f7ef075b48cab489e9c6f3d83a54e0f1487
  designer_said: WF-5: confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 2
  answer_digest: 69e4b9304f8f4d411cca993fe3b55fedfdfc0f6239f12b11a86c38267c84e3a8
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision): confirmed in the package, from the CR CR_2:Q4.1, CR_2:Q4.2, CR_2:Q4.3; Q3.4, Q4.18, Q4.19, Q4.20, Q4.22, Q4.23, Q4.24, Q4.25, Q4.26, Q4.27, Q4.28, Q4.29, Q5.3, Q7.7, Q8.6, Q8.7, Q8.10; Q3.5, Q4.30, Q4.31, Q4.32, Q4.35, Q4.36, Q4.37, Q4.38, Q4.39, Q4.40, Q4.41, Q4.42, Q4.43, Q4.44, Q5.4, Q7.8, Q8.11, Q8.12, Q8.15; Q3.6, Q4.45, Q4.46, Q4.47, Q4.49, Q4.50, Q4.51, Q4.52, Q4.53, Q4.54, Q4.55, Q4.56, Q4.57, Q4.58, Q5.5, Q7.9, Q8.16, Q8.17, Q8.20; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.13, Q7.1, Q8.1, Q8.2, Q8.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 3
  answer_digest: 2b1eafb07acdba3bd6fba0be2993b3783975e074e01b2e05d5dc1179e68d8f5a
  designer_said: DN-2: confirmed in the package, from the CR CR_3:Q9.1, CR_3:Q9.2, CR_3:Q9.3, CR_3:Q9.4, CR_3:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: c66587d715c08ed6b6cabf83421f05e71b835d03ca7ee4430368ee4196c360cd
  designer_said: DN-8: confirmed in the package, from the CR CR_3:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: B-8
  cr: 3
  answer_digest: b1c88c7b3f39b49b7e72e1d7384bc22fa7fc3b02cc0059e62cc80731d7b8868d
  designer_said: DN-8: confirmed in the package, from the CR CR_3:Q2.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: c6be0341e720fdade1d9e029acc8fa1115816760ab51be344c2fb3526ea748f8
  designer_said: LS-1: confirmed in the package, from the CR CR_1:Q4.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: fa71ecec07e80d39b69fd9ffe6cd68fa6457649df846780fdf4e6caeb8e0fb14
  designer_said: LS-2: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 3
  answer_digest: caeb6feed476f6f256a9fa598c059bfa235af53953fecd6064714f4693253979
  designer_said: LS-1 (decision), LS-2 (decision): confirmed in the package, from the CR CR_1:Q4.1; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q4.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 60863d52f6b24398c75f856d5c609b6fad40ee0be739ea08970b0cfe8d715501
  designer_said: SV-1: confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.6, CR_1:Q3.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: fd8b668d578a5faa4efcc26ce8faa0759c7e7cd6c8301e636bafdf1fdbfe1fe7
  designer_said: SV-2: confirmed in the package, from the CR CR_3:Q4.1, CR_3:Q4.2, CR_3:Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-7
  cr: 3
  answer_digest: 3827299a28785a95d501aa7dd2b4ca7c2390be46a3bfd51507ea18d2958c70a5
  designer_said: SV-1 (decision), SV-2 (decision): confirmed in the package, from the CR CR_1:Q4.1, CR_1:Q4.6, CR_1:Q3.2; CR_3:Q4.1, CR_3:Q4.2, CR_3:Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: carried
  worker: change_request/package_to_ledger.py
```
