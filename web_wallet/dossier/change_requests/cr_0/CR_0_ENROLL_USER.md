# CR_0 · Enroll user

## Non-authoritative

> KYC has accepted a person who asked for a wallet, and web_contacts hands web_wallet a reference
> that names nobody to anyone but web_contacts.
>
> ## Problem statement · Enroll user
>
> The [parent](CR_0_PARENT_WEB_WALLET.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Enroll.** KYC accepts a person who asked for a wallet. web_contacts then asks web_wallet
>    to enroll them. The request holds one field, the reference: web_contacts' own reference for the
>    person, which no other member shares.
> 2. `Q4.2` The identity subdomain checks that no user holds the reference (Q5.1). If one
>    does, it refuses with "This person is already enrolled.", and announces nothing.
> 3. `Q4.3` Otherwise it creates a user with a new User_ID, and the user keeps the reference. It
>    announces that the user is enrolled, with the User_ID alone. Its reply to web_contacts gives
>    the outcome and nothing else.
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two users are the same person when their contact references match exactly. The service
> refuses a second user for a reference, so each person holds one User_ID.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.14` Enroll | Create a user, with a new User_ID, for web_contacts' reference | Open a wallet |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_ENROLL_USER` |
> | `Q8.5` Event | user enrolled |
> | `Q8.11` Public name | `wallet.enroll` |
> | `Q8.15` Service | `enroll` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.2` No users | web_contacts enrolls `a1f4e09c` | Enrolled under a new User_ID; three wallets open under it, ETH, BTC and USD |
> | `Q10.3` `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | Refused: "This person is already enrolled." No second wallet |
> | `Q10.4` No users | The wallet operator enrolls `a1f4e09c` | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Enroll user
why: KYC accepted a person who asked for a wallet, so they become our user.

# web_contacts may learn that another user holds the same reference.
Who may learn · web_contacts:
  category: Grant
  may learn:
    who: web_contacts
    another: user
    same: reference
  because: it gave the reference and asked for the enrollment, so it must hear how the request ended
  from: [Q4.2]

# It starts when web_contacts asks for "enroll", giving the reference, and we answer within 1 hour, while the asker goes on.
On its own · web_contacts asks:
  category: Trigger
  starts when:
    member: web_contacts
    request: enroll
    fields: [reference]
    answer within: 1 hour
    the asker: goes on
  because: KYC accepted the person at web_contacts, and we trust that decision
  from: [Q3.1, Q4.1]

They give:
  reference: {is: text, if left out: we refuse, means: web_contacts' own reference for the person}

# The reference must be given.
We check · reference:
  category: Guard
  must be:
    entry: reference
    value: given
  otherwise: "The request holds no reference."
  examples:
    spaces only: refused, and no wallet opens
  from: [Q4.1]

# A new user is saved, at "active", with the reference.
# "user enrolled" is announced, with the user.
Then, all or nothing:
  category: Action
  saved:
    record: user
    stage: active
    fields: [reference]
  announced:
    event: user enrolled
    fields: [user]
  examples:
    web_contacts enrolls a1f4e09c: we keep a new user, and announce them
  from: [Q4.3, Q6.7, Q8.5, Q10.2]

# The answer is "user enrolled".
They see:
  category: Response
  answers:
    words: "user enrolled"
  from: [Q4.3]

# ---- Shared rules that also apply ----
# One user for each person: Two users must never hold the same reference.
# First wallet of each kind: When "user enrolled" is announced, we must open a wallet for each kind within a day.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.enrolls:
    title: web_contacts enrolls a person
    caller: web_contacts
    start: no users
    request: {reference: a1f4e09c}
    then: user enrolled
    keeps: {reference: a1f4e09c, stage: active}
    follows: [BTC wallet opened, ETH wallet opened, USD wallet opened]
    because: KYC accepted the person, and enrollment opens one wallet of each kind
    from: [Q10.2]
  case.enrolled_once:
    title: Nobody is enrolled twice
    caller: web_contacts
    start: enrolled
    request: {reference: a1f4e09c}
    refused by: One user for each person
    shows: This person is already enrolled.
    because: a user holds the reference, so no second set of wallets opens
    from: [Q10.3]
  case.only_web_contacts:
    title: The wallet operator enrolls nobody
    caller: Gomer Adams
    as: the wallet operator
    start: no users
    request: {reference: a1f4e09c}
    refused by: no grant
    shows: Not authorized.
    because: only web_contacts asks for an enrollment
    from: [Q10.4]
  case.second_person:
    title: Each person gets a user and wallets of their own
    caller: web_contacts
    start: enrolled
    request: {reference: 5c7d2e81}
    then: user enrolled
    keeps: {reference: 5c7d2e81, stage: active}
    follows: [BTC wallet opened, ETH wallet opened, USD wallet opened]
    because: no user holds this reference
    from: [Q2.7, Q5.1]
  case.after_forget:
    title: A forgotten person's reference is free again
    caller: web_contacts
    start: forgotten
    request: {reference: a1f4e09c}
    then: user enrolled
    keeps: {reference: a1f4e09c, stage: active}
    follows: [BTC wallet opened, ETH wallet opened, USD wallet opened]
    because: we erased the reference, so nothing links the new user to the forgotten one
    from: [Q4.5, Q6.3]
  case.no_reference:
    title: A request without a reference enrolls nobody
    caller: web_contacts
    start: no users
    request: {reference: "   "}
    refused by: We check · reference
    because: spaces only count as left out, and a user stands for one person
    from: [Q4.1]
```
