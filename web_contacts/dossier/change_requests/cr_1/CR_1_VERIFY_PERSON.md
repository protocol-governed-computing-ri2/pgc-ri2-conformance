# CR_1 · Verify person

## Non-authoritative

> A KYC decision keeps the person registered for other members.
>
> ## Problem statement · Verify person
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
> None of its own.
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
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.5` Bachi Peachy at KYC accepted | A member verifies `bachi.peachy@omnibachi.org` | Registered |
> | `Q10.9` Bachi Peachy at KYC rejected | A member verifies `bachi.peachy@omnibachi.org` | Registered |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `step.after_kyc` · This amends CR_0's verify: it answers yes for a registered contact and for a contact at KYC accepted, KYC rejected, wallet notice pending or wallet holder.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | A member verifies `bachi.peachy@omnibachi.org` | Registered |
| `case.kyc_rejected` | Bachi Peachy at KYC rejected as in `reject_kyc/case.administrator_rejects` | A member verifies `bachi.peachy@omnibachi.org` | Registered |
