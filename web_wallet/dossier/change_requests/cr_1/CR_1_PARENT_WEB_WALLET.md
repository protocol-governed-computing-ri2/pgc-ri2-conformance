# CR_1 Contract · web_wallet

## Non-authoritative

> CR_1 makes the wallet operator a role that a person holds. The domain owner assigns the role, and
> a person who holds it acts in it under their own name, so every run names who acted. web_contacts
> stays a member, and a person who holds wallets stays a person. This change holds only what it
> changes: the tools compose it with CR_0 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The wallet operator becomes a role. A person acts in it only while they hold it, and the domain owner assigns it and revokes it. Each workflow admits its caller by the kind of actor they act as: the wallet operator by role, web_contacts as a member, and a person who holds wallets as a person.
2. `scope.owner_principal` · This amends CR_0's `scope.authority`: Bhash Ganti, `bachipeachy@gmail.com`, owns web_wallet. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.
3. `scope.later` · This change leaves out sign-in by link, which a later change adds, and the page where the owner manages holdings. Until then the platform takes the sign-in name on trust. Nothing waits on a decision.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_contacts` | A member. By the name `web_contacts`, which the platform gives a service request it relays from that member | Asks web_wallet to enroll a person KYC accepted, and to forget a person web_contacts forgot | Learn a User_ID or a wallet address |
| `actor.person` | A person. By web_contacts' reference for them, which the platform asks web_contacts for when a signed-in person opens web_wallet's pages | Lists their own wallets | See another person's wallets, or learn which contact a reference names |
| `actor.wallet_operator` | A role. A person of the support staff, by their sign-in name, who acts as `wallet operator` while they hold the role. The cases use Gomer Adams, `gomer.adams@omnibachi.org`, from the cast | Lists the wallets; opens another wallet for a User_ID | See a user's contact reference; enroll anyone; act in the role once the owner revokes it |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.enroll_user` | `wallet.enroll` | `actor.web_contacts`, a member, through the service `enroll` | Creates a user with a new User_ID |
| `workflow.open_wallet` | `wallet.open` | A person who holds `actor.wallet_operator` | Opens another wallet of a given kind |
| `workflow.list_wallets` | `wallet.list` | A person who holds `actor.wallet_operator` | Shows the wallets |
| `workflow.open_eth_wallet` | `wallet.open_eth` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens an ETH wallet |
| `workflow.open_btc_wallet` | `wallet.open_btc` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens a BTC wallet |
| `workflow.open_usd_wallet` | `wallet.open_usd` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens a USD wallet |
| `workflow.list_my_wallets` | `wallet.my_wallets` | `actor.person` | Shows a person the wallets their own user holds |
| `workflow.forget_user` | `wallet.forget` | `actor.web_contacts`, a member, through the service `forget` | Deletes the user web_contacts' reference names. The wallets stay |
