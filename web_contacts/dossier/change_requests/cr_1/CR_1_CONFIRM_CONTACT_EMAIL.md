# CR_1 · Confirm contact email

## Non-authoritative

> CR_0 lets a person confirm a new address while their contact stands at registered. In CR_1 a contact can move on
> while the address waits.
>
> ## Problem statement · Confirm contact email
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
> | `Q10.32` Bachi Peachy asked for a new address, and the administrator then accepted her KYC | Bachi Peachy, signed in with the new address, confirms it | Refused: "You cannot change your email at this stage." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.after_kyc` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits`, and the administrator then accepted their KYC | Bachi Peachy, signed in with the new address | `rule.stage`. The current email stays |
