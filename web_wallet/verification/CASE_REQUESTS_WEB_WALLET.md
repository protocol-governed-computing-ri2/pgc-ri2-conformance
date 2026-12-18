# CASE_REQUESTS_WEB_WALLET

How each `web_wallet` case of O-5 runs. `package_to_ledger.py` restates it from the specification
package's run cases, so the package stays the one source (D-47). Each case starts from an
empty store. The requests under `given` are the requests of the cases the run case names in
`after`, and each must end as its operation says it ends. Then the case's own request runs.

- **A caller is a person,** named by the `sample_name` of the actor the run case names.
- **`changes` lists every record the case's request changes,** from the workflow card's
  `affects`, when the case ends in the operation's success outcome. A created record holds at
  least the fields shown. An empty list means the store stays as it was.

## Machine block

```yaml
- case: 1
  caller: "web_contacts"
  given: []
  request: {contact reference: "a1f4e09c"}
  changes:
    - {type: enrolled_as, change: created}
    - {type: enrollment, change: created, record: {stage: enrolled}}
    - {type: user, change: created, record: {stage: active}}
- case: 2
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {contact reference: "a1f4e09c"}
  changes: []
- case: 3
  caller: "wallet operator"
  given: []
  request: {contact reference: "a1f4e09c"}
  changes: []
- case: 4
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {enrollment: "a1f4e09c"}
  changes:
    - {type: enrollment, change: removed}
- case: 5
  caller: "web_contacts"
  given: []
  request: {enrollment: "5c7d2e81"}
  changes: []
- case: 6
  caller: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {enrollment: "a1f4e09c"}
  changes: []
- case: 7
  caller: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: rn_1}
  request: {user: "@rn_1"}
  changes:
    - {type: wallet, change: created, record: {stage: open}}
- case: 8
  caller: "wallet operator"
  given: []
  request: {user: "0000"}
  changes: []
- case: 9
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: rn_1}
  request: {user: "@rn_1"}
  changes: []
- case: 10
  caller: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 11
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
```
