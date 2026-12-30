# CR_0 · Verify person

## Non-authoritative

> Before another member serves someone, it asks web_contacts whether that person is registered,
> and learns nothing more.
>
> ## Problem statement · Verify person
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.3` web_fun, another member domain | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |
>
> ### Q4 · How does the interaction start and end?
>
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.23` Verify | web_fun | The service answers yes or no, and nothing else: yes when a registered contact has this current email. A missing, blank or unknown address, or a forgotten contact's, answers no. It announces "person verified" | See Q4.24 |
>
> 1. `Q4.37` **Verify** answers yes only for a registered contact. It answers no while the notice
>    waits, after it fails, and while it is uncertain.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.50` The registration service's wait | 30 seconds |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.5 | How does another member check that a caller is registered, and what does it learn? | Q4.23 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.23` Verify | Answer another member whether a caller is registered | View |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.6` Workflow | `DBWF_VERIFY_PERSON` |
> | `Q8.12` Event | "person verified" |
> | `Q8.15` Actor | `DBAC_WEB_FUN` |
> | `Q8.21` Public name | `contacts.verify` |
> | `Q8.45` Service | `registration`, which web_contacts serves |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.26` Bachi Peachy registered | web_fun verifies `bachi.peachy@omnibachi.org` | Registered |
> | `Q10.27` No contacts | web_fun verifies `liam.adams@omnibachi.org` | Not registered |
> | `Q10.28` Bachi Peachy registered | Bachi Peachy verifies `bachi.peachy@omnibachi.org` | Refused: "Not authorized." Only a member domain verifies |
> | `Q10.29` Bachi Peachy registered | web_fun verifies an address of spaces only | Not registered |
> | `Q10.45` Bachi Peachy registered, awaiting notice | A member verifies `bachi.peachy@omnibachi.org` | Not registered |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · web_fun asks through the service `registration`, and gives the email address the person proved.
2. `step.registered_only` · The service answers yes only for a registered contact. It answers no while the notice waits, after it fails, and while it is uncertain.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | Text | Yes | Answer not registered | Answer not registered |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_fun asks | “Not authorized.” |

### What happens after the checks pass

1. `step.answer` · The service answers registered or not registered, and nothing else. It answers registered when a registered contact has this current email, compared as `policy.email_taken` says. A missing, blank or unknown address, or a forgotten contact's, answers not registered. It announces `event.person_verified`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.verified` | Person verified | Registered, or not registered | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.registered` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | `bachi.peachy@omnibachi.org` | Registered |
| `case.notice_waits` | Bachi Peachy registered, awaiting notice | `bachi.peachy@omnibachi.org` | Not registered |
| `case.not_registered` | – | web_fun verifies `liam.adams@omnibachi.org` | `end.verified`: not registered |
| `case.only_web_fun` | Bachi Peachy registered | Bachi Peachy verifies `bachi.peachy@omnibachi.org` | `rule.permission` |
| `case.blank_address` | Bachi Peachy registered | web_fun verifies an address of spaces only | `end.verified`: not registered |
