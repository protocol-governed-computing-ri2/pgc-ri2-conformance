# CR_1 · Accept KYC

## Non-authoritative

> The administrator accepts KYC, and web_wallet enrolls the person.
>
> ## Problem statement · Accept KYC
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Accept KYC.** The contacts administrator reviews a registered person who wants a
>    wallet, outside the service. When the review passes, the administrator accepts KYC for the
>    contact and records the KYC grounds: a short note of what the review checked. The contact moves
>    to KYC accepted.
> 2. `Q4.2` In the same commit, web_contacts asks web_wallet to enroll the person. The request holds
>    web_contacts' own reference for the person, and nothing else. web_wallet gives the person a
>    User_ID and opens their three wallets. web_contacts never learns the User_ID.
> 3. `Q4.6` Only the contacts administrator accepts KYC. web_contacts refuses anyone else with "Not
>    authorized."
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.1` The contact's stage gains one value, KYC accepted. Accept KYC writes the KYC grounds,
>    which `CR_0` declared and nothing wrote until now. Forget still erases them.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Accept KYC announces "KYC accepted", which carries the contact. Nobody hears it yet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which event does the change announce, and who hears it? | Q7.1 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_ACCEPT_KYC` |
> | `Q8.2` Event | "KYC accepted" |
> | `Q8.3` Public name | `contacts.accept_kyc` |
> | `Q8.4` Service | `enroll`, which web_wallet serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflow, event, public name and service? | Q8.1 to Q8.4 |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.2` Bachi Peachy registered | The administrator accepts KYC, with the grounds "passport checked" | KYC accepted; an enrollment request to web_wallet |
> | `Q10.3` Bachi Peachy registered | Bachi Peachy accepts her own KYC | Refused: "Not authorized." |
> | `Q10.24` Bhash Ganti, the administrator, registered | The administrator accepts their own KYC | Refused: "You may not decide your own KYC. Ask another administrator." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator accepts KYC for a registered contact, with the KYC grounds.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | Refused | Refused |
| `kyc_grounds` | KYC grounds | A short note of what the KYC review checked | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |
| `rule.own_record` | The contact is the administrator's own, as `policy.own_kyc` says | “You may not decide your own KYC. Ask another administrator.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.accepted` | KYC accepted | “KYC is accepted. web_wallet opens the person's wallets.” | The contact moves to KYC accepted with its KYC grounds, and an enrollment request goes to web_wallet. `event.kyc_accepted` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_accepts` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | The administrator accepts KYC, with the grounds `passport checked` | KYC accepted; an enrollment request to web_wallet |
| `case.own_kyc` | Bhash Ganti, the administrator, registered as in `register_contact/case.administrator_registers` | The administrator accepts their own KYC | `rule.own_record` |
| `case.person_may_not_accept` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | Bachi Peachy accepts her own KYC | `rule.permission` |
