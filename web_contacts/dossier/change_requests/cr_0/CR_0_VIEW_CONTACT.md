# CR_0 · View contact

## Non-authoritative

> A person checks what the service holds about them. The administrator looks up any contact
> to help someone.
>
> ## Problem statement · View contact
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
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.19` View | A person, for their own contact; the administrator, for any | The service shows the contact's names, email addresses, the waiting one too, web wallet choice and stage. It never shows the KYC grounds or the wallet address. It announces "contact viewed" | See Q4.24 |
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
> | `Q8.2` Workflow | `DBWF_VIEW_CONTACT` |
> | `Q8.8` Event | "contact viewed" |
> | `Q8.17` Public name | `contacts.view` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.12` Bachi Peachy registered | Bachi Peachy views her contact | Shown |
> | `Q10.13` Bachi Peachy and Gomer registered | Bachi Peachy views Gomer's contact | Refused: "Not authorized." |
> | `Q10.14` Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: View contact
why: A person checks what we keep about them, and the administrator looks up any contact to help someone.

# A person may view a contact only when they signed in with its current email.
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: view a contact
    signed in with: current email
  because: a person sees only their own contact
  from: [Q3.1, Q3.4, Q4.19]

# The contacts administrator may view a contact for anyone.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: view a contact
    for: anyone
  because: the administrator helps anybody who asks
  from: [Q3.2, Q4.19]

# A person may learn the names and contact details of their own contact.
Who may learn · person:
  category: Grant
  may learn:
    who: a person
    what: [names, contact details]
    of: their own contact
  because: a person may see what we keep about them
  from: [Q4.19, Q6.34]

# The contacts administrator may learn the names and contact details of any contact.
Who may learn · contacts administrator:
  category: Grant
  may learn:
    who: the contacts administrator
    what: [names, contact details]
    of: any contact
  because: the administrator sees what the person sees, to help them
  from: [Q4.19, Q6.34]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# "contact viewed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: contact viewed
  from: [Q4.19, Q8.8]

# They see the contact card.
They see:
  category: Response
  sees:
    card: contact card
  from: [Q4.19]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Contact card: The contact card shows: first name, middle name, last name, current email, waiting email, registration email, web wallet, stage.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.own_contact:
    title: A person views their own contact
    caller: Bachi Peachy
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact viewed
    learns:
      first name: Bachi
      last name: Peachy
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      web wallet: "yes"
      stage: awaiting notice
    because: the contact's current email is the caller's
    from: [Q10.12]
  case.another_contact:
    title: A person may not view another's contact
    caller: Bachi Peachy
    start: two contacts
    request: {contact: gomer.adams@omnibachi.org}
    refused by: Who may · person
    because: the guard refuses a contact whose current email is not the caller's
    from: [Q10.13]
  case.unknown_contact:
    title: Nobody learns that an address has no contact
    caller: Bachi Peachy
    start: one contact
    request: {contact: liam.adams@omnibachi.org}
    refused by: no such contact
    because: the answer is the one another person's contact gets
    from: [Q4.24]
  case.unnamed_caller:
    title: A caller the platform cannot name may not view
    caller: nobody
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: the authorization refuses a request with no name
    from: [Q10.14]
  case.waiting_address_opens_nothing:
    title: A waiting address opens no contact
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: the person has not confirmed the address, so the contact is not theirs by it
    from: [Q4.49]
  case.former_address:
    title: A former address shows nothing
    caller: Bachi Peachy
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org}
    refused by: Who may · person
    because: after a change, only the current email makes a contact theirs
    from: [Q3.4]
  case.administrator_views:
    title: The administrator views anybody's contact
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact viewed
    learns:
      first name: Bachi
      last name: Peachy
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      web wallet: "yes"
      stage: awaiting notice
    because: the administrator helps anybody who asks
    from: [Q4.19]
```
