# Workflow map

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    wf_1["enroll user"]
    ac_1(["web_contacts"]) -->|"enroll user"| wf_1
    wf_1 --> ev_1>"user enrolled"]
    ev_1 -.-> wf_5["WF-5"]
    ev_1 -.-> wf_6["WF-6"]
    ev_1 -.-> wf_7["WF-7"]
    wf_3["open wallet"]
    ac_2(["wallet operator"]) -->|"open wallet"| wf_3
    wf_3 --> ev_3>"wallet opened"]
    ev_3 -.-> ev_3_none["no listener yet"]
    wf_4["list wallets"]
    ac_2(["wallet operator"]) -->|"list wallets"| wf_4
    wf_4 --> ev_4>"wallets listed"]
    ev_4 -.-> ev_4_none["no listener yet"]
    wf_5["open eth wallet"]
    ac_2(["wallet operator"]) -->|"open eth wallet"| wf_5
    wf_5 --> ev_5>"eth wallet opened"]
    ev_5 -.-> ev_5_none["no listener yet"]
    wf_6["open btc wallet"]
    ac_2(["wallet operator"]) -->|"open btc wallet"| wf_6
    wf_6 --> ev_6>"btc wallet opened"]
    ev_6 -.-> ev_6_none["no listener yet"]
    wf_7["open usd wallet"]
    ac_2(["wallet operator"]) -->|"open usd wallet"| wf_7
    wf_7 --> ev_7>"usd wallet opened"]
    ev_7 -.-> ev_7_none["no listener yet"]
    wf_8["list my wallets"]
    ac_3(["person"]) -->|"list my wallets"| wf_8
    wf_8 --> ev_8>"my wallets listed"]
    ev_8 -.-> ev_8_none["no listener yet"]
    wf_9["forget user"]
    ac_1(["web_contacts"]) -->|"forget user"| wf_9
    wf_9 --> ev_9>"user forgotten"]
    ev_9 -.-> ev_9_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| enroll user (WF-1) | intent: enroll user | user enrolled (EV-1) | WF-5, WF-6, WF-7 |
| open wallet (WF-3) | intent: open wallet | wallet opened (EV-3) | nobody yet |
| list wallets (WF-4) | intent: list wallets | wallets listed (EV-4) | nobody yet |
| open eth wallet (WF-5) | intent: open eth wallet | eth wallet opened (EV-5) | nobody yet |
| open btc wallet (WF-6) | intent: open btc wallet | btc wallet opened (EV-6) | nobody yet |
| open usd wallet (WF-7) | intent: open usd wallet | usd wallet opened (EV-7) | nobody yet |
| list my wallets (WF-8) | intent: list my wallets | my wallets listed (EV-8) | nobody yet |
| forget user (WF-9) | intent: forget user | user forgotten (EV-9) | nobody yet |
