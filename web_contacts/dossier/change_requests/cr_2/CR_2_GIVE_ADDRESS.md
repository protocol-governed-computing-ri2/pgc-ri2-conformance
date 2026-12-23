# CR_2 · Give address

## Non-authoritative

> The wallet notice gets its address the same way.

## Authoritative

### What the caller does

1. `step.wallet_notice` · This amends CR_1's give address: web_contacts gives the address for a contact awaiting its notice or at wallet notice pending.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wallet_notice_pending` | Bachi Peachy at wallet notice pending as in `request_wallet_notice/case.user_enrolled` | web_mail_client asks for her address | Her current email |
