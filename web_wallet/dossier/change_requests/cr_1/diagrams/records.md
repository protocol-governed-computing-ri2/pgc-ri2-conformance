# Records

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

```mermaid
erDiagram
    USER {
        text contact_reference UK "required"
        text stage "required"
    }
    WALLET {
        reference user "required"
        text kind "required"
        text stage "required"
    }
```

## user

Blocks: lifecycle.user, record.user. Identity: an identifier the service assigns as a keyed address at enrollment, the User_ID; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| contact reference | text | attribute | yes | the service | — | — |
| stage | text | lifecycle | yes | — | — | — |

## wallet

Blocks: lifecycle.wallet, record.wallet. Identity: an identifier the service assigns as a keyed address when the wallet opens, the wallet address; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| user | reference | attribute | yes | — | — | — |
| kind | text | attribute | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |
