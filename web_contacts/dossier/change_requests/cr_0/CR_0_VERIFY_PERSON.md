# CR_0 · Verify person

## Non-authoritative

> Before another member serves someone, it asks web_contacts whether that person is registered,
> and learns nothing more.
>
> ## Problem statement · Verify person
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.3` web_fun, another member domain | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |
>
> ### Q4 · How does the interaction start and end?
>
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.23` Verify | web_fun | The service answers yes or no, and nothing else: yes when a registered contact has this current email. A missing, blank or unknown address, or a forgotten contact's, answers no. It announces "person verified" | See Q4.24 |
>
> 1. `Q4.37` **Verify** answers yes only for a registered contact. It answers no while the notice
>    waits, after it fails, and while it is uncertain.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.50` The registration service's wait | 30 seconds |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.5 | How does another member check that a caller is registered, and what does it learn? | Q4.23 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.23` Verify | Answer another member whether a caller is registered | View |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.6` Workflow | `DBWF_VERIFY_PERSON` |
> | `Q8.12` Event | "person verified" |
> | `Q8.15` Actor | `DBAC_WEB_FUN` |
> | `Q8.21` Public name | `contacts.verify` |
> | `Q8.45` Service | `registration`, which web_contacts serves |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.26` Bachi Peachy registered | web_fun verifies `bachi.peachy@omnibachi.org` | Registered |
> | `Q10.27` No contacts | web_fun verifies `liam.adams@omnibachi.org` | Not registered |
> | `Q10.28` Bachi Peachy registered | Bachi Peachy verifies `bachi.peachy@omnibachi.org` | Refused: "Not authorized." Only a member domain verifies |
> | `Q10.29` Bachi Peachy registered | web_fun verifies an address of spaces only | Not registered |
> | `Q10.45` Bachi Peachy registered, awaiting notice | A member verifies `bachi.peachy@omnibachi.org` | Not registered |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Verify person
why: Before another domain serves someone, it asks whether that person is registered, and learns nothing more.

# It starts when web_fun asks for "registration", giving the current email, and we answer within 30 seconds, while the asker waits.
On its own · web_fun asks:
  category: Trigger
  starts when:
    member: web_fun
    request: registration
    fields: [current email]
    answer within: 30 seconds
    the asker: waits
  because: web_fun serves only a registered person, and web_contacts alone knows who is registered
  from: [Q3.3, Q4.23, Q4.50, Q8.45]

They give:
  contact: {is: a contact, by: current email, if left out: nothing}

# "person verified" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: person verified
  from: [Q4.23, Q8.12]

# The answer is whether the contact is at "registered".
They see · registered:
  category: Response
  answers:
    value: whether the contact is at "registered"
  examples:
    an address that nobody registered: "no"
    a contact whose notice waits, failed or is uncertain: "no"
  from: [Q4.23, Q4.37]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# With every workflow: Registration email never changes · Nothing personal in an announcement · Nobody starts a workflow without a grant · KYC grounds and wallet address stay hidden.
```

### Test cases

```yaml
cases:
  case.registered:
    title: A member verifies a registered person
    caller: web_fun
    start: registered
    request: {contact: bachi.peachy@omnibachi.org}
    then: person verified
    learns: "yes"
    because: a registered contact has the address
    from: [Q10.26]
  case.not_registered:
    title: A member verifies a person who is not registered
    caller: web_fun
    start: no contacts
    request: {contact: liam.adams@omnibachi.org}
    then: person verified
    learns: "no"
    because: the answer is not registered, and the member refuses Liam
    from: [Q10.27]
  case.only_web_fun:
    title: Only web_fun verifies a person
    caller: Bachi Peachy
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: only web_fun asks whether a person is registered
    from: [Q10.28]
  case.blank_address:
    title: A member verifies an address of spaces only
    caller: web_fun
    start: one contact
    request: {contact: "   "}
    then: person verified
    learns: "no"
    because: the answer is not registered; an empty address matches nobody
    from: [Q10.29]
  case.notice_waits:
    title: Verify answers no while the notice waits
    caller: web_fun
    start: one contact
    request: {contact: bachi.peachy@omnibachi.org}
    then: person verified
    learns: "no"
    because: the answer is not registered while the notice waits
    from: [Q10.45]
```
