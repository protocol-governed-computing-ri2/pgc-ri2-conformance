# CR_2 · Forget contact

## Non-authoritative

> A forget now reaches web_wallet.

## Authoritative

### What the caller does

1. `step.every_stage` · This amends CR_1's forget: it forgets a contact at every stage but deleted, the four new stages too.
2. `step.reaches_wallet` · In the same commit, web_contacts asks web_wallet to forget the person, under web_contacts' own reference for them.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy asks to be forgotten | Contact forgotten |
| `case.kyc_rejected` | Bachi Peachy at KYC rejected as in `reject_kyc/case.administrator_rejects` | Bachi Peachy asks to be forgotten | Contact forgotten |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | Bachi Peachy asks to be forgotten | Contact forgotten; a forget request to web_wallet |
