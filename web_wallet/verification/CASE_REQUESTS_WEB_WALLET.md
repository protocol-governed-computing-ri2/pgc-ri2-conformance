# CASE_REQUESTS_WEB_WALLET

How each `web_wallet` case of O-5 runs. `package_to_ledger.py` restates it from the specification
package's run cases, so the package stays the one source (D-47). Each case starts from an
empty store. The requests under `given` are the requests of the cases the run case names in
`after`, and each must end as its operation says it ends. Then the case's own request runs.

- **A caller is a person,** named by the address they signed in with: the `signed_in_as` of the run
  case, or the `sample_name` of the actor it names.
  When that actor is a role, the person acts in it (`acting_as`) and holds it when the case
  starts. A case lists under `unheld` a role its caller never held, and under `revoked` a
  role the owner revoked before its request runs. `known_as` is the reference the sign-in
  member gives for that person, when it knows them.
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
    - {type: user, change: created, record: {stage: active}}
- case: 2
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {contact reference: "a1f4e09c"}
  changes: []
- case: 3
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given: []
  request: {contact reference: "a1f4e09c"}
  changes: []
- case: 4
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes:
    - {type: wallet, change: created, record: {stage: open}}
- case: 5
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes: []
- case: 6
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  known_as: "a1f4e09c"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes: []
- case: 7
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 8
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 9
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "EUR"}
  changes: []
- case: 10
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes:
    - {type: wallet, change: created, record: {stage: open}}
- case: 11
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes:
    - {type: wallet, change: created, record: {stage: open}}
- case: 12
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes:
    - {type: wallet, change: created, record: {stage: open}}
- case: 13
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 14
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 15
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 16
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "BTC"}
  changes: []
- case: 17
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "USD"}
  changes: []
- case: 18
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "BTC"}
  changes: []
- case: 19
  caller: "a1f4e09c"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 20
  caller: "5c7d2e81"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 21
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {}
  changes: []
- case: 22
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "a1f4e09c"}
  changes:
    - {type: user, change: updated, record: {stage: forgotten}}
- case: 23
  caller: "a1f4e09c"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
    - {caller: "web_contacts", operation: forget user, inputs: {user: "a1f4e09c"}}
  request: {}
  changes: []
- case: 24
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}}
  request: {user: "5c7d2e81"}
  changes: []
- case: 25
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "a1f4e09c"}
  changes: []
- case: 26
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given: []
  request: {user: "nobody", kind: "ETH"}
  changes: []
- case: 27
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given: []
  request: {user: "nobody", kind: "ETH"}
  changes: []
- case: 28
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given: []
  request: {user: "nobody", kind: "BTC"}
  changes: []
- case: 29
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given: []
  request: {user: "nobody", kind: "USD"}
  changes: []
- case: 30
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  unheld: ["wallet operator"]
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes: []
- case: 31
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  revoked: ["wallet operator"]
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes: []
- case: 32
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
    - {caller: "web_contacts", operation: forget user, inputs: {user: "a1f4e09c"}}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 33
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 34
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  known_as: "a1f4e09c"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 35
  caller: "web_contacts"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
    - {caller: "web_contacts", operation: forget user, inputs: {user: "a1f4e09c"}}
  request: {user: "@enroll_user_case_enrolls"}
  changes: []
- case: 36
  caller: "gomer.adams@omnibachi.org"
  acting_as: "wallet operator"
  given:
    - {caller: "web_contacts", operation: enroll user, inputs: {contact reference: "a1f4e09c"}, as: enroll_user_case_enrolls}
    - {caller: "web_contacts", operation: forget user, inputs: {user: "a1f4e09c"}}
  request: {user: "@enroll_user_case_enrolls", kind: "ETH"}
  changes: []
```
