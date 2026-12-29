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

### What happens after the checks pass

1. `step.awaits_notice` · In the same commit, the service asks web_mail_client for the notice. The request holds web_contacts' own reference for the person, and nothing else.
2. `step.save` · The service saves the contact at the stage awaiting notice. It copies the current email into the registration email, the contact's key. It announces `event.contact_registered` with the web wallet choice.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.registered` | Contact registered, and the person wants no wallet | “Thank you for registering.” | A new contact at awaiting notice |
| `end.registered_with_wallet` | Contact registered, and the person wants a wallet | “Thank you for registering. We will send another email after a wallet is set up.” | A new contact at awaiting notice, with web wallet Yes |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller proves no address, asks in the role `contacts administrator`, or is another member | “Sign in with the email address you want to register.” |
| `rule.required_entries` | The first name or the current email is missing | “Please enter your first name and current email.” |
| `rule.valid_names` | A name is longer than `setting.longest_name`, or holds `<`, `>` or `@` | “Please check your name.” |
| `rule.valid_email` | The current email lacks one `@` with text before it and, after it, a domain that holds a dot with text on both sides, or it has a blank inside it, such as a space, a tab or a line break | “Please check your current email.” |
| `rule.own_address` | The current email is not the address the caller signed in with. The answer is the same whether or not that address is registered | “Sign in with the email address you want to register.” |
| `rule.already_registered` | The email address is already registered, as `policy.email_taken` says. The caller has proved that address, so they learn this about themselves alone. Nothing is sent | “This address belongs to an existing registration. Sign in with your current address.” |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.
2. `testing.notation` · A dash (`–`) omits an entry. Quoted text keeps its spaces. A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wants_wallet` | – | Bachi Peachy: Bachi, Peachy, `bachi.peachy@omnibachi.org`, web wallet Yes | `end.registered_with_wallet`. The event carries web wallet Yes |
| `case.wallet_left_out` | – | Gomer, signed in with their own address: Gomer, Adams, `gomer.adams@omnibachi.org` | `end.registered`, with web wallet No |
| `case.one_name` | – | Bachi, signed in with their own address: Bachi, `bachi@omnibachi.org`, web wallet Yes | `end.registered_with_wallet` |
| `case.already_registered` | Bachi Peachy registered | Bachi Peachy again: Bachi, `" Bachi.Peachy@Omnibachi.org "` | `rule.already_registered` |
| `case.first_name_required` | – | Isha: a first name of spaces only, `isha.adams@omnibachi.org` | `rule.required_entries` |
| `case.invalid_email` | – | Isha: Isha, Adams, `isha.adams@omnibachi` | `rule.valid_email` |
| `case.blank_inside_email` | – | Isha: Isha, Adams, `isha.adams@omnibachi.org` with a tab after `isha` | `rule.valid_email` |
| `case.name_symbols` | – | Liam: `L<iam>`, Adams, `liam.adams@omnibachi.org` | `rule.valid_names` |
| `case.wants_no_wallet` | – | Liam, signed in with their own address: Liam, Adams, `liam.adams@omnibachi.org`, web wallet No | `end.registered` |
| `case.unnamed_caller` | – | A caller who proves no address registers Liam | `rule.permission` |
| `case.administrator_registers` | – | Bhash Ganti, the administrator, signed in as a person with their own address: Bhash, Ganti, `owner@omnibachi.org`, web wallet Yes | `end.registered_with_wallet` |
| `case.registration_email_stays_taken` | Bachi Peachy registered, completed as in `complete_registration/case.notice_sent`, and changed their current email as in `confirm_contact_email/case.confirms` | Bachi Peachy, signed in with the old address: Bachi, Peachy, `bachi.peachy@omnibachi.org` | `rule.already_registered`. The registration email stays taken |
| `case.address_free_after_forget` | Bachi Peachy registered, completed and forgotten as in `forget_contact/case.person_forgets` | Bachi Peachy with `bachi.peachy@omnibachi.org`, web wallet Yes | `end.registered_with_wallet`, with a new contact id |
| `case.inherits_nothing` | Bachi Peachy changed her email and was forgotten as in `forget_contact/case.changed_email` | Liam, who now signs in with `bachi.peachy@omnibachi.org`: Liam, the same address | `end.registered`, with a new contact id |
| `case.waiting_address_is_free` | Bachi Peachy asked for Gomer's address before Gomer registered | Gomer, signed in with their own address: Gomer, Adams, `gomer.adams@omnibachi.org` | `end.registered`. A waiting email keeps nobody out |
| `case.taken_address_of_another` | Bachi Peachy registered | Isha Adams, signed in with `isha.adams@omnibachi.org`: Isha, Adams, `bachi.peachy@omnibachi.org` | `rule.own_address`. The answer does not say that the address is registered |
| `case.free_address_of_another` | – | Isha Adams, signed in with `isha.adams@omnibachi.org`: Isha, Adams, `bachi.peachy@omnibachi.org` | `rule.own_address`, word for word the answer of the case above |
