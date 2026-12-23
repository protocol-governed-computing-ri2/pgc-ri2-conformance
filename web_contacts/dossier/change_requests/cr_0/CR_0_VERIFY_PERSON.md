# CR_0 · Verify person

## Non-authoritative

> Before another member serves someone, it asks web_contacts whether that person is registered,
> and learns nothing more.

## Authoritative

### What the caller does

1. `input.start` · A member domain gives the caller's email address, as its own platform names the caller.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | Text | Yes | Answer not registered | Answer not registered |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but a member domain asks | “Not authorized.” |

### What happens after the checks pass

1. `step.answer` · The service answers registered or not registered, and nothing else. It answers registered when a registered contact has this current email, compared as `policy.email_taken` says. A missing, blank or unknown address, or a forgotten contact's, answers not registered. It announces `event.person_verified`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.verified` | Person verified | Registered, or not registered | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently from the contacts its setup registers. web_fun stands for the member domain.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.registered` | Bachi Peachy registered | web_fun verifies `fakepeachy@gmail.com` | `end.verified`: registered |
| `case.not_registered` | – | web_fun verifies `liam.adams@omnibachi.org` | `end.verified`: not registered |
| `case.only_member_domain` | Bachi Peachy registered | Bachi Peachy verifies `fakepeachy@gmail.com` | `rule.permission` |
| `case.blank_address` | Bachi Peachy registered | web_fun verifies an address of spaces only | `end.verified`: not registered |
