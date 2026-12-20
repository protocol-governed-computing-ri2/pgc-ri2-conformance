# Workflow map

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    wf_1["list inbox"]
    ac_1(["mailbox owner"]) -->|"list inbox"| wf_1
    wf_1 --> ev_1>"inbox listed"]
    ev_1 -.-> ev_1_none["no listener yet"]
    wf_2["open message"]
    ac_1(["mailbox owner"]) -->|"open message"| wf_2
    wf_2 --> ev_2>"message opened"]
    ev_2 -.-> ev_2_none["no listener yet"]
    wf_3["mark message"]
    ac_1(["mailbox owner"]) -->|"mark message"| wf_3
    wf_3 --> ev_3>"message marked"]
    ev_3 -.-> ev_3_none["no listener yet"]
    wf_4["send message"]
    ac_1(["mailbox owner"]) -->|"send message"| wf_4
    wf_4 --> ev_4>"message sent"]
    ev_4 -.-> ev_4_none["no listener yet"]
    wf_5["send notice"]
    ac_2(["web_contacts"]) -->|"send notice"| wf_5
    wf_5 --> ev_5>"notice sent"]
    ev_5 -.-> ev_5_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| list inbox (WF-1) | intent: list inbox | inbox listed (EV-1) | nobody yet |
| open message (WF-2) | intent: open message | message opened (EV-2) | nobody yet |
| mark message (WF-3) | intent: mark message | message marked (EV-3) | nobody yet |
| send message (WF-4) | intent: send message | message sent (EV-4) | nobody yet |
| send notice (WF-5) | intent: send notice | notice sent (EV-5) | nobody yet |
