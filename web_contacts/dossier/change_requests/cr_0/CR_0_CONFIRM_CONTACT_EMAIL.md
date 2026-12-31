# CR_0 · Confirm contact email

## Non-authoritative

> A person proves that a new address is theirs by signing in with it. Only then does their contact take it. Nobody can
> confirm an address for somebody else, and nobody types the new address here.
>
> ## Problem statement · Confirm contact email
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
> `Q4.47` **Confirm a new email.** The person signs in with the new address, and names their contact
> by its current email. The new address becomes the current email, and no address waits any more.
> The registration email and the stage stay. The person reads "Your email address is changed."
>
> `Q4.48` The service refuses to confirm when the caller did not sign in with the waiting address:
> "Not authorized." It refuses a contact that no longer stands at registered: "You cannot change
> your email at this stage." It refuses an address that is already registered: "This email address
> is already registered."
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
> | `Q8.10` Event | "contact email changed" |
> | `Q8.42` Workflow | `DBWF_CONFIRM_CONTACT_EMAIL` |
> | `Q8.44` Public name | `contacts.confirm_email` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.54` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Bachi Peachy, signed in with the new address, confirms it | Changed; the registration email stays `bachi.peachy@omnibachi.org` |
> | `Q10.55` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Liam, signed in with their own address, confirms it for Bachi Peachy's contact | Refused: "Not authorized." |
> | `Q10.56` Bachi Peachy asked for Gomer's address | Gomer confirms it for Bachi Peachy's contact | Refused: "This email address is already registered." Both contacts stay as they are |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Confirm contact email
why: A person proves that a new address is theirs by signing in with it. Only then does their contact take it.

# A person may confirm a contact email only when they signed in with its waiting email.
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: confirm a contact email
    signed in with: waiting email
  because: only somebody who signed in with the new address has proved that it is theirs
  examples:
    Bachi Peachy, signed in with her old address: refused
  from: [Q4.47, Q4.48]

# A person may learn that another contact holds the same current email or registration email.
Who may learn · person:
  category: Grant
  may learn:
    who: a person
    another: contact
    same: [current email, registration email]
  because: they proved the address, so they learn this about their own address alone
  from: [Q4.48]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# The contact must be at "registered".
We check · registered:
  category: Guard
  must be at:
    record: contact
    stages: [registered]
  otherwise: "You cannot change your email at this stage."
  from: [Q4.39, Q4.48]

# The contact's current email becomes its waiting email.
# The contact's waiting email is erased.
# "contact email changed" is announced, with the contact.
Then, all or nothing:
  category: Action
  becomes:
    record: contact
    field: current email
    value: its waiting email
  erased:
    record: contact
    fields: [waiting email]
  announced:
    event: contact email changed
    fields: [contact]
  from: [Q4.47, Q8.10]

# They see "Your email address is changed."
They see:
  category: Response
  says:
    words: "Your email address is changed."
  from: [Q4.47]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# One contact for each address: Two contacts must never hold the same current email or registration email.
# Address is proved first: A person must prove a contact's current email or registration email before we keep it.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.confirms:
    title: A person confirms their new address
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact email changed
    keeps:
      current email: bachi.peachy+new@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      waiting email: nothing
    because: the person signed in with the address that waits, and no contact uses it
    from: [Q10.54]
  case.stranger:
    title: Nobody confirms an address for somebody else
    caller: Liam Adams
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: the address that waits is not the one Liam signed in with
    from: [Q10.55]
  case.old_address:
    title: The old address confirms nothing
    caller: Bachi Peachy
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: only a sign-in with the new address proves it
    from: [Q4.48]
  case.nothing_waits:
    title: An address nobody asked for confirms nothing
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    start: registered
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: no address waits
    from: [Q4.48]
  case.works_once:
    title: A new address is confirmed once
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org}
    refused by: Who may · person
    because: no address waits any more
    from: [Q4.47]
  case.last_request_counts:
    title: Only the last new address counts
    caller: Bachi Peachy
    signed in with: bachi.peachy+new@omnibachi.org
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits, change_contact_email/case.another_request]
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: Who may · person
    because: the second address waits in place of the first
    from: [Q4.49]
  case.taken_address:
    title: An address that another contact holds is never taken
    caller: Gomer Adams
    after: [register_contact/case.wants_wallet, register_contact/case.wallet_left_out, complete_registration/case.notice_sent, change_contact_email/case.taken_address_waits]
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: One contact for each address
    because: Gomer's own contact holds the address, and Gomer learns this about their own address alone
    from: [Q10.56]
  case.back_to_the_first:
    title: A person goes back to their registration email
    caller: Bachi Peachy
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits, confirm_contact_email/case.confirms, change_contact_email/case.first_address_again]
    request: {contact: bachi.peachy+new@omnibachi.org}
    then: contact email changed
    keeps:
      current email: bachi.peachy@omnibachi.org
      registration email: bachi.peachy@omnibachi.org
      waiting email: nothing
    because: the registration email is the contact's own, so nobody else holds it
    from: [Q4.47]
  case.unknown_contact:
    title: Nobody learns that an address to confirm has no contact
    caller: Liam Adams
    start: one contact
    request: {contact: isha.adams@omnibachi.org}
    refused by: no such contact
    because: the answer is the one another person's contact gets
    from: [Q4.24]
  case.unnamed_caller:
    title: A caller the platform cannot name confirms nothing
    caller: nobody
    start: new address waits
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: the authorization refuses a request with no name
    from: [Q4.24]
```
