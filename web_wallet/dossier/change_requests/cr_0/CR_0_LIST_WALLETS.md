# CR_0 · List wallets

## Non-authoritative

> The wallet operator sees which wallets exist, by User_ID and never by person.
>
> ## Problem statement · List wallets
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
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.9` List wallets | The wallet operator | The service shows the open wallets of the User_ID the operator gives, or every open wallet when they give none: at most 100, in the order they opened, each with its wallet address, kind and User_ID. It announces that the wallets are listed | See Q4.10 |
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
> | `Q8.4` Workflow | `DBWF_LIST_WALLETS` |
> | `Q8.8` Event | wallets listed |
> | `Q8.14` Public name | `wallet.list` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.11` `a1f4e09c` enrolled | The wallet operator lists the wallets | Three wallets, each with its kind and User_ID |
> | `Q10.12` `a1f4e09c` enrolled | web_contacts lists the wallets | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The wallet operator may give a User_ID. Without one, the list holds every wallet.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `user` | User_ID | Text, compared exactly | No | List every wallet | List every wallet |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the wallet operator asks | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows the wallets of the User_ID given, or every wallet when none is given: at most `setting.list_size`, in the order they opened, each with its wallet address, kind and User_ID. It announces `event.wallets_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Wallets listed | The wallets, each with its wallet address, kind and User_ID | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with `a1f4e09c` enrolled, so its User_ID holds three wallets.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.operator_lists` | – | The wallet operator lists the wallets | `end.listed`: three wallets, each with its kind and User_ID |
| `case.only_operator` | – | web_contacts lists the wallets | `rule.permission` |
