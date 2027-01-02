# CR_1 · Reject KYC

## Non-authoritative

> The administrator rejects KYC, and web_wallet hears nothing.
>
> ## Problem statement · Reject KYC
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
> 1. `Q4.7` **Reject KYC.** The contacts administrator reviews a registered person who wants a wallet,
>    outside the service. When the review fails, the administrator rejects KYC for the contact and
>    records the KYC grounds. The contact moves to KYC rejected, and web_wallet hears nothing.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.5` The contact's stage gains one value, KYC rejected. Reject KYC writes the KYC grounds, and
>    forget still erases them.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.5` Workflow | `DBWF_REJECT_KYC` |
> | `Q8.7` Event | "KYC rejected" |
> | `Q8.9` Public name | `contacts.reject_kyc` |
>
> ### Q10 · Can you give examples?
>
> `Q10.6` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.7` Bachi Peachy registered | The administrator rejects KYC, with the grounds "document expired" | KYC rejected |
> | `Q10.8` Bachi Peachy registered | Bachi Peachy rejects her own KYC | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Reject KYC
why: The administrator rejects KYC, and web_wallet hears nothing.

# The contacts administrator may reject KYC for anyone.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: reject KYC
    for: anyone
  because: only the administrator reviews a person's identity, outside the service
  from: [Q4.7]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}
  KYC grounds: {is: text, if left out: we refuse, means: a short note of what the KYC review found}

# The KYC grounds must be given.
We check · KYC grounds:
  category: Guard
  must be:
    entry: KYC grounds
    value: given
  otherwise: "Please enter the KYC grounds."
  examples:
    spaces only: refused
  from: [Q4.7]

# The contact must be at "registered".
We check · registered:
  category: Guard
  must be at:
    record: contact
    stages: [registered]
  otherwise: "Only a registered person's KYC is decided."
  from: [Q4.7]

# The contact moves to "KYC rejected", and keeps the KYC grounds.
# "KYC rejected" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: KYC rejected
    keeps: [KYC grounds]
  announced:
    event: KYC rejected
    fields: [contact]
  from: [Q4.7, Q6.5, Q8.7]

# They see "KYC is rejected. The person gets no wallet."
They see:
  category: Response
  says:
    words: "KYC is rejected. The person gets no wallet."

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# Nobody decides their own KYC: Nobody may accept KYC for a contact or reject KYC for a contact for themselves.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.administrator_rejects:
    title: The administrator rejects KYC
    caller: Bhash Ganti
    as: the contacts administrator
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: document expired}
    then: KYC rejected
    keeps: {stage: KYC rejected, KYC grounds: document expired}
    because: the person is registered, and the administrator runs KYC
    from: [Q10.7]
  case.person_may_not_reject:
    title: Only the administrator rejects KYC
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: document expired}
    refused by: no grant
    because: only the administrator runs KYC
    from: [Q10.8]
  case.own_kyc:
    title: An administrator never rejects their own KYC
    caller: Bhash Ganti
    as: the contacts administrator
    start: administrator contact
    request: {contact: owner@omnibachi.org, KYC grounds: passport checked}
    refused by: Nobody decides their own KYC
    because: nobody decides about themselves
    from: [Q4.24]
  case.already_accepted:
    title: Nobody rejects KYC after it is accepted
    caller: Bhash Ganti
    as: the contacts administrator
    start: KYC accepted
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: document expired}
    refused by: We check · registered
    because: web_wallet is already asked to enroll the person
    from: [Q4.7]
  case.blank_grounds:
    title: KYC grounds of spaces only are no grounds
    caller: Bhash Ganti
    as: the contacts administrator
    start: registered
    request: {contact: bachi.peachy@omnibachi.org, KYC grounds: "   "}
    refused by: We check · KYC grounds
    because: spaces only count as left out, and a decision keeps its grounds
    from: [Q4.7]
```
