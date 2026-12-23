# CR_0 · Register contact

## Non-authoritative

> A person who is new to the web services registers once, and every other service then knows them.
> The status they see tells them whether they are in, and whether a wallet will follow.

## Authoritative

### What the caller does

1. `input.start` · A person who is not yet registered chooses Register on the web page. The service asks for the entries below and checks each one.
2. `input.prepare` · The service prepares the entries as `policy.email_prepared` says before it checks them. A name holds any letters, digits and punctuation except `<`, `>` and `@`: “Mary Ann”, “O'Brien”, “José” and “李” are valid.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `first_name` | First name | Text | Yes | `rule.required_entries` | `rule.required_entries` |
| `middle_name` | Middle name | Text | No | Keep "" | Keep "" |
| `last_name` | Last name | Text | No | Keep "" | Keep "" |
| `current_email` | Current email | Text, the address the person writes from | Yes | `rule.required_entries` | `rule.required_entries` |
| `web_wallet` | Web wallet | Yes or No | No | Keep No | Keep No |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The platform cannot name the caller, or the contacts administrator or a member domain asks | “Registration is not available.” |
| `rule.required_entries` | The first name or the current email is missing | “Please enter your first name and current email.” |
| `rule.valid_names` | A name is longer than `setting.longest_name`, or holds `<`, `>` or `@` | “Please check your name.” |
| `rule.valid_email` | The current email lacks one `@` with text before it and, after it, a domain that holds a dot with text on both sides, or it has a space inside it | “Please check your current email.” |
| `rule.already_registered` | The email address is already registered, as `policy.email_taken` says. Nothing is sent: the person then starts login | “This email address is already registered. Please log in.” |

### What happens after the checks pass

1. `step.save` · The service saves the contact at the stage registered. It copies the current email into the registration email, the contact's key. It announces `event.contact_registered` with the web wallet choice.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.registered` | Contact registered, and the person wants no wallet | “Thank you for registering.” | A new contact at registered |
| `end.registered_with_wallet` | Contact registered, and the person wants a wallet | “Thank you for registering. We will send another email after a wallet is set up.” | A new contact at registered, with web wallet Yes |

### Test cases

1. `testing.defaults` · Each case starts independently with no contacts, unless its setup says otherwise. The person named registers through the web page under their own email.
2. `testing.notation` · A dash (`–`) omits an entry. Quoted text keeps its spaces. A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wants_wallet` | – | Bachi Peachy: Bachi, Peachy, `fakepeachy@gmail.com`, web wallet Yes | `end.registered_with_wallet`. The event carries web wallet Yes |
| `case.wallet_left_out` | – | Gomer: Gomer, Adams, `gomer.adams@omnibachi.org` | `end.registered`, with web wallet No |
| `case.one_name` | – | Bachi: Bachi, `centristuprising@gmail.com`, web wallet Yes | `end.registered_with_wallet` |
| `case.already_registered` | Bachi Peachy registered | Bachi Peachy again: Bachi, `" FakePeachy@Gmail.com "` | `rule.already_registered` |
| `case.first_name_required` | – | Isha: a first name of spaces only, `isha.adams@omnibachi.org` | `rule.required_entries` |
| `case.invalid_email` | – | Isha: Isha, Adams, `isha.adams@omnibachi` | `rule.valid_email` |
| `case.name_symbols` | – | Liam: `L<iam>`, Adams, `liam.adams@omnibachi.org` | `rule.valid_names` |
| `case.wants_no_wallet` | – | Liam: Liam, Adams, `liam.adams@omnibachi.org`, web wallet No | `end.registered` |
| `case.unnamed_caller` | – | A caller the platform cannot name registers Liam | `rule.permission` |
| `case.registration_email_stays_taken` | Bachi Peachy registered, then changed her email to `fakepeachy+new@gmail.com` | Isha, by mistake: Isha, Adams, `fakepeachy@gmail.com` | `rule.already_registered`. The registration email stays taken |
| `case.address_free_after_forget` | Bachi Peachy registered, then was forgotten | Bachi Peachy again: `fakepeachy@gmail.com`, web wallet Yes | `end.registered_with_wallet`, with a new contact id |
