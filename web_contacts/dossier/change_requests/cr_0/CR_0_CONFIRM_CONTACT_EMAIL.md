# CR_0 · Confirm contact email

## Non-authoritative

> A person proves that a new address is theirs by signing in with it. Only then does their contact take it. Nobody can
> confirm an address for somebody else, and nobody types the new address here.
>
> ## Problem statement · Confirm contact email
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
> `Q4.47` **Confirm a new email.** The person signs in with the new address, and names their contact
> by its current email. The new address becomes the current email, and no address waits any more.
> The registration email and the stage stay. The person reads "Your email address is changed."
>
> `Q4.48` The service refuses to confirm when the caller did not sign in with the waiting address:
> "Not authorized." It refuses a contact that no longer stands at registered: "You cannot change
> your email at this stage." It refuses an address that is already registered: "This email address
> is already registered."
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
> | `Q8.10` Event | "contact email changed" |
> | `Q8.42` Workflow | `DBWF_CONFIRM_CONTACT_EMAIL` |
> | `Q8.44` Public name | `contacts.confirm_email` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.54` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Bachi Peachy, signed in with the new address, confirms it | Changed; the registration email stays `bachi.peachy@omnibachi.org` |
> | `Q10.55` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Liam, signed in with their own address, confirms it for Bachi Peachy's contact | Refused: "Not authorized." |
> | `Q10.56` Bachi Peachy asked for Gomer's address | Gomer confirms it for Bachi Peachy's contact | Refused: "This email address is already registered." Both contacts stay as they are |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · A person signs in with the new address, and names their contact by its current email address, as `policy.found_by_email` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email, which the new address replaces | Yes | `rule.permission` | `rule.permission` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or the address the caller signed in with is not the contact's waiting email | “Not authorized.” |
| `rule.stage` | The contact no longer stands at registered | “You cannot change your email at this stage.” |
| `rule.email_taken` | The new address is already registered, as `policy.email_taken` says. The caller has proved that address, so they learn this about themselves alone | “This email address is already registered.” |

### What happens after the checks pass

1. `step.replace` · The waiting email becomes the contact's current email, and no address waits any more. The registration email and the stage stay. The service announces `event.contact_email_changed`. The person is then known by the new address.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.changed` | Contact email changed | “Your email address is changed.” | The contact's current email and its waiting email |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.confirms` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits` | Bachi Peachy, signed in with `bachi.peachy+new@omnibachi.org` | `end.changed`. The registration email stays `bachi.peachy@omnibachi.org` |
| `case.stranger` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits` | Liam, signed in with their own address, confirms it for Bachi Peachy's contact | `rule.permission` |
| `case.old_address` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits` | Bachi Peachy, signed in with the current address | `rule.permission` |
| `case.nothing_waits` | Bachi Peachy registered and completed | Bachi Peachy, signed in with `bachi.peachy+new@omnibachi.org` | `rule.permission` |
| `case.works_once` | Bachi Peachy confirmed the new address as in `case.confirms` | Bachi Peachy confirms it again | `rule.permission` |
| `case.last_request_counts` | Bachi Peachy asked for a second address as in `change_contact_email/case.another_request` | Bachi Peachy, signed in with the first new address, `bachi.peachy+new@omnibachi.org` | `rule.permission` |
| `case.taken_address` | Bachi Peachy asked for Gomer's address as in `change_contact_email/case.taken_address_waits` | Gomer, signed in with their own address, confirms it for Bachi Peachy's contact | `rule.email_taken`. Both contacts stay as they are |
| `case.back_to_the_first` | Bachi Peachy confirmed a new address as in `case.confirms`, and asked for their registration email again | Bachi Peachy, signed in with `bachi.peachy@omnibachi.org` | `end.changed` |
| `case.unknown_contact` | Bachi Peachy registered | Liam confirms an address for the contact of `isha.adams@omnibachi.org`, whom nobody registered | `rule.permission` |
| `case.unnamed_caller` | Bachi Peachy asked for a new address as in `change_contact_email/case.new_address_waits` | A caller the platform cannot name confirms it | `rule.permission` |
