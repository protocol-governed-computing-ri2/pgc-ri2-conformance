# CR_0 · Forget contact

## Non-authoritative

> A person leaves for good, or the administrator removes a contact. Nobody can undo it.
>
> ## Problem statement · Forget contact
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
> | `Q4.22` Forget | A person, for their own contact; the administrator, for any | The service deletes the contact, so its registration email is free again. It announces "contact forgotten" | See Q4.24 |
>
> 1. `Q4.44` **Forget.** A person, or the contacts administrator, forgets a contact at every stage but
>    deleted: registered, awaiting notice, notice failed or notice uncertain. The contact is deleted,
>    and its names and addresses are erased.
> 2. `Q4.45` A notice that waits for a forgotten contact finds no contact. web_contacts gives no
>    address for it, and a late reply about it changes nothing. The federation's case SF-17 shows
>    the late reply.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.10 | At which stages may a person be forgotten, and what happens to a notice that waits for them? | Q4.44, Q4.45 |
>
> ### Q5 · When are two the same?
>
> `Q5.3` Forgetting deletes a contact, so its addresses are free again.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.16` **How a record ends.** Forget deletes the contact. Its registration email and current email
> are free again, and its contact id is never given again.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.20` Forget | Delete a contact for good, which frees its addresses | Erase some fields |
>
> 1. `Q6.31` The contact's stages stay the same. Forget leaves each of them for deleted.
> 2. `Q6.32` web_mail_client keeps nothing about a person (as its own `CR_0` says), and its trail
>    holds only web_contacts' reference, which no one can resolve once the contact is deleted. So
>    forgetting asks no other member to forget. The first member that keeps something about a
>    person, web_wallet's identity, adds that request.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.6 | How does a record end? | Q6.16 |
> | C6.11 | Which stages does forget leave, and does another member keep anything to forget? | Q6.31, Q6.32 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.5` Workflow | `DBWF_FORGET_CONTACT` |
> | `Q8.11` Event | "contact forgotten" |
> | `Q8.20` Public name | `contacts.forget` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.22` Bachi Peachy registered | Bachi Peachy asks to be forgotten | Deleted |
> | `Q10.23` Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | Refused: "Not authorized." |
> | `Q10.25` Gomer registered | Bhash, as the administrator, forgets Gomer's contact | Deleted |
>
> `Q10.47` The examples use the cast of Q10.1.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.48` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | Contact forgotten |
> | `Q10.49` Bachi Peachy's notice failed | The administrator forgets her | Contact forgotten |
> | `Q10.50` Bachi Peachy's notice uncertain | The administrator forgets her | Contact forgotten |
> | `Q10.52` Bachi Peachy registered, then changed her email to `bachi.peachy+new@omnibachi.org` | The administrator forgets her | Contact forgotten |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Forget contact
why: A person leaves for good, or the administrator removes a contact. Nobody can undo it.

# A person may forget a contact only when they signed in with its current email.
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: forget a contact
    signed in with: current email
  because: every person may ask to be forgotten
  from: [Q3.1, Q3.4, Q4.22, Q4.44]

# The contacts administrator may forget a contact for anyone, themselves included.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: forget a contact
    for: anyone, themselves included
  because: every person may ask to be forgotten, and the administrator is one
  from: [Q3.2, Q3.10, Q4.22, Q4.44]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# The contact moves to "deleted".
# Everything it holds is erased.
# "contact forgotten" is announced, with the contact.
Then, all or nothing:
  category: Action
  moves:
    record: contact
    stage: deleted
  erased:
    what: everything it holds
  announced:
    event: contact forgotten
    fields: [contact]
  examples:
    Bachi Peachy is forgotten: her addresses are free again, and nobody gets her contact id
  from: [Q4.22, Q4.44, Q5.3, Q6.16, Q6.31, Q8.11]

# They see "The contact is deleted."
They see:
  category: Response
  says:
    words: "The contact is deleted."
  from: [Q4.22]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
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
    keeps: nothing
    because: a person may ask to be forgotten
    from: [Q10.22]
  case.unnamed_caller:
    title: A caller the platform cannot name may not forget a contact
    caller: nobody
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: the authorization refuses a request with no name
    from: [Q10.23]
  case.unknown_contact:
    title: Nobody learns that an address to forget has no contact
    caller: Bachi Peachy
    start: one contact
    request: {contact: liam.adams@omnibachi.org}
    refused by: no such contact
    because: the answer is the one another person's contact gets
    from: [Q4.24]
  case.administrator_forgets:
    title: The administrator forgets a contact
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wallet_left_out, complete_registration/case.gomer_notice_sent]
    request: {contact: gomer.adams@omnibachi.org}
    then: contact forgotten
    keeps: nothing
    because: the administrator may forget any contact
    from: [Q10.25]
  case.notice_waits:
    title: A person is forgotten while the notice waits
    caller: Bachi Peachy
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps: nothing
    because: a person may be forgotten at every stage
    from: [Q10.48]
  case.notice_failed:
    title: The administrator forgets a contact whose notice failed
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, fail_notice/case.notice_not_sent]
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps: nothing
    because: a failed notice holds no person back from being forgotten
    from: [Q10.49]
  case.notice_uncertain:
    title: The administrator forgets a contact whose notice is uncertain
    caller: Bhash Ganti
    as: the contacts administrator
    after: [register_contact/case.wants_wallet, mark_notice_uncertain/case.answer_lost]
    request: {contact: bachi.peachy@omnibachi.org}
    then: contact forgotten
    keeps: nothing
    because: an uncertain notice holds no person back from being forgotten
    from: [Q10.50]
  case.changed_email:
    title: The administrator forgets a person who changed their email
    caller: Bhash Ganti
    as: the contacts administrator
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org}
    then: contact forgotten
    keeps: nothing
    because: the administrator may forget any contact
    from: [Q10.52]
  case.former_address:
    title: A former address opens nothing
    caller: Bachi Peachy
    start: email changed
    request: {contact: bachi.peachy+new@omnibachi.org}
    refused by: Who may · person
    because: after a change, only the current email makes a contact theirs
    from: [Q3.4]
```
