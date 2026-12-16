# CASE_REQUESTS_WEB_CONTACTS

How each `web_contacts` case of O-5 runs. `package_to_ledger.py` restates it from the specification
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
  caller: "ada@example.com"
  given: []
  request: {first name: "Ada", current email: "ada@example.com"}
  changes:
    - {type: contact, change: created, record: {stage: registered}}
- case: 2
  caller: "ada@example.com"
  given: []
  request: {first name: "Bo", last name: "Li", current email: "bo@example.com", web wallet: "Yes"}
  changes:
    - {type: contact, change: created, record: {stage: registered}}
- case: 3
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}}
  request: {first name: "Ada", current email: " ADA@Example.com "}
  changes: []
- case: 4
  caller: "cy@example.com"
  given: []
  request: {first name: "   ", current email: "cy@example.com"}
  changes: []
- case: 5
  caller: "cy@example.com"
  given: []
  request: {first name: "Cy", current email: "cy@example"}
  changes: []
- case: 6
  caller: "cy@example.com"
  given: []
  request: {first name: "C<y>", current email: "cy@example.com"}
  changes: []
- case: 7
  caller: "cy@example.com"
  given: []
  request: {first name: "Cy", current email: "cy@example.com", web wallet: "Maybe"}
  changes: []
- case: 8
  caller: ""
  given: []
  request: {first name: "Cy", current email: "cy@example.com"}
  changes: []
- case: 9
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1"}
  changes: []
- case: 10
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}}
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Bo", last name: "Li", current email: "bo@example.com", web wallet: "Yes"}, as: rn_2}
  request: {contact: "@rn_2"}
  changes: []
- case: 11
  caller: ""
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1"}
  changes: []
- case: 12
  caller: "contacts administrator"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}}
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Bo", last name: "Li", current email: "bo@example.com", web wallet: "Yes"}}
  request: {}
  changes: []
- case: 13
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}}
  request: {}
  changes: []
- case: 14
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1", current email: "ada@new.example"}
  changes:
    - {type: contact, change: updated, record: {stage: registered, current_email: "ada@new.example"}}
- case: 15
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Bo", last name: "Li", current email: "bo@example.com", web wallet: "Yes"}}
  request: {contact: "@rn_1", current email: "bo@example.com"}
  changes: []
- case: 16
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1", current email: "ada@new"}
  changes: []
- case: 17
  caller: ""
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1", current email: "ada@new.example"}
  changes: []
- case: 18
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 19
  caller: ""
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1"}
  changes: []
- case: 20
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
    - {caller: "ada@example.com", operation: forget contact, inputs: {contact: "@rn_1"}}
  request: {first name: "Ada", current email: "ada@example.com"}
  changes:
    - {type: contact, change: created, record: {stage: registered}}
- case: 21
  caller: "contacts administrator"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
  request: {contact: "@rn_1"}
  changes: []
- case: 22
  caller: "contacts administrator"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
    - {caller: "ada@example.com", operation: forget contact, inputs: {contact: "@rn_1"}}
  request: {contact: "@rn_1"}
  changes:
    - {type: contact, change: updated, record: {stage: removed}}
- case: 23
  caller: "ada@example.com"
  given:
    - {caller: "ada@example.com", operation: register contact, inputs: {first name: "Ada", current email: "ada@example.com"}, as: rn_1}
    - {caller: "ada@example.com", operation: forget contact, inputs: {contact: "@rn_1"}}
  request: {contact: "@rn_1"}
  changes: []
```
