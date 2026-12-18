# Lifecycles

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

Each record's stages. A bold stage is final. A record that keeps its stage in a field stays
in a final stage: RI-2 never removes it.

## user

```mermaid
stateDiagram-v2
    direction LR
    state "active" as active
    [*] --> active : enroll user
    classDef final font-weight:bold,stroke-width:3px
    class active final
```

## enrollment

```mermaid
stateDiagram-v2
    direction LR
    state "enrolled" as enrolled
    state "forgotten" as forgotten
    [*] --> enrolled : enroll user
    enrolled --> forgotten : forget user
    classDef final font-weight:bold,stroke-width:3px
    class forgotten final
```

## wallet

```mermaid
stateDiagram-v2
    direction LR
    state "open" as open
    [*] --> open : open wallet
    classDef final font-weight:bold,stroke-width:3px
    class open final
```
