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

### Rules

```yaml
workflow: Register contact
why: A person who is new to the web services registers once, and every other service then knows them.

# A person may register a contact only when they signed in with its current email.
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: register a contact
    signed in with: current email
  otherwise: "Sign in with the email address you want to register."
  because: a person registers the address they proved, and no other
  examples:
    Isha registers Bachi Peachy's address: refused, whether or not it is registered
  from: [Q3.1, Q3.4, Q4.12, Q4.46]

# A person may learn that another contact holds the same current email or registration email.
Who may learn · person:
  category: Grant
  may learn:
    who: a person
    another: contact
    same: [current email, registration email]
  because: they proved the address, and learn that they need no second contact
  from: [Q4.9, Q4.15]

They give:
  first name: {is: a name, if left out: we refuse, means: the person's first name}
  middle name: {is: a name, if left out: nothing, means: the person's middle name}
  last name: {is: a name, if left out: nothing, means: the person's last name}
  current email: {is: an email address, if left out: we refuse, means: the email address the person registers from}
  web wallet: {is: yes or no, if left out: "no", means: whether the person wants a wallet}

# The first name and current email must be given.
We check · first name and current email:
  category: Guard
  must be:
    entry: [first name, current email]
    value: given
  otherwise: "Please enter your first name and current email."
  examples:
    a first name of spaces only: refused
  from: [Q4.3, Q4.6, Q4.8, Q4.13]

# The current email must be free.
We check · free address:
  category: Guard
  must be:
    entry: current email
    value: free
  otherwise: "This address belongs to an existing registration. Sign in with your current address."
  from: [Q4.9, Q4.15, Q4.17]

# A new contact is saved, at "awaiting notice", with the first name, the middle name, the last name, the current email and the web wallet.
# The contact's registration email becomes its current email.
# "contact registered" is announced, with the contact and the web wallet.
# A notice from web_mail_client is asked for, with the reference.
Then, all or nothing:
  category: Action
  saved:
    record: contact
    stage: awaiting notice
    fields: [first name, middle name, last name, current email, web wallet]
  becomes:
    record: contact
    field: registration email
    value: its current email
  announced:
    event: contact registered
    fields: [contact, web wallet]
  asked:
    service: a notice from web_mail_client
    fields: [reference]
  from: [Q4.10, Q4.29, Q7.9, Q8.7]

# They see "Thank you for registering."
They see:
  category: Response
  says:
    words: "Thank you for registering."
  from: [Q4.16]

# When web wallet is yes, they also see "We will send another email after a wallet is set up."
They see · wallet follows:
  category: Response
  adds:
    when: web wallet is yes
    words: "We will send another email after a wallet is set up."
  from: [Q4.28]

# ---- Shared rules that also apply ----
# Name: A name has at most 100 characters and none of < > @.
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Reference: A reference stands for one contact. Each other domain gets its own, and only we can tell which contact it names.
# One contact for each address: Two contacts must never hold the same current email or registration email.
# Address is proved first: A person must prove a contact's current email or registration email before we keep it.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.wants_wallet:
    title: A person who wants a wallet registers
    caller: Bachi Peachy
    start: no contacts
    request: {first name: Bachi, last name: Peachy, current email: bachi.peachy@omnibachi.org, web wallet: "yes"}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      web wallet: "yes"
    shows: Thank you for registering. We will send another email after a wallet is set up.
    because: no contact uses the address; the event carries web wallet Yes, which the KYC review hears in CR_1
    from: [Q10.3]
  case.wallet_left_out:
    title: A person registers, with web wallet left out
    caller: Gomer Adams
    start: no contacts
    request: {first name: Gomer, last name: Adams, current email: gomer.adams@omnibachi.org}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: gomer.adams@omnibachi.org
      registration email: gomer.adams@omnibachi.org
      web wallet: "no"
    shows: Thank you for registering.
    because: web wallet left out means No
    from: [Q10.4]
  case.one_name:
    title: A person with one name registers
    caller: Bachi
    start: no contacts
    request: {first name: Bachi, current email: bachi@omnibachi.org, web wallet: "yes"}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: bachi@omnibachi.org
      registration email: bachi@omnibachi.org
      web wallet: "yes"
      last name: nothing
    because: only the first name is required
    from: [Q10.5]
  case.already_registered:
    title: An address is registered once, ignoring case and spaces
    caller: Bachi Peachy
    start: one contact
    request: {first name: Bachi, current email: " Bachi.Peachy@Omnibachi.org "}
    refused by: We check · free address
    because: the address matches Bachi Peachy's, ignoring case and spaces
    from: [Q10.6]
  case.first_name_required:
    title: The first name is required
    caller: Isha Adams
    start: no contacts
    request: {first name: "   ", current email: isha.adams@omnibachi.org}
    refused by: We check · first name and current email
    because: spaces only count as left out
    from: [Q10.7]
  case.invalid_email:
    title: The current email must be valid
    caller: Isha Adams
    start: no contacts
    request: {first name: Isha, last name: Adams, current email: isha.adams@omnibachi}
    refused by: Email address
    because: the domain holds no dot
    from: [Q10.8]
  case.blank_inside_email:
    title: The current email holds no blank of any kind
    caller: Isha Adams
    start: no contacts
    request: {first name: Isha, last name: Adams, current email: "isha\t.adams@omnibachi.org"}
    refused by: Email address
    because: a tab stands inside the address
    from: [Q4.6]
  case.name_symbols:
    title: A name holds no < > or @
    caller: Liam Adams
    start: no contacts
    request: {first name: L<iam>, last name: Adams, current email: liam.adams@omnibachi.org}
    refused by: Name
    because: the first name holds < and >
    from: [Q10.9]
  case.wants_no_wallet:
    title: A person who wants no wallet registers
    caller: Liam Adams
    start: no contacts
    request: {first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org, web wallet: "no"}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: liam.adams@omnibachi.org
      registration email: liam.adams@omnibachi.org
      web wallet: "no"
    because: a person who chooses No gets one sentence
    from: [Q10.10]
  case.unnamed_caller:
    title: A caller who proves no address may not register
    caller: nobody
    start: no contacts
    request: {first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org}
    refused by: no grant
    because: a person signs in before they start anything
    from: [Q10.11]
  case.administrator_registers:
    title: The administrator registers like any other person
    caller: Bhash Ganti
    start: no contacts
    request: {first name: Bhash, last name: Ganti, current email: owner@omnibachi.org, web wallet: "yes"}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: owner@omnibachi.org
      registration email: owner@omnibachi.org
      web wallet: "yes"
    because: no contact uses the address, and a person who holds a role registers like any other
    from: [Q10.1]
  case.waiting_address_is_free:
    title: A waiting address keeps nobody out
    caller: Gomer Adams
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.free_address_waits]
    request: {first name: Gomer, last name: Adams, current email: gomer.adams@omnibachi.org}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: gomer.adams@omnibachi.org
      registration email: gomer.adams@omnibachi.org
      web wallet: "no"
    because: a waiting email claims nothing
    from: [Q4.49]
  case.registration_email_stays_taken:
    title: A registration email stays taken after the current email changes
    caller: Bachi Peachy
    start: email changed
    request: {first name: Bachi, last name: Peachy, current email: bachi.peachy@omnibachi.org}
    refused by: We check · free address
    because: the address is Bachi Peachy's registration email, the contact's key
    from: [Q10.21]
  case.address_free_after_forget:
    title: A forgotten person's address is free again
    caller: Bachi Peachy
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets]
    request: {first name: Bachi, last name: Peachy, current email: bachi.peachy@omnibachi.org, web wallet: "yes"}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      web wallet: "yes"
    because: forgetting deleted the old contact, so its addresses are free
    from: [Q10.24]
  case.inherits_nothing:
    title: A new person inherits nothing from a forgotten one
    caller: Bachi Peachy
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits, confirm_contact_email/case.confirms, forget_contact/case.changed_email]
    request: {first name: Liam, current email: bachi.peachy@omnibachi.org}
    then: contact registered
    keeps:
      stage: awaiting notice
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      web wallet: "no"
      first name: Liam
      last name: nothing
    because: forgetting deleted the old contact, so the address is free and the new contact starts empty
    from: [Q10.53]
  case.taken_address_of_another:
    title: Nobody learns that another person's address is registered
    caller: Isha Adams
    start: one contact
    request: {first name: Isha, last name: Adams, current email: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: the address is not the caller's, so the answer comes before the search for it
    from: [Q10.58]
  case.free_address_of_another:
    title: The answer is the same when the address is free
    caller: Isha Adams
    start: no contacts
    request: {first name: Isha, last name: Adams, current email: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: the caller has not proved the address, and the answer is the one a registered address gets
    from: [Q10.59]
```
