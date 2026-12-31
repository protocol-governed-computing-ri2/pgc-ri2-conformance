# CR_1 · Accept KYC

## Non-authoritative

> The administrator accepts KYC, and web_wallet enrolls the person.
>
> ## Problem statement · Accept KYC
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Accept KYC.** The contacts administrator reviews a registered person who wants a
>    wallet, outside the service. When the review passes, the administrator accepts KYC for the
>    contact and records the KYC grounds: a short note of what the review checked. The contact moves
>    to KYC accepted.
> 2. `Q4.2` In the same commit, web_contacts asks web_wallet to enroll the person. The request holds
>    web_contacts' own reference for the person, and nothing else. web_wallet gives the person a
>    User_ID and opens their three wallets. web_contacts never learns the User_ID.
> 3. `Q4.6` Only the contacts administrator accepts KYC. web_contacts refuses anyone else with "Not
>    authorized."
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.1` The contact's stage gains one value, KYC accepted. Accept KYC writes the KYC grounds,
>    which `CR_0` declared and nothing wrote until now. Forget still erases them.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Accept KYC announces "KYC accepted", which carries the contact. Nobody hears it yet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which event does the change announce, and who hears it? | Q7.1 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_ACCEPT_KYC` |
> | `Q8.2` Event | "KYC accepted" |
> | `Q8.3` Public name | `contacts.accept_kyc` |
> | `Q8.4` Service | `enroll`, which web_wallet serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflow, event, public name and service? | Q8.1 to Q8.4 |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.2` Bachi Peachy registered | The administrator accepts KYC, with the grounds "passport checked" | KYC accepted; an enrollment request to web_wallet |
> | `Q10.3` Bachi Peachy registered | Bachi Peachy accepts her own KYC | Refused: "Not authorized." |
> | `Q10.24` Bhash Ganti, the administrator, registered | The administrator accepts their own KYC | Refused: "You may not decide your own KYC. Ask another administrator." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Accept KYC
why: The administrator accepts KYC, and web_wallet enrolls the person.

# The contacts administrator may accept KYC for anyone.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: accept KYC
    for: anyone
  because: only the administrator reviews a person's identity, outside the service
  from: [Q4.1, Q4.6]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}
  KYC grounds: {is: text, if left out: we refuse, means: a short note of what the KYC review checked}

# The KYC grounds must be given.
We check · KYC grounds:
  category: Guard
  must be:
    entry: KYC grounds
    value: given
  otherwise: "Please enter the KYC grounds."
  examples:
    spaces only: refused
  from: [Q4.1]

# The contact must be at "registered".
We check · registered:
  category: Guard
  must be at:
    record: contact
    stages: [registered]
  otherwise: "Only a registered person's KYC is decided."
  from: [Q4.1]

# The contact moves to "KYC accepted", and keeps the KYC grounds.
# "KYC accepted" is announced, with the contact.
# The service enroll from web_wallet is asked for, with the reference.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: KYC accepted
    keeps: [KYC grounds]
  announced:
    event: KYC accepted
    fields: [contact]
  asked:
    service: the service enroll from web_wallet
    fields: [reference]
  from: [Q4.1, Q4.2, Q6.1, Q7.1, Q8.2, Q8.4]

# They see "KYC is accepted. web_wallet opens the person's wallets."
They see:
  category: Response
  says:
    words: "KYC is accepted. web_wallet opens the person's wallets."

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Reference: A reference stands for one contact. Each other domain gets its own, and only we can tell which contact it names.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# Nobody decides their own KYC: Nobody may accept KYC for a contact or reject KYC for a contact for themselves.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.administrator_accepts:
    title: The administrator accepts KYC
    caller: Bhash Ganti
    as: the contacts administrator
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: passport checked}
    then: KYC accepted
    keeps: {stage: KYC accepted, KYC grounds: passport checked}
    because: the person is registered, and the administrator runs KYC
    from: [Q10.2]
  case.person_may_not_accept:
    title: Only the administrator accepts KYC
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: passport checked}
    refused by: no grant
    because: only the administrator runs KYC
    from: [Q10.3]
  case.own_kyc:
    title: An administrator never accepts their own KYC
    caller: Bhash Ganti
    as: the contacts administrator
    start: administrator contact
    request: {contact: owner@omnibachi.org, KYC grounds: passport checked}
    refused by: Nobody decides their own KYC
    because: nobody decides about themselves
    from: [Q10.24]
  case.waiting_address_decides_nothing:
    title: A waiting address makes no contact the administrator's own
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.administrators_address_waits]
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: passport checked}
    then: KYC accepted
    keeps: {stage: KYC accepted, KYC grounds: passport checked}
    because: the contact is Bachi Peachy's until somebody proves the new address, so the administrator decides
    from: [Q4.24]
  case.notice_waits:
    title: Nobody accepts KYC for a person who is not registered yet
    caller: Bhash Ganti
    as: the contacts administrator
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: passport checked}
    refused by: We check · registered
    because: the notice has not reached the person
    from: [Q4.1]
  case.blank_grounds:
    title: KYC grounds of spaces only are no grounds
    caller: Bhash Ganti
    as: the contacts administrator
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: "   "}
    refused by: We check · KYC grounds
    because: spaces only count as left out, and a decision keeps its grounds
    from: [Q4.1]
```
