# CR_0 · Register contact

## Non-authoritative

> A person who is new to the web services registers once, and every other service then knows them.
> The status they see tells them whether they are in, and whether a wallet will follow.
>
> ## Problem statement · Register contact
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
> 1. `Q4.1` **Register.** A person who is not yet registered chooses Register.
> 2. `Q4.2` The service asks for the fields below, and checks each one.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.3` First name | Yes | Refused, with status S1 | It is not empty once the spaces at either end go. It has at most the longest name (Q4.27). It holds any letters, digits and punctuation except `<`, `>` and `@`. "Mary Ann", "O'Brien", "José" and "李" are valid |
>    | `Q4.4` Middle name | No | The service keeps "" | As for the first name |
>    | `Q4.5` Last name | No | The service keeps "" | As for the first name |
>    | `Q4.6` Current email | Yes | Refused, with status S1 | It has one `@` with text before it, and after it a domain that holds a dot with text on both sides. It has no blank inside it, such as a space, a tab or a line break |
>    | `Q4.7` Web wallet | No | The service keeps No | It is Yes or No. The service refuses any other entry before it checks anything else |
>
> 3. `Q4.8` The service keeps each name as typed, and writes each email address in lower case. It
>    ignores the spaces at either end, and letter case, when it compares entries. An entry of spaces
>    only counts as left out.
> 4. `Q4.9` The service checks whether the email address is already registered (Q5.1). If it is, the
>    service refuses with status S3.
> 5. `Q4.10` Otherwise the service saves the contact at the stage awaiting notice. It copies the
>    current email into the registration email, the contact's key. It announces "contact registered"
>    with the web wallet choice. For a person who wants a wallet, KYC review follows in `CR_1`, once
>    the registration completes.
> 6. `Q4.11` The service shows one status. When more than one applies, it shows the first in the order
>    S0 to S5.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.12` S0 | The caller proves no address, asks in the contacts administrator's role, or is another member | "Sign in with the email address you want to register." |
>    | `Q4.13` S1 | The first name or the current email is missing | "Please enter your first name and current email." |
>    | `Q4.14` S2 | A field is not valid | "Please check your name." or "Please check your current email." |
>    | `Q4.15` S3 | The email address is already registered | "This address belongs to an existing registration. Sign in with your current address." |
>    | `Q4.16` S4 | Registration succeeds, and the person wants no wallet | "Thank you for registering." |
>    | `Q4.28` S5 | Registration succeeds, and the person wants a wallet | "Thank you for registering. We will send another email after a wallet is set up." |
>
> 7. `Q4.17` The refusal S3 sends nothing. The person signs in with their current address, and the
>    sign-in link is the link they need.
>
> `Q4.26` **Values.** The business may change these values without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.27` Longest name | 100 characters, for each of the first, middle and last names |
>
> 1. `Q4.29` **Register.** Registration saves the contact at the stage awaiting notice, and asks
>    web_mail_client for the notice in the same commit. The request holds web_contacts' own reference
>    for the person, and nothing else. The person sees the same status as before (Q4.11).
>
> `Q4.46` **Your own address only.** A person registers the address they signed in with. For any
> other address they read S0's words, once their entries are valid. The answer is the same whether
> or not that address is registered, so nobody learns who is.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | Which fields does registration take, and when is each valid? What may a name hold? | Q4.2 to Q4.8 |
> | C4.2 | Which statuses can registration end in, and which comes first? | Q4.11 to Q4.16, Q4.28 |
> | C4.3 | A refusal announces no event. How does a person who registered before get in? | Q4.17 |
> | C4.6 | Which settings may the business change? | Q4.26, Q4.27 |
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
> | `Q8.1` Workflow | `DBWF_REGISTER_CONTACT` |
> | `Q8.7` Event | "contact registered" |
> | `Q8.16` Public name | `contacts.register` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.3` No contacts | Bachi Peachy registers: Bachi, Peachy, `bachi.peachy@omnibachi.org`, web wallet Yes | Saved at awaiting notice; S5. The event carries web wallet Yes |
> | `Q10.4` No contacts | Gomer registers: Gomer, Adams, `gomer.adams@omnibachi.org` | Saved at awaiting notice, with web wallet No; S4 |
> | `Q10.5` No contacts | Bachi registers with one name: Bachi, `bachi@omnibachi.org`, web wallet Yes | Saved at awaiting notice; S5 |
> | `Q10.6` Bachi Peachy registered | Bachi Peachy registers again: Bachi, ` Bachi.Peachy@Omnibachi.org ` | Refused; S3 |
> | `Q10.7` No contacts | Isha registers: a first name of spaces only, `isha.adams@omnibachi.org` | Refused; S1 |
> | `Q10.8` No contacts | Isha registers: Isha, Adams, `isha.adams@omnibachi` | Refused; S2, "Please check your current email." |
> | `Q10.9` No contacts | Liam registers: `L<iam>`, Adams, `liam.adams@omnibachi.org` | Refused; S2, "Please check your name." |
> | `Q10.10` No contacts | Liam registers: Liam, Adams, `liam.adams@omnibachi.org`, web wallet No | Saved at awaiting notice; S4 |
> | `Q10.11` No contacts | A caller the platform cannot name registers Liam | Refused; S0 |
> | `Q10.21` Bachi Peachy registered, then changed her email to `bachi.peachy+new@omnibachi.org` | Bachi Peachy, signed in with the old address, registers again: Bachi, Peachy, `bachi.peachy@omnibachi.org` | Refused; S3. The registration email stays taken |
> | `Q10.24` Bachi Peachy forgotten | Bachi Peachy registers again as `bachi.peachy@omnibachi.org`, web wallet Yes | Registered, with a new contact id; S5 |
> | `Q10.53` Bachi Peachy changed her email and was forgotten | Liam, who signs in with the freed address, registers with `bachi.peachy@omnibachi.org` | Contact registered, with a new contact id |
> | `Q10.58` Bachi Peachy registered | Isha, signed in with their own address, registers `bachi.peachy@omnibachi.org` | Refused, with S0's words. The answer does not say that the address is registered |
> | `Q10.59` No contacts | Isha, signed in with their own address, registers `bachi.peachy@omnibachi.org` | Refused, word for word the answer above |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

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
