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

### What the caller does

1. `input.start` · When web_contacts forgets a person, it asks web_wallet to forget them. The request holds web_contacts' own reference for the person, and nothing else. web_wallet trusts that decision.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | Contact reference | Text, compared exactly with the user's contact reference | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but web_contacts asks | “Not authorized.” |

### What happens after the checks pass

1. `step.delete` · The platform finds the user whose contact reference matches. web_wallet erases the reference, moves the user to forgotten, and announces `event.settled` with the User_ID.
2. `step.wallets_stay` · The wallets stay on record under the User_ID. `workflow.close_wallets` hears the event and closes them, in a run of its own.
3. `step.reply` · web_wallet replies settled, as `policy.settled` says. A repeated request gets the same answer.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.forgotten` | Settled | “web_wallet holds nothing that names this person.” | The user moves to forgotten, without its contact reference. Its wallets then close |
| `end.not_enrolled` | Settled | “web_wallet holds nothing that names this person.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.forgets` | – | web_contacts asks web_wallet to forget `a1f4e09c` | `end.forgotten`; the three wallets close |
| `case.not_enrolled` | – | web_contacts asks web_wallet to forget `5c7d2e81` | `end.not_enrolled` |
| `case.only_web_contacts` | – | The wallet operator asks to forget `a1f4e09c` | `rule.permission` |
