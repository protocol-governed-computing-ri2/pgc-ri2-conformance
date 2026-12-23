# CR_1 · Register contact

## Non-authoritative

> Registration now waits for its notice.

## Authoritative

### What the caller does

1. `step.awaits_notice` · This amends CR_0's save: registration saves the contact at the stage awaiting notice, and asks web_mail_client for the notice in the same commit. The request holds web_contacts' own reference for the person, and nothing else. The person sees the same status as before.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.registration_email_stays_taken` | Bachi Peachy registered, completed as in `complete_registration/case.notice_sent`, and changed her current email as in `change_contact_email/case.changes_email` | Isha Adams with `fakepeachy@gmail.com` | Refused: the email is already registered |
| `case.address_free_after_forget` | Bachi Peachy registered, completed and forgotten as in `forget_contact/case.person_forgets` | Bachi Peachy with `fakepeachy@gmail.com`, web wallet Yes | Contact registered |
| `case.inherits_nothing` | Bachi Peachy changed her email and was forgotten as in `forget_contact/case.changed_email` | Liam with `fakepeachy@gmail.com` | Contact registered, with a new contact id |
