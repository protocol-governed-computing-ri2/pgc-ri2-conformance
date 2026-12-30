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

### What the caller does

1. `input.start` · web_contacts asks web_wallet to enroll a person, through the service `enroll`, which the platform relays and names by its sender. The request holds one field, the reference: web_contacts' own reference for the person, which no other member shares.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact_reference` | Reference | Text, kept and compared exactly | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_contacts asks | “Not authorized.” |
| `rule.already_enrolled` | A user already holds the reference, as `policy.one_user` says. Nothing is announced | “This person is already enrolled.” |

### What happens after the checks pass

1. `step.create` · The identity subdomain creates a user with a new User_ID, and the user keeps the reference. It announces `event.user_enrolled` with the User_ID alone. Its reply to web_contacts gives the outcome and nothing else.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.enrolled` | User enrolled | The outcome alone | A new user at active; its three wallets then open |

### Test cases

1. `testing.defaults` · Each case starts independently with no users, unless its setup says otherwise.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.enrolls` | – | web_contacts enrolls `a1f4e09c` | `end.enrolled` under a new User_ID; three wallets open under it, ETH, BTC and USD |
| `case.enrolled_once` | `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | `rule.already_enrolled`. No second wallet |
| `case.only_web_contacts` | – | The wallet operator enrolls `a1f4e09c` | `rule.permission` |
