# Workflow map

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    wf_1["add item"]
    ac_1(["shopkeeper"]) -->|"add item"| wf_1
    wf_1 --> ev_1>"item added"]
    ev_1 -.-> ev_1_none["no listener yet"]
    wf_2["add unit"]
    ac_1(["shopkeeper"]) -->|"add unit"| wf_2
    wf_2 --> ev_2>"unit added"]
    ev_2 -.-> ev_2_none["no listener yet"]
    wf_3["place order"]
    ac_2(["shopper"]) -->|"place order"| wf_3
    wf_3 --> ev_3>"order placed"]
    ev_3 -.-> ev_3_none["no listener yet"]
    wf_4["pay order"]
    ac_2(["shopper"]) -->|"pay order"| wf_4
    wf_4 --> ev_4>"order paid"]
    ev_4 -.-> wf_6["WF-6"]
    wf_5["pick order"]
    ac_3(["warehouse"]) -->|"pick order"| wf_5
    wf_5 --> ev_5>"order picked"]
    ev_5 -.-> wf_6["WF-6"]
    wf_6["ship order"]
    ac_3(["warehouse"]) -->|"ship order"| wf_6
    wf_6 --> ev_6>"order shipped"]
    ev_6 -.-> ev_6_none["no listener yet"]
    wf_7["cancel order"]
    ac_2(["shopper"]) -->|"cancel order"| wf_7
    wf_7 --> ev_7>"order cancelled"]
    ev_7 -.-> ev_7_none["no listener yet"]
    wf_8["view unit"]
    ac_1(["shopkeeper"]) -->|"view unit"| wf_8
    ac_2(["shopper"]) -->|"view unit"| wf_8
    ac_3(["warehouse"]) -->|"view unit"| wf_8
    wf_8 --> ev_8>"unit viewed"]
    ev_8 -.-> ev_8_none["no listener yet"]
    wf_9["record customer"]
    ac_1(["shopkeeper"]) -->|"record customer"| wf_9
    wf_9 --> ev_9>"customer recorded"]
    ev_9 -.-> ev_9_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| add item (WF-1) | intent: add item | item added (EV-1) | nobody yet |
| add unit (WF-2) | intent: add unit | unit added (EV-2) | nobody yet |
| place order (WF-3) | intent: place order | order placed (EV-3) | nobody yet |
| pay order (WF-4) | intent: pay order | order paid (EV-4) | WF-6 |
| pick order (WF-5) | intent: pick order | order picked (EV-5) | WF-6 |
| ship order (WF-6) | intent: ship order | order shipped (EV-6) | nobody yet |
| cancel order (WF-7) | intent: cancel order | order cancelled (EV-7) | nobody yet |
| view unit (WF-8) | intent: view unit | unit viewed (EV-8) | nobody yet |
| record customer (WF-9) | intent: record customer | customer recorded (EV-9) | nobody yet |
