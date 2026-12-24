# Lifecycles

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Each record's stages. A bold stage is final. A record that keeps its stage in a field stays
in a final stage: RI-2 never removes it.

## user

```mermaid
stateDiagram-v2
    direction LR
    state "active" as active
    state "deleted" as deleted
    [*] --> active : enroll user
    active --> deleted : forget user
    classDef final font-weight:bold,stroke-width:3px
    class deleted final
```

## wallet

```mermaid
stateDiagram-v2
    direction LR
    state "open" as open
    [*] --> open : open wallet
    [*] --> open : open eth wallet
    [*] --> open : open btc wallet
    [*] --> open : open usd wallet
    classDef final font-weight:bold,stroke-width:3px
    class open final
```
