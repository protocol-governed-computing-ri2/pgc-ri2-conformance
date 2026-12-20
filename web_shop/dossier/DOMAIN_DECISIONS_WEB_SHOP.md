# DOMAIN_DECISIONS_WEB_SHOP

identity: `web_shop::DOMAIN_DECISIONS_WEB_SHOP` · ledger `web_shop::DOMAIN_LEDGER_WEB_SHOP`

Each entry records one answer item of the projected ledger. `change_request/package_to_ledger.py` writes
it from the accepted specification package. `designer_said` names the package blocks and the
CR answers they trace to.

```yaml
- question: P-1
  cr: 0
  answer_digest: 2938997ac73b3644b266134e81db67ebccf429aef0d521c82add850b367e046b
  designer_said: DN-1: confirmed in the package, from the CR Q1.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-2
  cr: 0
  answer_digest: ab17bb3a94050ed9d9c393265e5d2bafc6c989dd807a42404e9ff7382627b902
  designer_said: DN-2: confirmed in the package, from the CR Q2.1, Q2.2, Q2.3, Q2.5, Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.7, Q9.8, Q11.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 4239396fc60450149a20fb742c296613bc2603325d0b6a0b95de5fb5123c1324
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7956209832983e8014b2e2237a9ea3ed395a926967c1a65464d42772e7a756c0
  designer_said: WF-2: confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d63e65d99ab72876836a2689534231347091c9724143f13098382df884447e55
  designer_said: WF-3: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: ad1d354149f477e801048448f0f3dd0afb2283a5b66e10adbb240b5b294c3eb5
  designer_said: WF-4: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: d6a5ba24b74cf00572cada1d77ee95bfa19c5de7d5cea3b8f1222d55117ef85b
  designer_said: WF-5: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: b4179d1f1744db8c9e06e70f5b3b0ca30f6ef13e26f83b46cf5efe3e8c6feb5b
  designer_said: WF-6: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 6abb90f39f7862bd282fae81fc8986d3eb40b02f6acf97134c0a3aa1b6e5d648
  designer_said: WF-7: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 402cddb53b908e3ac299bbf29e41149f5484135d0da1eae11eff0b1f57f7b973
  designer_said: WF-8: confirmed in the package, from the CR Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 95c8347fdb3a509a36ea5ff0ba3a5e15586311c33cbde852567875bcdadfad09
  designer_said: WF-9: confirmed in the package, from the CR Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-3
  cr: 0
  answer_digest: 7711c0d6fb5310b4bcf7a15e2b9b1ae01536f4ffe77a99d34273a996f41aab81
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1; Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1; Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1; Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 210f6731ddcb0e5a830d3914062de01e56d418f24b0ada45e1302324547d5119
  designer_said: DN-9: confirmed in the package, from the CR Q6.4, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-4
  cr: 0
  answer_digest: 389e22122c6d7465b06a9d80a9f88b6d54909d153438684e8bc5147442e7cb4a
  designer_said: DN-9: confirmed in the package, from the CR Q6.4, Q3.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 9b7e26e950a9ddaaf5b45683469801dd83ef009460efe61a008531ac475e377b
  designer_said: DN-10: confirmed in the package, from the CR Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: P-5
  cr: 0
  answer_digest: 572e896a7e281a50f559efa02d56715b51199373dae661d633b198fb9fbb779e
  designer_said: DN-10: confirmed in the package, from the CR Q6.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-1
  cr: 0
  answer_digest: 2aaf761285a47a51102a5fa64f686964eef4c91a782478ceada7ec866d308e8c
  designer_said: DN-3: confirmed in the package, from the CR header
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-2
  cr: 0
  answer_digest: b63edc85b832190accd83c29ebbb8aed5fcfccbfc58377a41f24ae4116a5dc9d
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
  answer_digest: b1f7c4459691e028d468ac2f55513ff8e242d71a50621a507b00fecd5f1718e2
  designer_said: AC-1: confirmed in the package, from the CR Q3.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: 8a66b4d812ed8cc24a2ab7db3e84770ec0696e819158f0249e891bdb17a2ca23
  designer_said: AC-2: confirmed in the package, from the CR Q3.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: a1c94fc9db79f78179e826fc97c3dc2d00f0d3625c167264ba2e6520653d354f
  designer_said: AC-3: confirmed in the package, from the CR Q3.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-4
  cr: 0
  answer_digest: ebf054efb37d3b31da683a1a48316cfaae6ec549cf207025c74b40783e1b883a
  designer_said: AC-1 (decision), AC-2 (decision), AC-3 (decision): confirmed in the package, from the CR Q3.1; Q3.2; Q3.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: c37e191cd6e75da5fec6342079ad06883b531c33fb74019539e28928bb417f75
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 0abbdef3f4e768272b48991a8310651eb82ca8188ef46befa6330b6dd4561567
  designer_said: WF-2: confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7b08a8196f0ac6e3965c7872b9d2ec398ffc05adc45afd78d212ac82f8f774c1
  designer_said: WF-3: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 6a9f239120478f8c429c73343689dd351eec68b2d3244d500bb3ac3c696f62f4
  designer_said: WF-4: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: fa5827e8964de5e78949890096a3f9ac22db7b12c85927c38c95279f083aa213
  designer_said: WF-5: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 82bceb66285c29567f6e994cc0d419cd351d6d6ed24993e5a07726c0a3af59ad
  designer_said: WF-6: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7e11098745da65e0f60bcf77948102c20dc725afe9ade51edfa35bbc991480ec
  designer_said: WF-7: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: ead1fe406b47bbbfc298f9534a861f0efec81b569b085d4fa40702a9d98493a9
  designer_said: WF-8: confirmed in the package, from the CR Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 57a3c9a2789304df4fbf4faa4321bb9c277ccddaecaded4712b1379ce8c87121
  designer_said: WF-9: confirmed in the package, from the CR Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-5
  cr: 0
  answer_digest: 7cb8a9e476dd4098a2404c2e1e6f00ae572a52c25fb898f91e62c433381af3a9
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1; Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1; Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1; Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 96041112e1a4cf533feaf3fc3b91019e076d227e519f2488b5c3170828130e99
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 5b13336810600a83c3229884c50fa95ad0d45f4035087b27ee56155966498d89
  designer_said: WF-2: confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 9c49a04a0c8c74aacdcf964abec944e2da3426b74a47c4c68b49a50d35ddedd3
  designer_said: WF-3: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 67e726b3b1d118d111a3878edf7cd6b348f02cf68f760a4aa5887a5b726cb200
  designer_said: WF-4: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 32ef5b8ebe156a20f4f8d18c3842843b1aacd8ab43eb6971be50f70b08c7c81f
  designer_said: WF-5: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8c5828de5c03b0ee58df4b2f50045ce09d5c4cfd58ea0b6c7a50b3a111edaf1b
  designer_said: WF-6: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 946fe6c561f1958799f553f09688dd772ce3a16a40f1f975541a4947b095e456
  designer_said: WF-7: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 1555999dfe432d0e8b09eb645ad675ab7e5d149e98d146acb2db713411799384
  designer_said: WF-8: confirmed in the package, from the CR Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 8cec9727be30c3c1471aa2a222788e4c94506b484e486c9f661eb54ba9356422
  designer_said: WF-9: confirmed in the package, from the CR Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-6
  cr: 0
  answer_digest: 71d15f15031182061cc3241f1c56149972740b5899e8b3a3c846160726ca1f44
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1; Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1; Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1; Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: cb3b528afba9596d24c249b1afe52377889c1cb9551a1646ee988bf64fd0736c
  designer_said: SD-1: confirmed in the package, from the CR Q6.1, Q6.2, Q6.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: B-7
  cr: 0
  answer_digest: 378d7346b625447558882c2e1d4d67f4089ff11f21453205e3d58c05eaf4d014
  designer_said: SD-1: confirmed in the package, from the CR Q6.1, Q6.2, Q6.21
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
  designer_said: WF-1: confirmed in the package, from the CR Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: d97f20adc624364078767d6205697d7ec6bef9a96bc7161a7bed03c1a41dbfdb
  designer_said: WF-2: confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: be1d3e59fcb3b91164bc7e39e9ee897e4a215de6350e44d74ef832b025b374da
  designer_said: WF-3: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 4497e09c7e879dc413c7a236e08a3daf3cd9431b9e9ab5506003b5be554d99e4
  designer_said: WF-4: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0167e3fe29a6e7c7ce33f494ebd1bb4652b1393fc4665e751288ba0fbcbc7188
  designer_said: WF-5: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 818d79dce3441ef780c56a37d3cecb9b4783a50dad2309d5438390c3d5ee9dc5
  designer_said: WF-6: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 0e0d3ad3305c75a92e8a955f5640b2dd7e38347300707ebb128c5c3f321820b6
  designer_said: WF-7: confirmed in the package, from the CR Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 89cbd05dea9da26b96df759d3009abaf757ee7222e147b11d7d43d2c091773ff
  designer_said: WF-8: confirmed in the package, from the CR Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 7c41305ffee90be4af22b1228c1a7937cb66ed59247b946c5042997ea3043017
  designer_said: WF-9: confirmed in the package, from the CR Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-1
  cr: 0
  answer_digest: 110086f6cc6f2c02a057dabf7f9ca967163a6a650fd8cf572d986bbec20e230a
  designer_said: WF-1 (decision), WF-2 (decision), WF-3 (decision), WF-4 (decision), WF-5 (decision), WF-6 (decision), WF-7 (decision), WF-8 (decision), WF-9 (decision): confirmed in the package, from the CR Q4.1, Q4.10, Q4.11, Q4.12, Q4.5, Q4.13, Q4.14, Q4.15, Q4.16, Q8.1; Q4.1, Q4.17, Q4.18, Q4.38, Q4.39, Q4.5, Q4.19, Q4.20, Q4.21, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.23, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.22, Q4.28, Q7.4, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.24, Q4.25, Q8.1; Q4.1, Q4.17, Q4.18, Q4.5, Q4.19, Q4.26, Q4.27, Q7.3, Q8.1; Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q8.1; Q4.1, Q4.29, Q4.18, Q4.5, Q4.19, Q4.30, Q8.1; Q4.1, Q4.33, Q4.34, Q4.5, Q4.35, Q4.36, Q4.37, Q8.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 45b9b3ed90a4f3b4d0a363250b2cb8e5fb4a383736229ba8c9cffce1abfcf4a9
  designer_said: RU-1: confirmed in the package, from the CR Q4.3, Q4.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 561117530185b6ac3bc755b7f6a8917fad40f76fdcb8c574f88c954a145b2094
  designer_said: RU-2: confirmed in the package, from the CR Q4.4, Q4.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: 532ecb655cc77376030df4bcb17d10f3410bb4c43fe4910e80e0839db74936e4
  designer_said: RU-3: confirmed in the package, from the CR Q4.12, Q4.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: fe4632a34bbaf6538fee7f6e7b627fcfd6f0062ff80037b8aeffadb95f6f16ae
  designer_said: RU-4: confirmed in the package, from the CR Q4.34, Q4.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-2
  cr: 0
  answer_digest: cfc165b8f69b5f50af9f5f474db2f5c9b2bf3a1004694970767cc7fd0406f560
  designer_said: RU-1 (decision), RU-2 (decision), RU-3 (decision), RU-4 (decision): confirmed in the package, from the CR Q4.12, Q4.13; Q4.3, Q4.6; Q4.34, Q4.35; Q4.4, Q4.7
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
  designer_said: EV-1: confirmed in the package, from the CR Q7.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 705e4b91eaa890e23eea7c8ee6c618e40fce9822cb3ad8a16d29b018c314b611
  designer_said: EV-2: confirmed in the package, from the CR Q7.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 6d05ecf8b6054344f5f9625c3d548585caef9784c916b88bdf76eaf42380f182
  designer_said: EV-3: confirmed in the package, from the CR Q7.1, Q7.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 0a304c904597415689e0fc0a06b94382b6ea30ce487922a37ef03cc7487ac06c
  designer_said: EV-4: confirmed in the package, from the CR Q7.1, Q7.2, Q7.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: d95e3d14f98c9dc5a6244c6fcca1d4c91f7178de337ccd0dd7cfcaf7eca774c9
  designer_said: EV-5: confirmed in the package, from the CR Q7.1, Q7.2, Q7.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 7bbfa9d15787e7f1157bc1132600f0c58ce97d9a44e61cd704119571c2f2ecad
  designer_said: EV-6: confirmed in the package, from the CR Q7.1, Q7.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 4c54a56f00dc581776e6425f7e9f1b34d6c095a7f0001530007097b89fe0797e
  designer_said: EV-7: confirmed in the package, from the CR Q7.1, Q7.2, Q7.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: d56f5e26803602914c4d2f349878252bd975462e3ba664d68abb08ccc67cc1c9
  designer_said: EV-8: confirmed in the package, from the CR Q7.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 014baaacf60f12611225eec19e6804120393eb593c671949a512eca8795b66dd
  designer_said: EV-9: confirmed in the package, from the CR Q7.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-4
  cr: 0
  answer_digest: 247229d873b8ec4af5168dac519d88604be9121f6fb30e869b08eaa2b6832d54
  designer_said: EV-1 (decision), EV-2 (decision), EV-3 (decision), EV-4 (decision), EV-5 (decision), EV-6 (decision), EV-7 (decision), EV-8 (decision), EV-9 (decision): confirmed in the package, from the CR Q7.1; Q7.1, Q7.2; Q7.1, Q7.2, Q7.3; Q7.1, Q7.2, Q7.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f040e9ffb2b1e08c2189aefc8ae68b095f6b1faa19adf3a66dbde1786d7293e1
  designer_said: RN-1: confirmed in the package, from the CR Q10.1, Q10.2
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f6b4b70ff66980b5875689cc2b3359055ee144537101b38920d2e288f3c590f7
  designer_said: RN-2: confirmed in the package, from the CR Q10.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 45bbdac26d07730c3acbc6ddc1db7c9b77cbdf7c11a3031efc7f892dafb15f8c
  designer_said: RN-3: confirmed in the package, from the CR Q10.4
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 916f013e52509fde43f2f2e202a9532800081f60ad068dd6a971563f7c8c182e
  designer_said: RN-4: confirmed in the package, from the CR Q10.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 79663fd69a9504cfc03a532cf984c13a78e948140c31aeda3e4f8785ad41fe0f
  designer_said: RN-5: confirmed in the package, from the CR Q10.6
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 0905fb367ef754d586e6bb9b580d2d2c1308c8ebc66b13896c49bc23a34b1d9d
  designer_said: RN-6: confirmed in the package, from the CR Q10.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 581ba5ed6a5b5c938630e3a9f945d009cab5e5e51196d05213fca1b5d211b0cd
  designer_said: RN-7: confirmed in the package, from the CR Q10.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2f47896836601b1c2080b03f4f2ac5252a99d292d84ba3a77a7c41ea013eaa49
  designer_said: RN-8: confirmed in the package, from the CR Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 09e665687a47631703489743ee206a18f6454e1313ccefa44feb9a36d49df0c8
  designer_said: RN-9: confirmed in the package, from the CR Q10.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c0fee31f9a2834c779c6b35f9d1a53a08b862a4e2520b076c713c75965fb3049
  designer_said: RN-10: confirmed in the package, from the CR Q10.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 3261c193644e11f177167698c4db846609fb8295b2c04154e0af8e1b8088c725
  designer_said: RN-11: confirmed in the package, from the CR Q10.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 51a079d8f0a916cdc91d35be776de07e303cb275a635d581eb6e3d372ca98e60
  designer_said: RN-12: confirmed in the package, from the CR Q10.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: c6ae9db7f1a431d8f57657bf0b3c5ba52a27d7af32c99ed12613b20bc2dca831
  designer_said: RN-13: confirmed in the package, from the CR Q10.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9c11ccf38dad52adee6a09ccd8cad6599e610dc4a3ea2def3432885c83d1e7a1
  designer_said: RN-14: confirmed in the package, from the CR Q10.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 9318095c82ae8f3dbd1db570267a68721ec3db98799fecf9d3ef2b67e15a8e23
  designer_said: RN-15: confirmed in the package, from the CR Q10.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 71555738f23cf063fcd61f589b1c46c43453c24b03b221ee993c3a8c57e1edc9
  designer_said: RN-16: confirmed in the package, from the CR Q10.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 32e92e7ab68f04560c5513151b17b358c3efc72a694d43b0d272a80a2ca2ac66
  designer_said: RN-17: confirmed in the package, from the CR Q10.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 04d6ca5d14c326b157b7b4f4b84516ec0715cee0d7bfee611fc2fe6523e18f15
  designer_said: RN-18: confirmed in the package, from the CR Q10.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 79049387b952056ee01d399e0488029b5d8260ecd7529217f3c02e342f483ff9
  designer_said: RN-19: confirmed in the package, from the CR Q10.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b3423b99e03cbbb0f0a9187eb2e07d78d1715974798516c910265825ad667902
  designer_said: RN-20: confirmed in the package, from the CR Q10.21
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 727fe66c2f256ae01f7ff4d5611f0cf3de9977378c0931a0d316bcc601635e5e
  designer_said: RN-21: confirmed in the package, from the CR Q10.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2ef4542b94c4edb0be47f92ce1c4d45b52da759c02075fd785823899bb5c768a
  designer_said: RN-22: confirmed in the package, from the CR Q10.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d05b9ff1447a5adccb9879cb88a262b24721b72eb89f785180b51c38ecefcacd
  designer_said: RN-23: confirmed in the package, from the CR Q10.24
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 2892f35c2f501a2f70f1bb0b963dd0ce82d0e5de39b7287c7f648003b0977aa3
  designer_said: RN-24: confirmed in the package, from the CR Q10.25
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4e4bb8dcb9e266dba8424ffd088d7c805914906749a0faaa1a602404fbcfb63f
  designer_said: RN-25: confirmed in the package, from the CR Q10.26
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: d3fde955a761e8af6a44b5ee7d7931451bcef73a01f9e18f3f5e9eb76669233f
  designer_said: RN-26: confirmed in the package, from the CR Q10.27
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: f991e7d5af560778a41aa72833fd7b2936c5e6ddb9bf68b89534a840d71d1abc
  designer_said: RN-27: confirmed in the package, from the CR Q10.28
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 7fdaaaa1d8c2bd2cc49ccb097690b957523607299f88b11fb65daf9dba7c2b2c
  designer_said: RN-28: confirmed in the package, from the CR Q10.29
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 27580394c8c87eb1b486b6312c1924a7789f5bf2f459325a677f8bb22441cbe4
  designer_said: RN-29: confirmed in the package, from the CR Q10.30
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e6a0be13812575e32864b07ee474386acdf5a9aa1f790770aae857c8efb6c1c4
  designer_said: RN-30: confirmed in the package, from the CR Q10.31
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: b20b01f0267112853023b4c3ad6f3a97cf11aaf30bf57ed830c608152d5587de
  designer_said: RN-31: confirmed in the package, from the CR Q10.32
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 4a3a2230fc99eed6503070ad2bc17197ea5cebfb28762b5af344fa4f481e276c
  designer_said: RN-32: confirmed in the package, from the CR Q10.33
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: e09c04a456f082b870962287f8e2b256e7ff5d9a5a5778e037d78fa010563908
  designer_said: RN-33: confirmed in the package, from the CR Q10.34
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: 6beb2aecd6f2957e9bfcb83991a8804bf81c455f000dd73983740c17b0f004e4
  designer_said: RN-34: confirmed in the package, from the CR Q10.35
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-5
  cr: 0
  answer_digest: ce7878ba906890f11a588500d0840dba44063b8befdd8b5b1ac8e25162eef808
  designer_said: RN-1 (decision), RN-2 (decision), RN-3 (decision), RN-4 (decision), RN-5 (decision), RN-6 (decision), RN-7 (decision), RN-8 (decision), RN-9 (decision), RN-10 (decision), RN-11 (decision), RN-12 (decision), RN-13 (decision), RN-14 (decision), RN-15 (decision), RN-16 (decision), RN-17 (decision), RN-18 (decision), RN-19 (decision), RN-20 (decision), RN-21 (decision), RN-22 (decision), RN-23 (decision), RN-24 (decision), RN-25 (decision), RN-26 (decision), RN-27 (decision), RN-28 (decision), RN-29 (decision), RN-30 (decision), RN-31 (decision), RN-32 (decision), RN-33 (decision), RN-34 (decision): confirmed in the package, from the CR Q10.1, Q10.2; Q10.10; Q10.11; Q10.12; Q10.13; Q10.14; Q10.15; Q10.16; Q10.17; Q10.18; Q10.19; Q10.20; Q10.21; Q10.22; Q10.23; Q10.24; Q10.25; Q10.26; Q10.27; Q10.28; Q10.29; Q10.3; Q10.30; Q10.31; Q10.32; Q10.33; Q10.34; Q10.35; Q10.4; Q10.5; Q10.6; Q10.7; Q10.8; Q10.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 210bc43f58e6e277dd6572cfabaca3f439073e5303f7b12e5b4963068d4fe37e
  designer_said: LS-1: confirmed in the package, from the CR Q7.2, Q7.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 6f633341b6414dc916a9f4db63d8e03f1888703d40812c99bd504d405ecc4389
  designer_said: LS-2: confirmed in the package, from the CR Q7.2, Q7.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-6
  cr: 0
  answer_digest: 3ff6ab9058a682e29f4a070e3a5990e6672ae0a5f71f0a2e060b2fb12c14c18e
  designer_said: LS-1 (decision), LS-2 (decision): confirmed in the package, from the CR Q7.2, Q7.3
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: 88119c0ec0a29409b4f20ff465c20c50920abe4c7a3184924c42837409848626
  designer_said: DL-1: confirmed in the package, from the CR Q7.4, Q4.31
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: O-7
  cr: 0
  answer_digest: a41c0f5c8b7d60c44e4c50420d703971edc7d5401ea69a3fa3fd62dc15e1fb0a
  designer_said: DL-1: confirmed in the package, from the CR Q7.4, Q4.31
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 94447fe678d354e10a1d02c181b59858465f7fe534ec7dfa1c2e2fd80c75e917
  designer_said: LC-1 (decision), RC-1 (decision): confirmed in the package, from the CR Q6.1; Q6.1, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 7a390d86abde2c777da3869384d554a15c30a2d2c21accefeab676fae16dc7dc
  designer_said: LC-2 (decision), RC-2 (decision): confirmed in the package, from the CR Q6.2, Q4.17; Q6.2, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 0922da547b78c035b62709d345605bb1467849dee211dc45abd5ea109e29daad
  designer_said: LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.21; Q6.21, Q5.1
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-1
  cr: 0
  answer_digest: 240bbc2af970c5afcb358c2b49f792e68ea93337e38e3405501ef2f227e0d76b
  designer_said: LC-1 (decision), RC-1 (decision), LC-2 (decision), RC-2 (decision), LC-3 (decision), RC-3 (decision): confirmed in the package, from the CR Q6.1; Q6.1, Q5.1; Q6.2, Q4.17; Q6.2, Q5.1; Q6.21; Q6.21, Q5.1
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
  designer_said: RQ-1: confirmed in the package, from the CR Q6.3, Q6.5
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: C-5
  cr: 0
  answer_digest: 1af2e82fc363f1bdc80877a4381388fad8ba2b048742c14fc761a780f356385a
  designer_said: RQ-1: confirmed in the package, from the CR Q6.3, Q6.5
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
  designer_said: TM-1: confirmed in the package, from the CR Q6.7
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: b9eafc6a72be6262a5dac884255221f45133fe20cfd255f71be0653a396c116e
  designer_said: TM-2: confirmed in the package, from the CR Q6.8
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: cf338f7ba92692b356ac9b3f277568f73606f257797238bc71b011f04ada4afe
  designer_said: TM-3: confirmed in the package, from the CR Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: d12656d0232b96995cafa0917cda0439722bbb9be9581be298501272e2c6e747
  designer_said: TM-4: confirmed in the package, from the CR Q6.10
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4d0ddf1f63848d4f02b165b00f88de2d6110f5d73ddff98800bc24442358b99b
  designer_said: TM-5: confirmed in the package, from the CR Q6.11
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 5d05112f58b2efd542c0f57aa044ac0e33bdf9e55d27bd04d6ebb39da6f2139d
  designer_said: TM-6: confirmed in the package, from the CR Q6.12
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 6aec17df55257faacac36851a6c832911be747b853bcdc624558c134189b781b
  designer_said: TM-7: confirmed in the package, from the CR Q6.13
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8f4654ed6ccb75f6295f2150cd908bb0fc3be2c216a39170846518eba3bfb015
  designer_said: TM-8: confirmed in the package, from the CR Q6.14
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 3f55b6afd01f32f7e10a862e31de3e66a5c4ec0f71e3b0f44e8c3136203b3261
  designer_said: TM-9: confirmed in the package, from the CR Q6.15
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 028a8389beb6510beba821df8279b9ff3a7d978c9906d45992e7f72cb13a97a5
  designer_said: TM-10: confirmed in the package, from the CR Q6.16
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 678975fb00410f4da7695fe08fb0bbfb00ac2781d5da8dee7b70dae763ff7684
  designer_said: TM-11: confirmed in the package, from the CR Q6.17
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 43476cd7dd9aa7b523b9e5b3c2e2f69d6d3718b1248a04c2966a1f1efa62db60
  designer_said: TM-12: confirmed in the package, from the CR Q6.18
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 8dd69546cbe6f64ad2198c8b05d8851b0056dd7aefa3ba91651092aea448942a
  designer_said: TM-13: confirmed in the package, from the CR Q6.19
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 93dd5ae7dc1460f3d5a53ebb398dac3a2aa70ad294144280187ac7147068b68b
  designer_said: TM-14: confirmed in the package, from the CR Q6.20
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: a777f1037b38897378d516ba7addb842d4499d4f7f1c06d680570c3beaad731f
  designer_said: TM-15: confirmed in the package, from the CR Q6.22
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 4f8ffb0ae8eab6b3303f8dfdb9e33e8bb7d5572f09cfa094c6c66f2b8548b216
  designer_said: TM-16: confirmed in the package, from the CR Q6.23
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
- question: T-1
  cr: 0
  answer_digest: 0bd8b0674f8fc409d03366b9d36b5c5b3fb77c4415c4f43bc526da3af1a3aa18
  designer_said: TM-1 (decision), TM-2 (decision), TM-3 (decision), TM-4 (decision), TM-5 (decision), TM-6 (decision), TM-7 (decision), TM-8 (decision), TM-9 (decision), TM-10 (decision), TM-11 (decision), TM-12 (decision), TM-13 (decision), TM-14 (decision), TM-15 (decision), TM-16 (decision): confirmed in the package, from the CR Q6.10; Q6.11; Q6.12; Q6.13; Q6.14; Q6.15; Q6.16; Q6.17; Q6.18; Q6.19; Q6.20; Q6.22; Q6.23; Q6.7; Q6.8; Q6.9
  origin: designer_supplied
  confirmed_by: the owner
  confirmation: explicit
  worker: change_request/package_to_ledger.py
```
