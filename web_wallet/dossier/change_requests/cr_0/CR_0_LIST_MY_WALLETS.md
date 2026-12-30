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

### What the caller does

1. `input.start` · A person who signed in lists their wallets. The platform finds the person's user by web_contacts' reference for them, which web_wallet sees, before the operation runs. The person may give a kind.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `kind` | Kind | Text, compared exactly | No | List every kind | List every kind |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not a person whose reference names a user: the wallet operator, web_contacts, or a person who holds no wallet | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows only the open wallets the person's user holds: at most `setting.list_size`, in the order they opened, each with its kind and stage. It announces `event.my_wallets_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | My wallets listed | Their wallets, each with its kind and stage | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.own_wallets` | – | The person under `a1f4e09c` lists their wallets | `end.listed`: their three wallets, ETH, BTC and USD |
| `case.no_wallet` | – | The person under `5c7d2e81` lists their wallets | `rule.permission` |
| `case.operator_refused` | – | The wallet operator lists their own wallets | `rule.permission` |
| `case.forgotten` | `forget_user/case.forgets` | The person under `a1f4e09c` lists their wallets | `rule.permission` |
