# CR_0 · Forget contact

## Non-authoritative

> A person leaves for good, or the administrator removes a contact. Nobody can undo it.

## Authoritative

### What the caller does

1. `input.start` · The caller names a contact by its current email address, as `policy.found_by_email` says.
2. `step.every_stage` · A person, or the contacts administrator, forgets a contact at every stage but deleted: registered, awaiting notice, notice failed or notice uncertain.
3. `step.pending_notice` · A notice that waits for a forgotten contact finds no contact. web_contacts gives no address for it, and a late reply about it changes nothing. The federation's case SF-17 shows the late reply.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | `rule.permission` | `rule.permission` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or a person names a contact that is not their own | “Not authorized.” |

### What happens after the checks pass

1. `step.delete` · The service deletes the contact, as `policy.forget_frees` says. It announces `event.contact_forgotten`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | Contact forgotten | “The contact is deleted.” | The contact is removed |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.person_forgets` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.unknown_contact` | Bachi Peachy registered | Bachi Peachy asks to forget the contact of `liam.adams@omnibachi.org`, whom nobody registered | `rule.permission` |
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | `rule.permission` |
| `case.administrator_forgets` | Gomer registered and completed as in `complete_registration/case.gomer_notice_sent` | The administrator forgets Gomer | `end.forgotten` |
| `case.notice_waits` | Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.notice_failed` | Bachi Peachy's notice failed as in `fail_notice/case.notice_not_sent` | The administrator forgets her | `end.forgotten` |
| `case.notice_uncertain` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | The administrator forgets her | `end.forgotten` |
| `case.changed_email` | Bachi Peachy registered, completed, then changed their email to `bachi.peachy+new@omnibachi.org` as in `confirm_contact_email/case.confirms` | The administrator forgets her | `end.forgotten` |
