# Lifecycles

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Each record's stages. A bold stage is final. A record that keeps its stage in a field stays
in a final stage: RI-2 never removes it.

## contact

```mermaid
stateDiagram-v2
    direction LR
    state "awaiting notice" as awaiting_notice
    state "registered" as registered
    state "notice failed" as notice_failed
    state "notice uncertain" as notice_uncertain
    state "KYC accepted" as kyc_accepted
    state "KYC rejected" as kyc_rejected
    state "wallet notice pending" as wallet_notice_pending
    state "wallet holder" as wallet_holder
    state "deleted" as deleted
    [*] --> awaiting_notice : register contact
    awaiting_notice --> registered : complete registration
    awaiting_notice --> notice_failed : fail notice
    awaiting_notice --> notice_uncertain : mark notice uncertain
    notice_failed --> awaiting_notice : retry notice
    notice_uncertain --> notice_failed : confirm non-delivery
    registered --> registered : change contact email
    registered --> kyc_accepted : accept KYC
    registered --> kyc_rejected : reject KYC
    kyc_accepted --> wallet_notice_pending : request wallet notice
    wallet_notice_pending --> wallet_holder : complete wallet notice
    registered --> deleted : forget contact
    awaiting_notice --> deleted : forget contact
    notice_failed --> deleted : forget contact
    notice_uncertain --> deleted : forget contact
    kyc_accepted --> deleted : forget contact
    kyc_rejected --> deleted : forget contact
    wallet_notice_pending --> deleted : forget contact
    wallet_holder --> deleted : forget contact
    classDef final font-weight:bold,stroke-width:3px
    class deleted final
```
