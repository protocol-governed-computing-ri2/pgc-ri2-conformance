# CR_1 · Verify person

## Non-authoritative

> Verify answers yes only once the notice completes.

## Authoritative

### What the caller does

1. `step.registered_only` · This amends CR_0's verify: it answers yes only for a registered contact. It answers no while the notice waits, after it fails, and while it is uncertain.

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.registered` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | `fakepeachy@gmail.com` | Registered |
| `case.notice_waits` | Bachi Peachy registered, awaiting notice | `fakepeachy@gmail.com` | Not registered |
