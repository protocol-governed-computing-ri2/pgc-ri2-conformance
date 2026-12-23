# CR_0 · Forget contact

## Non-authoritative

> A person leaves for good, or the administrator removes a contact. Nobody can undo it.

## Authoritative

### What the caller does

1. `input.start` · The caller names a contact by its contact id, as `policy.upkeep_refusal` says.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | Text, the contact id | Yes | `rule.permission` | `rule.permission` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, the contact does not exist, or a person names a contact that is not their own | “Not authorized.” |

### What happens after the checks pass

1. `step.delete` · The service deletes the contact, as `policy.forget_frees` says. It announces `event.contact_forgotten`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | Contact forgotten | “The contact is deleted.” | The contact is removed |

### Test cases

1. `testing.defaults` · Each case starts independently from the contacts its setup registers.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.person_forgets` | Bachi Peachy registered | Bachi Peachy asks to be forgotten | `end.forgotten` |
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | `rule.permission` |
| `case.administrator_forgets` | Gomer registered | Bhash, as the administrator, forgets Gomer's contact | `end.forgotten` |
