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
    wf_7["complete registration"]
    ac_4(["web_mail_client"]) -->|"complete registration"| wf_7
    wf_7 --> ev_7>"registration completed"]
    ev_7 -.-> ev_7_none["no listener yet"]
    wf_8["fail notice"]
    ac_4(["web_mail_client"]) -->|"fail notice"| wf_8
    wf_8 --> ev_8>"notice failed"]
    ev_8 -.-> ev_8_none["no listener yet"]
    wf_9["mark notice uncertain"]
    ac_4(["web_mail_client"]) -->|"mark notice uncertain"| wf_9
    wf_9 --> ev_9>"notice uncertain"]
    ev_9 -.-> ev_9_none["no listener yet"]
    wf_10["retry notice"]
    ac_2(["contacts administrator"]) -->|"retry notice"| wf_10
    wf_10 --> ev_10>"notice retried"]
    ev_10 -.-> ev_10_none["no listener yet"]
    wf_11["confirm non-delivery"]
    ac_2(["contacts administrator"]) -->|"confirm non-delivery"| wf_11
    wf_11 --> ev_11>"non-delivery confirmed"]
    ev_11 -.-> ev_11_none["no listener yet"]
    wf_12["give address"]
    ac_4(["web_mail_client"]) -->|"give address"| wf_12
    wf_12 --> ev_12>"address given"]
    ev_12 -.-> ev_12_none["no listener yet"]
    wf_13["accept KYC"]
    ac_2(["contacts administrator"]) -->|"accept KYC"| wf_13
    wf_13 --> ev_13>"KYC accepted"]
    ev_13 -.-> ev_13_none["no listener yet"]
    wf_14["reject KYC"]
    ac_2(["contacts administrator"]) -->|"reject KYC"| wf_14
    wf_14 --> ev_14>"KYC rejected"]
    ev_14 -.-> ev_14_none["no listener yet"]
    wf_15["give pseudonym"]
    ac_5(["web_wallet"]) -->|"give pseudonym"| wf_15
    wf_15 --> ev_15>"pseudonym given"]
    ev_15 -.-> ev_15_none["no listener yet"]
    wf_16["request wallet notice"]
    ac_5(["web_wallet"]) -->|"request wallet notice"| wf_16
    wf_16 --> ev_16>"wallet notice requested"]
    ev_16 -.-> ev_16_none["no listener yet"]
    wf_17["complete wallet notice"]
    ac_4(["web_mail_client"]) -->|"complete wallet notice"| wf_17
    wf_17 --> ev_17>"wallet notice sent"]
    ev_17 -.-> ev_17_none["no listener yet"]
    wf_18["vouch for shopper"]
    ac_6(["web_shop"]) -->|"vouch for shopper"| wf_18
    wf_18 --> ev_18>"shopper vouched for"]
    ev_18 -.-> ev_18_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| register contact (WF-1) | intent: register contact | contact registered (EV-1) | nobody yet |
| view contact (WF-2) | intent: view contact | contact viewed (EV-2) | nobody yet |
| list contacts (WF-3) | intent: list contacts | contacts listed (EV-3) | nobody yet |
| change contact email (WF-4) | intent: change contact email | contact email changed (EV-4) | nobody yet |
| forget contact (WF-5) | intent: forget contact | contact forgotten (EV-5) | nobody yet |
| verify person (WF-6) | intent: verify person | person verified (EV-6) | nobody yet |
| complete registration (WF-7) | intent: complete registration | registration completed (EV-7) | nobody yet |
| fail notice (WF-8) | intent: fail notice | notice failed (EV-8) | nobody yet |
| mark notice uncertain (WF-9) | intent: mark notice uncertain | notice uncertain (EV-9) | nobody yet |
| retry notice (WF-10) | intent: retry notice | notice retried (EV-10) | nobody yet |
| confirm non-delivery (WF-11) | intent: confirm non-delivery | non-delivery confirmed (EV-11) | nobody yet |
| give address (WF-12) | intent: give address | address given (EV-12) | nobody yet |
| accept KYC (WF-13) | intent: accept KYC | KYC accepted (EV-13) | nobody yet |
| reject KYC (WF-14) | intent: reject KYC | KYC rejected (EV-14) | nobody yet |
| give pseudonym (WF-15) | intent: give pseudonym | pseudonym given (EV-15) | nobody yet |
| request wallet notice (WF-16) | intent: request wallet notice | wallet notice requested (EV-16) | nobody yet |
| complete wallet notice (WF-17) | intent: complete wallet notice | wallet notice sent (EV-17) | nobody yet |
| vouch for shopper (WF-18) | intent: vouch for shopper | shopper vouched for (EV-18) | nobody yet |
