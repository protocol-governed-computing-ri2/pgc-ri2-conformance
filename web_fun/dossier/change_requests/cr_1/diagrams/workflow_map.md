# Workflow map

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    workflow_compute_sequence["compute sequence"]
    actor_collatz_user(["collatz user"]) -->|"compute sequence"| workflow_compute_sequence
    workflow_compute_sequence --> event_sequence_computed>"sequence computed"]
    event_sequence_computed -.-> event_sequence_computed_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| compute sequence (workflow.compute_sequence) | intent: compute sequence | sequence computed (event.sequence_computed) | nobody yet |
