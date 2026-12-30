# CR_0 · Confirm non-delivery

## Non-authoritative

> An uncertain notice may be confirmed lost.
>
> ## Problem statement · Confirm non-delivery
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
> 1. `Q4.35` **Confirm non-delivery.** For an uncertain notice, the contacts administrator confirms
>    that the person got no email. The contact moves to notice failed, and may then be retried.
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
> | `Q8.26` Workflow | `DBWF_CONFIRM_NON_DELIVERY` |
> | `Q8.32` Event | "non delivery confirmed" |
> | `Q8.40` Public name | `contacts.confirm_non_delivery` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.40` Bachi Peachy's notice uncertain | The administrator confirms non-delivery | Notice failed |
> | `Q10.41` Bachi Peachy's notice uncertain | Bachi Peachy confirms non-delivery | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · For an uncertain notice, the contacts administrator confirms that the person got no email. The contact moves to notice failed, and may then be retried.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.confirmed` | Non-delivery confirmed | Accepted | The contact moves to notice failed. `event.non_delivery_confirmed` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_confirms` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | The administrator confirms non-delivery | Notice failed |
| `case.person_may_not_confirm` | Bachi Peachy's notice is uncertain as in `mark_notice_uncertain/case.answer_lost` | Bachi Peachy confirms non-delivery | `rule.permission` |
