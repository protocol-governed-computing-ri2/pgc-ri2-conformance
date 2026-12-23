# CR_1 · Change contact email

## Non-authoritative

> Changing an email still starts from registered.

## Authoritative

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.changes_email` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | Current email `fakepeachy+new@gmail.com` | Contact email changed |
| `case.email_taken` | Bachi Peachy and Gomer registered, Bachi Peachy completed | Current email `gomer.adams@omnibachi.org` | Refused: the email is already registered |
| `case.invalid_email` | Bachi Peachy registered and completed | Current email `fakepeachy@gmail` | Refused |
