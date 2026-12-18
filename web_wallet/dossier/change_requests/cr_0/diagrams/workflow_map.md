# Workflow map

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    wf_1["enroll user"]
    ac_1(["contacts service"]) -->|"enroll user"| wf_1
    wf_1 --> ev_1>"user enrolled"]
    ev_1 -.-> wf_3["WF-3"]
    wf_2["forget user"]
    ac_1(["contacts service"]) -->|"forget user"| wf_2
    wf_2 --> ev_2>"user forgotten"]
    ev_2 -.-> ev_2_none["no listener yet"]
    wf_3["open wallet"]
    ac_2(["wallet operator"]) -->|"open wallet"| wf_3
    wf_3 --> ev_3>"wallet opened"]
    ev_3 -.-> ev_3_none["no listener yet"]
    wf_4["list wallets"]
    ac_2(["wallet operator"]) -->|"list wallets"| wf_4
    wf_4 --> ev_4>"wallets listed"]
    ev_4 -.-> ev_4_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| enroll user (WF-1) | intent: enroll user | user enrolled (EV-1) | WF-3 |
| forget user (WF-2) | intent: forget user | user forgotten (EV-2) | nobody yet |
| open wallet (WF-3) | intent: open wallet | wallet opened (EV-3) | nobody yet |
| list wallets (WF-4) | intent: list wallets | wallets listed (EV-4) | nobody yet |
