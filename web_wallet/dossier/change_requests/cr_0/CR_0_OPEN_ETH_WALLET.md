# CR_0 · Open ETH wallet

## Non-authoritative

> Every enrolled user needs a ETH wallet, and nobody has to ask for it.
>
> ## Problem statement · Open ETH wallet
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
> | `Q8.17` Workflow | `DBWF_OPEN_ETH_WALLET` |
> | `Q8.20` Event | ETH wallet opened |
> | `Q8.23` Public name | `wallet.open_eth` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.14` `a1f4e09c` enrolled | The wallet operator opens an ETH wallet through `wallet.open_eth` | Opened; the User_ID holds four wallets |
> | `Q10.17` `a1f4e09c` enrolled | web_contacts opens an ETH wallet through `wallet.open_eth` | Refused: "Not authorized." |
> | `Q10.20` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_eth` | Refused: "This operation opens only ETH wallets." |
> | `Q10.31` No users | The wallet operator asks to open ETH wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Open ETH wallet
why: Every enrolled user needs an ETH wallet, and nobody has to ask for it.

# It works as Open USD wallet does, with ETH in place of USD:
#   The wallet operator may open an ETH wallet.
#   It starts when "user enrolled" is announced.
#   The kind must be ETH.
#   The user must be at "active".
#   A new wallet is saved, at "open", with the user and the kind.
#   "ETH wallet opened" is announced, with the wallet.
#   They see "The ETH wallet is open."
works as:
  workflow: Open USD wallet
  with: ETH
  in place of: USD

# ---- Shared rules that also apply ----
# Nobody opens or closes their own wallet: Nobody may open a wallet or close a wallet for themselves.
# First wallet of each kind: When "user enrolled" is announced, we must open a wallet for each kind within a day.
# With every workflow: No record is deleted · No reference in an announcement · Nobody starts a workflow without a grant · Nobody sees a contact reference.
```

### Test cases

```yaml
cases:
```
