# Lifecycles

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Each record's stages. A bold stage is final. A record that keeps its stage in a field stays
in a final stage: RI-2 never removes it.

## item

```mermaid
stateDiagram-v2
    direction LR
    state "listed" as listed
    [*] --> listed : add item
    classDef final font-weight:bold,stroke-width:3px
    class listed final
```

## unit

```mermaid
stateDiagram-v2
    direction LR
    state "on shelf" as on_shelf
    [*] --> on_shelf : add unit
    classDef final font-weight:bold,stroke-width:3px
    class on_shelf final
```

## customer

```mermaid
stateDiagram-v2
    direction LR
    state "joined" as joined
    state "forgotten" as forgotten
    [*] --> joined : join shop
    joined --> forgotten : forget customer
    classDef final font-weight:bold,stroke-width:3px
    class forgotten final
```

## order

```mermaid
stateDiagram-v2
    direction LR
    state "ordered" as ordered
    state "paid" as paid
    state "picked" as picked
    state "shipped" as shipped
    state "cancelled" as cancelled
    [*] --> ordered : place order
    ordered --> paid : pay order
    paid --> picked : pick order
    picked --> shipped : ship order
    ordered --> cancelled : cancel order
    ordered --> cancelled : expire order
    classDef final font-weight:bold,stroke-width:3px
    class shipped,cancelled final
```
