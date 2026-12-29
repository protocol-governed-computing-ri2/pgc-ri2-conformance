# CR_0 · Change contact email

## Non-authoritative

> A person moves to a new mailbox and keeps their contact. The new address counts only once they prove that it is
> theirs, so a wrong or mistyped address changes nothing. The registration email stays as the key.

## Authoritative

### What the caller does

1. `input.start` · A person names their own contact by its current email address, as `policy.found_by_email` says, and gives the new email address. The service prepares it as `policy.email_prepared` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | `rule.permission` | `rule.permission` |
| `waiting_email` | New email address | Text | Yes | `rule.valid_email` | `rule.valid_email` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or it is not the caller's own | “Not authorized.” |
| `rule.valid_email` | The new address is not valid, as `register_contact/rule.valid_email` says | “Please check your current email.” |
| `rule.stage` | The contact does not stand at registered | “You cannot change your email at this stage.” |

### What happens after the checks pass

1. `step.wait` · The service keeps the new address as the contact's waiting email, in place of any that waited before. The current email, the registration email and the stage stay. It announces `event.new_email_waiting`.
2. `step.tells_nothing` · The answer is the same whether or not anybody holds the new address.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.waiting` | New email waiting | “Sign in with your new address, and confirm it. Until then, nothing changes.” | The contact's waiting email |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.new_address_waits` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | New email `bachi.peachy+new@omnibachi.org` | `end.waiting`. The current email and the registration email stay `bachi.peachy@omnibachi.org` |
| `case.taken_address_waits` | Bachi Peachy and Gomer registered, Bachi Peachy completed | New email `gomer.adams@omnibachi.org` | `end.waiting`, word for word the answer of the case above. Gomer's contact stays as it is |
| `case.another_request` | Bachi Peachy asked for a new address as in `case.new_address_waits` | New email `bachi.peachy+other@omnibachi.org` | `end.waiting`. Only the second address waits |
| `case.invalid_email` | Bachi Peachy registered and completed | New email `bachi.peachy@omnibachi` | `rule.valid_email` |
| `case.wrong_stage` | Bachi Peachy registered, awaiting notice | New email `bachi.peachy+new@omnibachi.org` | `rule.stage` |
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name asks for a new address on Bachi Peachy's contact | `rule.permission` |
| `case.another_contact` | Bachi Peachy and Gomer registered | Bachi Peachy asks for a new address on Gomer's contact | `rule.permission` |
| `case.unknown_contact` | Bachi Peachy registered | Bachi Peachy asks for a new address on the contact of `liam.adams@omnibachi.org`, whom nobody registered | `rule.permission`, word for word the answer of the case above |
