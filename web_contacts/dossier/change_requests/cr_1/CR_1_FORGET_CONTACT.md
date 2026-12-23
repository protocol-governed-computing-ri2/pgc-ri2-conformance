# CR_1 · Forget contact

## Non-authoritative

> A person may be forgotten at every stage.

## Authoritative

### What the caller does

1. `step.every_stage` · This amends CR_0's forget: a person, or the contacts administrator, forgets a contact at every stage but deleted: registered, awaiting notice, notice failed or notice uncertain. The contact is deleted, and its names and addresses are erased.
2. `step.pending_notice` · A notice that waits for a forgotten contact finds no contact. web_contacts gives no address for it, and a late reply about it changes nothing. The federation's case SF-17 shows the late reply.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.person_forgets` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | Bachi Peachy asks to be forgotten | Contact forgotten |
| `case.administrator_forgets` | Gomer registered and completed as in `complete_registration/case.gomer_notice_sent` | The administrator forgets Gomer | Contact forgotten |
| `case.notice_waits` | Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | Contact forgotten |
| `case.notice_failed` | Bachi Peachy's notice failed as in `fail_notice/case.notice_not_sent` | The administrator forgets her | Contact forgotten |
| `case.notice_uncertain` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | The administrator forgets her | Contact forgotten |
| `case.changed_email` | Bachi Peachy registered, completed, then changed her email to `fakepeachy+new@gmail.com` | The administrator forgets her | Contact forgotten |
