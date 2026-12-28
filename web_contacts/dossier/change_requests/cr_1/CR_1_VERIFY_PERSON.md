# CR_1 · Verify person

## Non-authoritative

> A KYC decision keeps the person registered for other members.

## Authoritative

### What the caller does

1. `step.after_kyc` · This amends CR_0's verify: it answers yes for a registered contact and for a contact at KYC accepted, KYC rejected, wallet notice pending or wallet holder.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | A member verifies `bachi.peachy@omnibachi.org` | Registered |
| `case.kyc_rejected` | Bachi Peachy at KYC rejected as in `reject_kyc/case.administrator_rejects` | A member verifies `bachi.peachy@omnibachi.org` | Registered |
