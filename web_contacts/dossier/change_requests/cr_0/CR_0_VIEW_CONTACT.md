# CR_0 · View contact

## Non-authoritative

> A person checks what the service holds about them. The administrator looks up any contact
> to help someone.
>
> ## Problem statement · View contact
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
> | `Q4.19` View | A person, for their own contact; the administrator, for any | The service shows the contact's names, email addresses, the waiting one too, web wallet choice and stage. It never shows the KYC grounds or the wallet address. It announces "contact viewed" | See Q4.24 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> None of its own.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.2` Workflow | `DBWF_VIEW_CONTACT` |
> | `Q8.8` Event | "contact viewed" |
> | `Q8.17` Public name | `contacts.view` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.12` Bachi Peachy registered | Bachi Peachy views her contact | Shown |
> | `Q10.13` Bachi Peachy and Gomer registered | Bachi Peachy views Gomer's contact | Refused: "Not authorized." |
> | `Q10.14` Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The caller names a contact by its current email address, as `policy.found_by_email` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | `rule.permission` | `rule.permission` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or a person names a contact that is not their own | “Not authorized.” |

### What happens after the checks pass

1. `step.show` · The service shows the contact's names, its email addresses, the waiting one too, its web wallet choice and its stage. It never shows the KYC grounds or the wallet address. It announces `event.contact_viewed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.viewed` | Contact viewed | The contact's names, email addresses, web wallet choice and stage | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently from the contacts its setup registers.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.own_contact` | Bachi Peachy registered | Bachi Peachy views her contact | `end.viewed` |
| `case.another_contact` | Bachi Peachy and Gomer registered | Bachi Peachy views Gomer's contact | `rule.permission` |
| `case.unknown_contact` | Bachi Peachy registered | Bachi Peachy views the contact of `liam.adams@omnibachi.org`, whom nobody registered | `rule.permission`, word for word the answer of the case above |
| `case.waiting_address_opens_nothing` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits` | Bachi Peachy, signed in with the new address, views their contact | `rule.permission` |
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | `rule.permission` |
