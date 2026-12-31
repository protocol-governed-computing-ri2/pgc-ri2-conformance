# CR_0 · Change contact email

## Non-authoritative

> A person moves to a new mailbox and keeps their contact. The new address counts only once they prove that it is
> theirs, so a wrong or mistyped address changes nothing. The registration email stays as the key.
>
> ## Problem statement · Change contact email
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
> | `Q4.21` Change email | A person, for their own contact | The service keeps the new address waiting, and changes nothing else. It announces "new email waiting". The person reads "Sign in with your new address, and confirm it. Until then, nothing changes." | The new address is not valid: "Please check your current email." The contact does not stand at registered: "You cannot change your email at this stage." |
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
> | `Q8.4` Workflow | `DBWF_CHANGE_CONTACT_EMAIL` |
> | `Q8.19` Public name | `contacts.change_email` |
> | `Q8.43` Event | "new email waiting" |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.17` Bachi Peachy registered | Bachi Peachy asks to change her email to `bachi.peachy+new@omnibachi.org` | The new address waits; the current email and the registration email stay `bachi.peachy@omnibachi.org` |
> | `Q10.18` Bachi Peachy and Gomer registered | Bachi Peachy asks to change her email to `gomer.adams@omnibachi.org` | The new address waits, word for word the answer of Q10.17. Gomer's contact stays as it is |
> | `Q10.19` Bachi Peachy registered | Bachi Peachy asks to change her email to `bachi.peachy@omnibachi` | Refused: "Please check your current email." |
> | `Q10.20` Bachi Peachy registered | A caller the platform cannot name changes Bachi Peachy's email | Refused: "Not authorized." |
> | `Q10.57` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to change her email | Refused: "You cannot change your email at this stage." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Change contact email
why: A person moves to a new mailbox and keeps their contact. The new address counts only once they prove it.

# A person may change a contact email only when they signed in with its current email.
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: change a contact email
    signed in with: current email
  because: only the person asks for a new address of their own
  from: [Q3.1, Q3.4, Q4.21]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}
  waiting email: {is: an email address, if left out: we refuse, means: the new email address}

# The contact must be at "registered".
We check · registered:
  category: Guard
  must be at:
    record: contact
    stages: [registered]
  otherwise: "You cannot change your email at this stage."
  from: [Q4.21, Q4.39]

# The contact's waiting email becomes what they give.
# "new email waiting" is announced, with the contact.
Then, all or nothing:
  category: Action
  becomes:
    record: contact
    field: waiting email
    value: what they give
  announced:
    event: new email waiting
    fields: [contact]
  examples:
    another person already holds the address: it waits all the same, and nobody learns that it is taken
  from: [Q4.21, Q4.49, Q8.43]

# They see "Sign in with your new address, and confirm it. Until then, nothing changes."
They see:
  category: Response
  says:
    words: "Sign in with your new address, and confirm it. Until then, nothing changes."
  from: [Q4.21]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.new_address_waits:
    title: A new address waits for its proof
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, waiting email: bachi.peachy+new@omnibachi.org}
    then: new email waiting
    keeps:
      waiting email: bachi.peachy+new@omnibachi.org
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
    because: the person has not signed in with the new address yet
    from: [Q10.17]
  case.taken_address_waits:
    title: Nobody learns that a new address is taken
    caller: Bachi Peachy
    after: [register_contact/case.wants_wallet, register_contact/case.wallet_left_out, complete_registration/case.notice_sent]
    request: {contact: bachi.peachy@omnibachi.org, waiting email: gomer.adams@omnibachi.org}
    then: new email waiting
    keeps: {waiting email: gomer.adams@omnibachi.org, current email: bachi.peachy@omnibachi.org}
    because: the answer is the one a free address gets, and only Gomer can confirm theirs
    from: [Q10.18]
  case.another_request:
    title: The last request counts
    caller: Bachi Peachy
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org, waiting email: bachi.peachy+other@omnibachi.org}
    then: new email waiting
    keeps: {waiting email: bachi.peachy+other@omnibachi.org}
    because: one contact has one waiting address
    from: [Q4.49]
  case.free_address_waits:
    title: An address nobody registered waits too
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, waiting email: gomer.adams@omnibachi.org}
    then: new email waiting
    keeps: {waiting email: gomer.adams@omnibachi.org, current email: bachi.peachy@omnibachi.org}
    because: Gomer has not registered, and the answer is the same
    from: [Q10.18]
  case.invalid_email:
    title: A new email address must be valid
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, waiting email: bachi.peachy@omnibachi}
    refused by: Email address
    because: the domain holds no dot
    from: [Q10.19]
  case.wrong_stage:
    title: A person changes their email only once they are registered
    caller: Bachi Peachy
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org, waiting email: bachi.peachy+new@omnibachi.org}
    refused by: We check · registered
    because: the contact still awaits its notice
    from: [Q10.57]
  case.unnamed_caller:
    title: A caller the platform cannot name may not change an email
    caller: nobody
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org, waiting email: bachi.peachy+new@omnibachi.org}
    refused by: no grant
    because: the authorization refuses a request with no name
    from: [Q10.20]
  case.another_contact:
    title: A person may not change another's email
    caller: Bachi Peachy
    start: two contacts
    request: {contact: gomer.adams@omnibachi.org, waiting email: bachi.peachy+new@omnibachi.org}
    refused by: Who may · person
    because: the guard refuses a contact whose current email is not the caller's, at every stage
    from: [Q4.24]
  case.unknown_contact:
    title: The answer is the same for an address with no contact
    caller: Bachi Peachy
    start: one contact
    request: {contact: liam.adams@omnibachi.org, waiting email: bachi.peachy+new@omnibachi.org}
    refused by: no such contact
    because: the answer is the one another person's contact gets
    from: [Q4.24]
  case.first_address_again:
    title: A person asks for their registration email again
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org, waiting email: bachi.peachy@omnibachi.org}
    then: new email waiting
    keeps: {waiting email: bachi.peachy@omnibachi.org, current email: bachi.peachy+new@omnibachi.org}
    because: the first address waits like any other
    from: [Q4.49]
  case.administrators_address_waits:
    title: A person may ask for the administrator's address
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, waiting email: owner@omnibachi.org}
    then: new email waiting
    keeps: {waiting email: owner@omnibachi.org, current email: bachi.peachy@omnibachi.org}
    because: the answer is the one any address gets, and only the administrator can confirm theirs
    from: [Q4.49]
```
