# CR_0 · List my wallets

## Non-authoritative

> A person who signed in sees their own wallets, and never another person's.
>
> ## Problem statement · List my wallets
>
> The [parent](CR_0_PARENT_WEB_WALLET.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.3` A person who holds wallets | Lists their own wallets | See another person's wallets, or learn which contact a reference names |
>
> `Q3.5` A person signs in once, with a link mailed to their address. When they open web_wallet's
> pages, the platform asks web_contacts for web_wallet's reference for them, and web_wallet sees
> them only under that reference. web_wallet never learns their name or email address.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.2 | Who sees their own wallets, and how does web_wallet know them? | Q3.3, Q3.5 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.16` **List my wallets.** A person who signed in lists their wallets. The platform finds
>    the person's user by the reference web_wallet sees, and the list shows only the open wallets
>    that user holds: at most 100, in the order they opened, each with its kind and stage. The
>    person may ask for one kind. The wallet subdomain reads only wallets. The platform resolves
>    the person to their user through the identity subdomain's record before the operation runs, so
>    no wallet workflow reads a reference.
> 2. `Q4.17` A person whose reference names no user is refused with "Not authorized." So is anyone
>    else who is not a person: the wallet operator and web_contacts.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.4 | What does a person see, and who is refused? | Q4.16, Q4.17 |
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
> | `Q8.2` Workflow | `DBWF_LIST_MY_WALLETS` |
> | `Q8.28` Event | my wallets listed |
> | `Q8.31` Actor | `DBAC_PERSON` |
> | `Q8.32` Public name | `wallet.my_wallets` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.23` `a1f4e09c` enrolled | The person under `a1f4e09c` lists their wallets | Their three wallets, ETH, BTC and USD |
> | `Q10.24` `a1f4e09c` enrolled | The person under `5c7d2e81`, who holds no wallet, lists their wallets | Refused: "Not authorized." |
> | `Q10.25` `a1f4e09c` enrolled | The wallet operator lists their own wallets as a person would | Refused: "Not authorized." |
> | `Q10.27` `a1f4e09c` forgotten | The person under `a1f4e09c` lists their wallets | Refused: "Not authorized." |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.2 | Which successes and refusals show a person's own wallets, with real values? | Q10.23 to Q10.25 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: List my wallets
why: A person who signed in sees their own wallets, and never another person's.

# A person may list their own wallets only as a user at "active".
Who may · person:
  category: Grant
  may:
    who: a person
    workflow: list their own wallets
    as: user
    at: active
  because: a person sees only the wallets that their own user holds
  examples:
    the person under a1f4e09c, who is enrolled: their three wallets
    the person under 5c7d2e81, whom no user names: refused
  from: [Q3.3, Q4.16, Q4.17, Q6.19]

They give:
  kind: {is: text, if left out: nothing, means: "the kind to list, or nothing for every kind"}

# "my wallets listed" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: my wallets listed
  from: [Q7.1, Q8.28]

# They see the own wallet card of each wallet that belongs to them, at "open", narrowed by the kind they give, the oldest first.
They see:
  category: Response
  sees:
    card: own wallet card
    of each: wallet
    belonging to: them
    stages: [open]
    narrowed by: [kind]
    order: the oldest first
  from: [Q4.16, Q6.19]

# ---- Shared rules that also apply ----
# Own wallet card: The own wallet card shows: kind, stage.
# Most wallets in a list: A list must never show more than 100 wallets.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
  case.own_wallets:
    title: A person lists their own wallets
    caller: Bachi Peachy
    known as: a1f4e09c
    start: enrolled
    request: {}
    then: my wallets listed
    learns: [{kind: BTC, stage: open}, {kind: ETH, stage: open}, {kind: USD, stage: open}]
    because: enrollment opened these three for them
    from: [Q10.23]
  case.no_wallet:
    title: A person who is not enrolled is refused
    caller: Bachi
    known as: 5c7d2e81
    start: enrolled
    request: {}
    refused by: Who may · person
    shows: Not authorized.
    because: no user holds the reference that web_contacts gives for them
    from: [Q10.24]
  case.operator_refused:
    title: The wallet operator, in that role, has no wallets of their own to list
    caller: Gomer Adams
    as: the wallet operator
    start: enrolled
    request: {}
    refused by: no grant
    shows: Not authorized.
    because: a person lists their wallets as themselves, and never in a role
    from: [Q10.25]
  case.forgotten:
    title: A forgotten person is refused
    caller: Bachi Peachy
    known as: a1f4e09c
    start: forgotten
    request: {}
    refused by: Who may · person
    shows: Not authorized.
    because: no user holds their reference any more
    from: [Q10.27]
  case.web_contacts_refused:
    title: web_contacts lists nobody's wallets
    caller: web_contacts
    start: enrolled
    request: {}
    refused by: no grant
    shows: Not authorized.
    because: web_contacts never learns which wallet a person holds
    from: [Q4.17]
  case.two_people:
    title: Of two people, the first sees their four wallets
    caller: Bachi Peachy
    known as: a1f4e09c
    after: [enroll_user/case.enrolls, enroll_user/case.second_person, open_wallet/case.another_wallet]
    request: {}
    then: my wallets listed
    learns: [{kind: BTC, stage: open}, {kind: ETH, stage: open}, {kind: USD, stage: open}, {kind: ETH, stage: open}]
    because: the wallet operator opened a fourth for them, and the other person's stay out of the list
    from: [Q4.16, Q6.19]
  case.the_other_person:
    title: Of two people, the second sees their three wallets
    caller: Bachi
    known as: 5c7d2e81
    after: [enroll_user/case.enrolls, enroll_user/case.second_person, open_wallet/case.another_wallet]
    request: {}
    then: my wallets listed
    learns: [{kind: BTC, stage: open}, {kind: ETH, stage: open}, {kind: USD, stage: open}]
    because: the fourth wallet is the first person's
    from: [Q4.16, Q6.19]
  case.one_kind:
    title: A person asks for one kind
    caller: Bachi Peachy
    known as: a1f4e09c
    after: [enroll_user/case.enrolls, enroll_user/case.second_person, open_wallet/case.another_wallet]
    request: {kind: ETH}
    then: my wallets listed
    learns: [{kind: ETH, stage: open}, {kind: ETH, stage: open}]
    because: they hold two ETH wallets
    from: [Q4.16]
```
