# CR_0 · Give address

## Non-authoritative

> web_mail_client learns the address only to send a pending notice.
>
> ## Problem statement · Give address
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
> 1. `Q4.30` **Give the address.** web_mail_client asks for the address under that reference.
>    web_contacts finds the contact the reference names, and gives its current email only while the
>    contact awaits its notice. web_mail_client keeps the address nowhere.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.43` The address service's wait | 30 seconds |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.27` web_contacts gives the address only to web_mail_client's run that sends the notice. No trail
> entry, reply, event or evidence record holds it.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.27` Workflow | `DBWF_GIVE_ADDRESS` |
> | `Q8.33` Event | "address given" |
> | `Q8.35` Service | `address`, which web_contacts serves |
> | `Q8.41` Public name | `contacts.give_address` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.42` Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email |
> | `Q10.43` Bachi Peachy registered | web_mail_client asks for her address | Refused, notice not pending |
> | `Q10.44` Bachi Peachy registered, awaiting notice | The administrator asks for her address | Refused: "Not authorized." |
> | `Q10.51` Bachi Peachy forgotten while her notice waits | web_mail_client asks for her address | Refused, notice not pending |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Give address
why: web_mail_client learns the address only to send a pending notice.

# web_mail_client may learn the current email of any contact.
Who may learn · web_mail_client:
  category: Grant
  may learn:
    who: web_mail_client
    what: [current email]
    of: any contact
  because: the notice needs the person's address when web_mail_client sends it
  from: [Q3.6, Q4.30, Q6.14, Q6.27, Q6.34]

# It starts when web_mail_client asks for "address", giving the reference, and we answer within 30 seconds, while the asker waits.
On its own · web_mail_client asks:
  category: Trigger
  starts when:
    member: web_mail_client
    request: address
    fields: [reference]
    answer within: 30 seconds
    the asker: waits
  because: web_mail_client sends the notice we asked for, to the address we hold
  from: [Q3.6, Q3.7, Q4.30, Q4.43, Q8.35]

They give:
  contact: {is: a contact, by: reference, if left out: we refuse}

# The contact must be at "awaiting notice".
We check · pending notice:
  category: Guard
  must be at:
    record: contact
    stages: [awaiting notice]
  otherwise: "notice not pending"
  examples:
    a contact whom we forgot while the notice waited: refused
  from: [Q4.30, Q4.45, Q9.16]

# "address given" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: address given
  from: [Q4.30, Q8.33]

# The answer is the contact's current email.
They see · current email:
  category: Response
  answers:
    value: the contact's current email
  from: [Q4.30, Q9.16]

# ---- Shared rules that also apply ----
# Reference: A reference stands for one contact. Each other domain gets its own, and only we can tell which contact it names.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.pending_notice:
    title: web_mail_client gets the address of a pending notice
    caller: web_mail_client
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    then: address given
    learns: bachi.peachy@omnibachi.org
    because: the contact awaits its notice
    from: [Q10.42]
  case.notice_settled:
    title: No address once the notice settled
    caller: web_mail_client
    start: registered
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: We check · pending notice
    because: web_contacts gives the address only for a pending notice
    from: [Q10.43]
  case.administrator_may_not_ask:
    title: Only web_mail_client gets an address
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: no grant
    because: only web_mail_client asks for an address
    from: [Q10.44]
  case.forgotten_person:
    title: No address for a forgotten person
    caller: web_mail_client
    after: [register_contact/case.wants_wallet, forget_contact/case.notice_waits]
    request: {contact: the contact of register_contact/case.wants_wallet}
    refused by: We check · pending notice
    because: the contact is deleted, so no notice is pending for it
    from: [Q10.51]
```
