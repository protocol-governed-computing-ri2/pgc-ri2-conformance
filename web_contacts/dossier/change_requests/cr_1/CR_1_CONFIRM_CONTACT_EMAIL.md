# CR_1 · Confirm contact email

## Non-authoritative

> CR_0 lets a person confirm a new address while their contact stands at registered. In CR_1 a contact can move on
> while the address waits.

## Authoritative

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.after_kyc` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits`, and the administrator then accepted their KYC | Bachi Peachy, signed in with the new address | `rule.stage`. The current email stays |
