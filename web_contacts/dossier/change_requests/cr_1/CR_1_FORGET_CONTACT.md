# CR_1 · Forget contact

## Non-authoritative

> A forget now reaches every member that keeps a record about the person.
>
> ## Problem statement · Forget contact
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
> `Q4.25` **What forget leaves.** Forget erases the contact's names, every email address, the KYC
> grounds and the wallet address. The addresses are free again. The contact keeps its id, its web
> wallet choice and the stage forgotten, which takes the place of deleted, and none of them names
> the person. The person reads "The contact is forgotten."
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.15` web_mail_client keeps no record about a person, so web_contacts asks it nothing.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.16` Forget | Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them | Erase some fields |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.4` Bachi Peachy at KYC accepted | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.10` Bachi Peachy at KYC rejected | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.20` Bachi Peachy a wallet holder | Bachi Peachy asks to be forgotten | Contact forgotten; a forget request to web_wallet, and one to web_shop |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Forget contact

# The contact moves to "forgotten".
# The contact's names, contact details, identity check and wallet link are erased.
# "contact forgotten" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: forgotten
  erased:
    record: contact
    fields: [names, contact details, identity check, wallet link]
  announced:
    event: contact forgotten
    fields: [contact]
  examples:
    Bachi Peachy is forgotten: >-
      her addresses are free again. We keep her contact id, the web wallet choice and the stage
  from: [Q4.25, Q6.16]

# They see "The contact is forgotten."
They see:
  category: Response
  says:
    words: "The contact is forgotten."
  from: [Q4.25]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.person_forgets:
    title: A person asks to be forgotten
    caller: Bachi Peachy
    start: registered
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a person may ask to be forgotten
    from: [Q4.25]
  case.administrator_forgets:
    title: The administrator forgets a contact
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wallet_left_out, complete_registration/case.gomer_notice_sent]
    request: {contact: gomer.adams@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: the administrator may forget any contact
    from: [Q4.25]
  case.notice_waits:
    title: A person is forgotten while the notice waits
    caller: Bachi Peachy
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a person may be forgotten at every stage
    from: [Q4.25]
  case.notice_failed:
    title: The administrator forgets a contact whose notice failed
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, fail_notice/case.notice_not_sent]
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a failed notice holds no person back from being forgotten
    from: [Q4.25]
  case.notice_uncertain:
    title: The administrator forgets a contact whose notice is uncertain
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, mark_notice_uncertain/case.answer_lost]
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: an uncertain notice holds no person back from being forgotten
    from: [Q4.25]
  case.changed_email:
    title: The administrator forgets a person who changed their email
    caller: Bhash Ganti
    as: the contacts administrator
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: the administrator may forget any contact
    from: [Q4.25]
  case.kyc_accepted:
    title: A person at KYC accepted is forgotten
    caller: Bachi Peachy
    start: KYC accepted
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a person may be forgotten at every stage
    from: [Q10.4]
  case.kyc_rejected:
    title: A person at KYC rejected is forgotten
    caller: Bachi Peachy
    start: KYC rejected
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a person may be forgotten at every stage
    from: [Q10.10]
  case.wallet_holder:
    title: A wallet holder is forgotten, and web_wallet is asked to forget them
    caller: Bachi Peachy
    start: wallet holder
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps:
      stage: forgotten
      first name: nothing
      last name: nothing
      current email: nothing
      waiting email: nothing
      registration email: nothing
      KYC grounds: nothing
    follows: [web_shop asked, web_wallet asked]
    because: a person may be forgotten at every stage
    from: [Q10.20]
```
