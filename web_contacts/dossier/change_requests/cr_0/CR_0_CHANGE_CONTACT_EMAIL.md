# CR_0 · Change contact email

## Non-authoritative

> A person moves to a new mailbox and keeps their contact. The registration email stays as the key.

## Authoritative

### What the caller does

1. `input.start` · A person names their own contact by its current email address, as `policy.found_by_email` says, and gives the new current email. The service prepares it as `policy.email_prepared` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact's current email | Yes | `rule.permission` | `rule.permission` |
| `current_email` | New current email | Text | Yes | `rule.valid_email` | `rule.valid_email` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or it is not the caller's own | “Not authorized.” |
| `rule.valid_email` | The new address is not valid, as `register_contact/rule.valid_email` says | “Please check your current email.” |
| `rule.email_taken` | The new address is already registered, as `policy.email_taken` says | “This email address is already registered.” |

### What happens after the checks pass

1. `step.replace` · The service replaces the current email with the new one, and keeps the registration email and the stage. It announces `event.contact_email_changed`. The person is then known by the new address.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.changed` | Contact email changed | The new current email | The contact's current email |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.changes_email` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | Current email `bachi.peachy+new@omnibachi.org` | `end.changed`. The registration email stays `bachi.peachy@omnibachi.org` |
| `case.email_taken` | Bachi Peachy and Gomer registered, Bachi Peachy completed | Current email `gomer.adams@omnibachi.org` | `rule.email_taken` |
| `case.invalid_email` | Bachi Peachy registered and completed | Current email `bachi.peachy@omnibachi` | `rule.valid_email` |
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name changes Bachi Peachy's email | `rule.permission` |
