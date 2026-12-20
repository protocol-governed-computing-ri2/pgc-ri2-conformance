# Records

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

```mermaid
erDiagram
    ITEM {
        text title UK "required"
        text price "required"
        text stage "required"
    }
    UNIT {
        text barcode UK "required"
        reference item "required"
        text stage "required"
    }
    CUSTOMER {
        text contact_reference UK "required"
        text stage "required"
    }
    ORDER {
        reference customer "required"
        reference unit UK "required"
        text stage "required"
    }
```

## item

Blocks: LC-1, RC-1. Identity: an identifier the service assigns when the item is listed; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| title | text | attribute | yes | the service | — | — |
| price | text | attribute | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |

## unit

Blocks: LC-2, RC-2. Identity: an identifier the service assigns when the unit goes on the shelf; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| barcode | text | attribute | yes | the service | — | — |
| item | reference | attribute | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |

## customer

Blocks: LC-3, RC-3. Identity: an identifier the service assigns when the person joins; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| contact reference | text | attribute | yes | the service | — | — |
| stage | text | lifecycle | yes | — | — | — |

## order

Blocks: LC-4, RC-4. Identity: an identifier the service assigns when the customer orders; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| customer | reference | attribute | yes | — | — | — |
| unit | reference | attribute | yes | the service | — | — |
| stage | text | lifecycle | yes | — | — | — |
