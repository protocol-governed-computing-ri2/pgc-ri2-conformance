# Workflow map

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    wf_1["register contact"]
    ac_1(["person"]) -->|"register contact"| wf_1
    wf_1 --> ev_1>"contact registered"]
    ev_1 -.-> ev_1_none["no listener yet"]
    wf_2["view contact"]
    ac_1(["person"]) -->|"view contact"| wf_2
    ac_2(["contacts administrator"]) -->|"view contact"| wf_2
    wf_2 --> ev_2>"contact viewed"]
    ev_2 -.-> ev_2_none["no listener yet"]
    wf_3["list contacts"]
    ac_2(["contacts administrator"]) -->|"list contacts"| wf_3
    wf_3 --> ev_3>"contacts listed"]
    ev_3 -.-> ev_3_none["no listener yet"]
    wf_4["change contact email"]
    ac_1(["person"]) -->|"change contact email"| wf_4
    wf_4 --> ev_4>"contact email changed"]
    ev_4 -.-> ev_4_none["no listener yet"]
    wf_5["forget contact"]
    ac_1(["person"]) -->|"forget contact"| wf_5
    ac_2(["contacts administrator"]) -->|"forget contact"| wf_5
    wf_5 --> ev_5>"contact forgotten"]
    ev_5 -.-> ev_5_none["no listener yet"]
    wf_6["verify person"]
    ac_3(["member domain"]) -->|"verify person"| wf_6
    wf_6 --> ev_6>"person verified"]
    ev_6 -.-> ev_6_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| register contact (WF-1) | intent: register contact | contact registered (EV-1) | nobody yet |
| view contact (WF-2) | intent: view contact | contact viewed (EV-2) | nobody yet |
| list contacts (WF-3) | intent: list contacts | contacts listed (EV-3) | nobody yet |
| change contact email (WF-4) | intent: change contact email | contact email changed (EV-4) | nobody yet |
| forget contact (WF-5) | intent: forget contact | contact forgotten (EV-5) | nobody yet |
| verify person (WF-6) | intent: verify person | person verified (EV-6) | nobody yet |
