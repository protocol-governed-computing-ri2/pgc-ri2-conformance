# Lifecycles

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Each record's stages. A bold stage is final. A record that keeps its stage in a field stays
in a final stage: RI-2 never removes it.

## contact

```mermaid
stateDiagram-v2
    direction LR
    state "registered" as registered
    state "deleted" as deleted
    [*] --> registered : register contact
    registered --> registered : change contact email
    registered --> deleted : forget contact
    classDef final font-weight:bold,stroke-width:3px
    class deleted final
```

## note

```mermaid
stateDiagram-v2
    direction LR
    state "kept" as kept
    [*] --> kept : add note
    classDef final font-weight:bold,stroke-width:3px
    class kept final
```
