# CR_1 · Reject KYC

## Non-authoritative

> The administrator rejects KYC, and web_wallet hears nothing.
>
> ## Problem statement · Reject KYC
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
> 1. `Q4.7` **Reject KYC.** The contacts administrator reviews a registered person who wants a wallet,
>    outside the service. When the review fails, the administrator rejects KYC for the contact and
>    records the KYC grounds. The contact moves to KYC rejected, and web_wallet hears nothing.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.5` The contact's stage gains one value, KYC rejected. Reject KYC writes the KYC grounds, and
>    forget still erases them.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.5` Workflow | `DBWF_REJECT_KYC` |
> | `Q8.7` Event | "KYC rejected" |
> | `Q8.9` Public name | `contacts.reject_kyc` |
>
> ### Q10 · Can you give examples?
>
> `Q10.6` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.7` Bachi Peachy registered | The administrator rejects KYC, with the grounds "document expired" | KYC rejected |
> | `Q10.8` Bachi Peachy registered | Bachi Peachy rejects her own KYC | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator rejects KYC for a registered contact, with the KYC grounds.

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
| `end.rejected` | KYC rejected | “KYC is rejected. The person gets no wallet.” | The contact moves to KYC rejected with its KYC grounds. `event.kyc_rejected` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_rejects` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | The administrator rejects KYC, with the grounds `document expired` | KYC rejected |
| `case.own_kyc` | Bhash Ganti, the administrator, registered as in `register_contact/case.administrator_registers` | The administrator rejects their own KYC | `rule.own_record` |
| `case.person_may_not_reject` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | Bachi Peachy rejects her own KYC | `rule.permission` |
