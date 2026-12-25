# Workflow map

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    workflow_enroll_user["enroll user"]
    actor_web_contacts(["web_contacts"]) -->|"enroll user"| workflow_enroll_user
    workflow_enroll_user --> event_user_enrolled>"user enrolled"]
    event_user_enrolled -.-> workflow_open_eth_wallet["workflow.open_eth_wallet"]
    event_user_enrolled -.-> workflow_open_btc_wallet["workflow.open_btc_wallet"]
    event_user_enrolled -.-> workflow_open_usd_wallet["workflow.open_usd_wallet"]
    workflow_open_wallet["open wallet"]
    actor_wallet_operator(["wallet operator"]) -->|"open wallet"| workflow_open_wallet
    workflow_open_wallet --> event_wallet_opened>"wallet opened"]
    event_wallet_opened -.-> event_wallet_opened_none["no listener yet"]
    workflow_list_wallets["list wallets"]
    actor_wallet_operator(["wallet operator"]) -->|"list wallets"| workflow_list_wallets
    workflow_list_wallets --> event_wallets_listed>"wallets listed"]
    event_wallets_listed -.-> event_wallets_listed_none["no listener yet"]
    workflow_open_eth_wallet["open eth wallet"]
    actor_wallet_operator(["wallet operator"]) -->|"open eth wallet"| workflow_open_eth_wallet
    workflow_open_eth_wallet --> event_eth_wallet_opened>"eth wallet opened"]
    event_eth_wallet_opened -.-> event_eth_wallet_opened_none["no listener yet"]
    workflow_open_btc_wallet["open btc wallet"]
    actor_wallet_operator(["wallet operator"]) -->|"open btc wallet"| workflow_open_btc_wallet
    workflow_open_btc_wallet --> event_btc_wallet_opened>"btc wallet opened"]
    event_btc_wallet_opened -.-> event_btc_wallet_opened_none["no listener yet"]
    workflow_open_usd_wallet["open usd wallet"]
    actor_wallet_operator(["wallet operator"]) -->|"open usd wallet"| workflow_open_usd_wallet
    workflow_open_usd_wallet --> event_usd_wallet_opened>"usd wallet opened"]
    event_usd_wallet_opened -.-> event_usd_wallet_opened_none["no listener yet"]
    workflow_list_my_wallets["list my wallets"]
    actor_person(["person"]) -->|"list my wallets"| workflow_list_my_wallets
    workflow_list_my_wallets --> event_my_wallets_listed>"my wallets listed"]
    event_my_wallets_listed -.-> event_my_wallets_listed_none["no listener yet"]
    workflow_forget_user["forget user"]
    actor_web_contacts(["web_contacts"]) -->|"forget user"| workflow_forget_user
    workflow_forget_user --> event_settled>"settled"]
    event_settled -.-> workflow_close_wallets["workflow.close_wallets"]
    workflow_close_wallets["close wallets"]
    actor_wallet_operator(["wallet operator"]) -->|"close wallets"| workflow_close_wallets
    workflow_close_wallets --> event_wallets_closed>"wallets closed"]
    event_wallets_closed -.-> event_wallets_closed_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| enroll user (workflow.enroll_user) | intent: enroll user | user enrolled (event.user_enrolled) | workflow.open_eth_wallet, workflow.open_btc_wallet, workflow.open_usd_wallet |
| open wallet (workflow.open_wallet) | intent: open wallet | wallet opened (event.wallet_opened) | nobody yet |
| list wallets (workflow.list_wallets) | intent: list wallets | wallets listed (event.wallets_listed) | nobody yet |
| open eth wallet (workflow.open_eth_wallet) | intent: open eth wallet | eth wallet opened (event.eth_wallet_opened) | nobody yet |
| open btc wallet (workflow.open_btc_wallet) | intent: open btc wallet | btc wallet opened (event.btc_wallet_opened) | nobody yet |
| open usd wallet (workflow.open_usd_wallet) | intent: open usd wallet | usd wallet opened (event.usd_wallet_opened) | nobody yet |
| list my wallets (workflow.list_my_wallets) | intent: list my wallets | my wallets listed (event.my_wallets_listed) | nobody yet |
| forget user (workflow.forget_user) | intent: forget user | settled (event.settled) | workflow.close_wallets |
| close wallets (workflow.close_wallets) | intent: close wallets | wallets closed (event.wallets_closed) | nobody yet |
