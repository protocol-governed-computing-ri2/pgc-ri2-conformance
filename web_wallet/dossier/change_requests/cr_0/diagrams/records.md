# Records

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

```mermaid
erDiagram
    USER {
        text stage "required"
    }
    ENROLLMENT {
        text contact_reference PK "required"
        text stage "required"
    }
    WALLET {
        reference user "required"
        text stage "required"
    }
    ENROLLMENT ||--|| USER : "enrolled as"
```

## user

Blocks: LC-1, RC-1. Identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| stage | text | lifecycle | yes | — | — | — |

## enrollment

Blocks: LC-2, RC-2. Identity: contact reference.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| contact reference | text | identity | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |

## wallet

Blocks: LC-3, RC-3. Identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| user | reference | attribute | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |

## Links

| Link | From | To | Cardinality | Block |
| --- | --- | --- | --- | --- |
| enrolled as | enrollment | user | one to one | LK-1 |
