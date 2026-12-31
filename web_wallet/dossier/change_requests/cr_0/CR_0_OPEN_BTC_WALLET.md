# CR_0 · Open BTC wallet

## Non-authoritative

> Every enrolled user needs a BTC wallet, and nobody has to ask for it.
>
> ## Problem statement · Open BTC wallet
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
> None of its own.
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
> | `Q8.18` Workflow | `DBWF_OPEN_BTC_WALLET` |
> | `Q8.21` Event | BTC wallet opened |
> | `Q8.24` Public name | `wallet.open_btc` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.15` `a1f4e09c` enrolled | The wallet operator opens a BTC wallet through `wallet.open_btc` | Opened; the User_ID holds four wallets |
> | `Q10.18` `a1f4e09c` enrolled | web_contacts opens a BTC wallet through `wallet.open_btc` | Refused: "Not authorized." |
> | `Q10.21` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind USD through `wallet.open_btc` | Refused: "This operation opens only BTC wallets." |
> | `Q10.32` No users | The wallet operator asks to open BTC wallet for the User_ID `nobody`, of kind BTC | Refused: "No user has this User_ID." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Open BTC wallet
why: Every enrolled user needs a BTC wallet, and nobody has to ask for it.

# It works as Open USD wallet does, with BTC in place of USD:
#   The wallet operator may open a BTC wallet.
#   It starts when "user enrolled" is announced.
#   The kind must be BTC.
#   The user must be at "active".
#   A new wallet is saved, at "open", with the user and the kind.
#   "BTC wallet opened" is announced, with the wallet.
#   They see "The BTC wallet is open."
works as:
  workflow: Open USD wallet
  with: BTC
  in place of: USD

# ---- Shared rules that also apply ----
# Nobody opens or closes their own wallet: Nobody may open a wallet or close a wallet for themselves.
# First wallet of each kind: When "user enrolled" is announced, we must open a wallet for each kind within a day.
# With every workflow: No reference in an announcement · No record is deleted · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
```
