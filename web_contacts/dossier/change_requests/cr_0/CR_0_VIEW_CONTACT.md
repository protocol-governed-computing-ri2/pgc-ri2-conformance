# CR_0 · View contact

## Non-authoritative

> A person checks what the service holds about them. The administrator looks up any contact
> to help someone.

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

1. `step.show` · The service shows the contact's names, email addresses, web wallet choice and stage. It never shows the KYC grounds or the wallet address. It announces `event.contact_viewed`.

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
| `case.unnamed_caller` | Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | `rule.permission` |
