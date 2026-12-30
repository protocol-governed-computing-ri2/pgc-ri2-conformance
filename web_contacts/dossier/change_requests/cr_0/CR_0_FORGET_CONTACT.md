# CR_0 · Forget contact

## Non-authoritative

> A person leaves for good, or the administrator removes a contact. Nobody can undo it.
>
> ## Problem statement · Forget contact
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.22` Forget | A person, for their own contact; the administrator, for any | The service deletes the contact, so its registration email is free again. It announces "contact forgotten" | See Q4.24 |
>
> 1. `Q4.44` **Forget.** A person, or the contacts administrator, forgets a contact at every stage but
>    deleted: registered, awaiting notice, notice failed or notice uncertain. The contact is deleted,
>    and its names and addresses are erased.
> 2. `Q4.45` A notice that waits for a forgotten contact finds no contact. web_contacts gives no
>    address for it, and a late reply about it changes nothing. The federation's case SF-17 shows
>    the late reply.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.10 | At which stages may a person be forgotten, and what happens to a notice that waits for them? | Q4.44, Q4.45 |
>
> ### Q5 · When are two the same?
>
> `Q5.3` Forgetting deletes a contact, so its addresses are free again.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.16` **How a record ends.** Forget deletes the contact. Its registration email and current email
> are free again, and its contact id is never given again.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.20` Forget | Delete a contact for good, which frees its addresses | Erase some fields |
>
> 1. `Q6.31` The contact's stages stay the same. Forget leaves each of them for deleted.
> 2. `Q6.32` web_mail_client keeps nothing about a person (as its own `CR_0` says), and its trail
>    holds only web_contacts' reference, which no one can resolve once the contact is deleted. So
>    forgetting asks no other member to forget. The first member that keeps something about a
>    person, web_wallet's identity, adds that request.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.6 | How does a record end? | Q6.16 |
> | C6.11 | Which stages does forget leave, and does another member keep anything to forget? | Q6.31, Q6.32 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.5` Workflow | `DBWF_FORGET_CONTACT` |
> | `Q8.11` Event | "contact forgotten" |
> | `Q8.20` Public name | `contacts.forget` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.22` Bachi Peachy registered | Bachi Peachy asks to be forgotten | Deleted |
> | `Q10.23` Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | Refused: "Not authorized." |
> | `Q10.25` Gomer registered | Bhash, as the administrator, forgets Gomer's contact | Deleted |
>
> `Q10.47` The examples use the cast of Q10.1.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.48` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.49` Bachi Peachy's notice failed | The administrator forgets her | Contact forgotten |
> | `Q10.50` Bachi Peachy's notice uncertain | The administrator forgets her | Contact forgotten |
> | `Q10.52` Bachi Peachy registered, then changed her email to `bachi.peachy+new@omnibachi.org` | The administrator forgets her | Contact forgotten |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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
