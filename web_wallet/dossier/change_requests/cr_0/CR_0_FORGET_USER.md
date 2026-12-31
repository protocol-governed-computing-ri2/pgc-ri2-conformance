# CR_0 · Forget user

## Non-authoritative

> When web_contacts forgets a person, web_wallet forgets them too, so no record links the User_ID to them.
>
> ## Problem statement · Forget user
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
> 1. `Q4.5` **Forget.** When web_contacts forgets a person, it asks web_wallet to forget them. The
>    request holds web_contacts' own reference for the person, and nothing else. The platform finds
>    the user whose contact reference matches. web_wallet erases the reference and moves the user to
>    forgotten. Nobody can then link the User_ID to the person.
> 2. `Q4.6` web_wallet replies "settled", whether or not it knew the person: nothing here names them
>    any more. A repeated request gets the same answer. It refuses anyone but web_contacts with "Not
>    authorized." The reply gives the outcome only.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.7 | Who may ask it to forget, and what does the reply give? | Q4.6 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.17` Forget | web_contacts forgets a person and asks web_wallet to forget them. web_wallet erases its reference for the person and closes their wallets | Delete a user |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.26` Workflow | `DBWF_FORGET_USER` |
> | `Q8.29` Event | settled |
> | `Q8.33` Public name | `wallet.forget` |
> | `Q8.35` Service | `forget`, which web_wallet serves |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.26` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `a1f4e09c` | Settled. The reference is erased, and the three wallets close |
> | `Q10.28` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `5c7d2e81` | Settled. Nothing changes |
> | `Q10.29` `a1f4e09c` enrolled | The wallet operator asks to forget `a1f4e09c` | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Forget user
why: web_contacts forgot a person, so nothing here may name them.

# It starts when web_contacts asks for "forget", giving the reference, and we answer within 1 hour, while the asker goes on.
On its own · web_contacts asks:
  category: Trigger
  starts when:
    member: web_contacts
    request: forget
    fields: [reference]
    answer within: 1 hour
    the asker: goes on
  because: web_contacts forgot the person, and we trust that decision
  from: [Q3.1, Q4.5]

They give:
  user: {is: a user, by: reference, if left out: we refuse, means: web_contacts' own reference for the person}

# The user moves to "forgotten".
# The user's reference is erased.
# "settled" is announced, with the user.
Then, all or nothing:
  category: Action
  moves:
    record: user
    stage: forgotten
  erased:
    record: user
    fields: [reference]
  announced:
    event: settled
    fields: [user]
  examples:
    web_contacts asks to forget a1f4e09c: we erase the reference, and the user's wallets close
  from: [Q4.5, Q6.7, Q6.8, Q8.29, Q10.26]

# They see "web_wallet holds nothing that names this person."
They see:
  category: Response
  says:
    words: "web_wallet holds nothing that names this person."
  from: [Q4.6]

# When we keep no such user, they see "web_wallet holds nothing that names this person."
They see · unknown reference:
  category: Response
  says:
    no such: user
    words: "web_wallet holds nothing that names this person."
  examples:
    5c7d2e81, which we never enrolled: the same answer, and nothing changes
  from: [Q4.6, Q10.28]

# ---- Shared rules that also apply ----
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.forgets:
    title: web_contacts forgets a person, and so do we
    caller: web_contacts
    start: enrolled
    request: {user: a1f4e09c}
    then: settled
    keeps: {reference: nothing, stage: forgotten}
    shows: web_wallet holds nothing that names this person.
    follows: [wallets closed]
    because: nobody can link the User_ID to the person any more
    from: [Q10.26]
  case.not_enrolled:
    title: A person whom we never enrolled gets the same answer
    caller: web_contacts
    start: enrolled
    request: {user: 5c7d2e81}
    then: settled
    shows: web_wallet holds nothing that names this person.
    because: the answer never tells whether we knew the person
    from: [Q10.28]
  case.only_web_contacts:
    title: The wallet operator forgets nobody
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {user: a1f4e09c}
    refused by: no grant
    shows: Not authorized.
    because: only web_contacts asks us to forget
    from: [Q10.29]
  case.asked_again:
    title: A second request to forget gets the same answer
    caller: web_contacts
    start: forgotten
    request: {user: a1f4e09c}
    then: settled
    shows: web_wallet holds nothing that names this person.
    because: nothing here names the person any more
    from: [Q4.6]
  case.after_an_unknown_one:
    title: An unknown person and a known one get the same answer
    caller: web_contacts
    after: [enroll_user/case.enrolls, forget_user/case.not_enrolled]
    request: {user: a1f4e09c}
    then: settled
    keeps: {reference: nothing, stage: forgotten}
    shows: web_wallet holds nothing that names this person.
    follows: [wallets closed]
    because: only this second request changes a user, and the answers do not show it
    from: [Q4.6]
  case.one_of_two:
    title: Forgetting one person leaves everybody else as they were
    caller: web_contacts
    start: two users
    request: {user: 5c7d2e81}
    then: settled
    keeps: {reference: nothing, stage: forgotten}
    follows: [wallets closed]
    because: only this user's wallets close
    from: [Q4.5, Q4.15]
```
