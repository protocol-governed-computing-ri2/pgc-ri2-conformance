# CR_2 Contract · web_wallet

## Non-authoritative

> CR_2 lets web_wallet forget a person fully. Until now it deleted the user and left their wallets
> open, tied to nobody. Now it erases its reference for the person, keeps the user on record, and
> closes every wallet they hold. It answers settled either way, so its reply tells nobody who held a
> wallet. This change holds only what it changes: the tools compose it with the earlier CRs into the
> full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · When web_contacts forgets a person, web_wallet erases its reference for them, moves the user to forgotten and closes every wallet the user holds.
2. `scope.later` · This amends CR_0's `scope.later`: web_wallet now closes the wallets of a forgotten user. What a closed wallet does with money waits until wallets hold money. Nothing waits on a decision.
3. `purpose.same_as_before` · Every other request, status and record stays as the earlier changes state it.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.forget` | web_contacts forgets a person and asks web_wallet to forget them. web_wallet erases its reference for the person and closes their wallets. Nobody can then link the User_ID to the person | Delete a user |
| `term.close` | End a wallet for good. It stays on record with its address and kind, and no list shows it | Delete a wallet |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.wallet_operator` | A role. A person of the support staff, by their sign-in name, who acts as `wallet operator` while they hold the role. The cases use Gomer Adams, `gomer.adams@omnibachi.org`, from the cast | Lists the wallets; opens another wallet for a User_ID; closes a forgotten user's wallets by hand | See a user's contact reference; enroll anyone; close an active user's wallet; act in the role once the owner revokes it |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.forget_user` | `wallet.forget` | `actor.web_contacts`, a member, through the service `forget` | Erases web_contacts' reference from the user it names, and moves the user to forgotten |
| `workflow.close_wallets` | `wallet.close_wallets` | `event.settled`, or a person who holds `actor.wallet_operator` | Closes every open wallet of a forgotten user |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.settled` | `workflow.forget_user` | Once per user forgotten | The User_ID alone | `workflow.close_wallets`, inside web_wallet |
| `event.wallets_closed` | `workflow.close_wallets` | Once per successful run | Nothing | Nobody |

1. `policy.settled_event` · `event.settled` takes the place of CR_0's `event.user_forgotten`, because forgetting a person now ends in settled.

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.user` | `contact_reference` | web_contacts' reference for the person, until web_wallet forgets them. Unique within the service | Exactly as given | `workflow.forget_user` erases it |
| `record.user` | `stage` | Active or forgotten | One of the stages | `workflow.forget_user` |
| `record.wallet` | `stage` | Open or closed | One of the stages | `workflow.close_wallets` |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.forget` | `record.user` | active | `workflow.forget_user` | forgotten |
| `transition.close` | `record.wallet` | open | `workflow.close_wallets` | closed |

1. `policy.forget` · When web_contacts forgets a person, web_wallet erases the user's contact reference and moves the user to forgotten. Then it closes every wallet the user holds. Forgotten and closed are final. The user and the wallets stay on record under the User_ID, and nobody can name the person behind it.
2. `policy.settled` · web_wallet answers each forget request with settled, whether or not it knew the person. The answer says that nothing here names them any more.
3. `privacy.nothing_out` · No event carries a reference. `event.user_enrolled` and `event.settled` carry the User_ID alone, and stay inside web_wallet. No reply gives a User_ID or a wallet address. No workflow shows a contact reference to anyone.
