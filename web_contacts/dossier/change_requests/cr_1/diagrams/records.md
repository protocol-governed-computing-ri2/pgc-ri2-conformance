# Records

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

```mermaid
erDiagram
    CONTACT {
        text first_name "optional"
        text middle_name "optional"
        text last_name "optional"
        text current_email UK "optional"
        text waiting_email "optional"
        text registration_email UK "optional"
        yes_no web_wallet "required"
        text kyc_grounds "optional"
        text wallet_address "optional"
        text stage "required"
    }
    FORGET_REQUEST {
        reference contact "required"
        text member "required"
        text stage "required"
    }
```

## contact

Blocks: lifecycle.contact, record.contact. Identity: an identifier the service assigns at registration; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| first name | text | attribute | no | — | — | — |
| middle name | text | attribute | no | — | — | — |
| last name | text | attribute | no | — | — | — |
| current email | text | attribute | no | the service | — | — |
| waiting email | text | attribute | no | — | — | — |
| registration email | text | attribute | no | the service | — | — |
| web wallet | yes_no | attribute | yes | — | — | — |
| KYC grounds | text | attribute | no | — | — | — |
| wallet address | text | attribute | no | — | — | — |
| stage | text | lifecycle | yes | — | — | — |

## forget request

Blocks: lifecycle.forget_request, record.forget_request. Identity: an identifier the service assigns when web_contacts asks; it never changes.

| Field | Type | Role | Required | Unique | Changes | Erased when |
| --- | --- | --- | --- | --- | --- | --- |
| contact | reference | attribute | yes | — | — | — |
| member | text | attribute | yes | — | — | — |
| stage | text | lifecycle | yes | — | — | — |
