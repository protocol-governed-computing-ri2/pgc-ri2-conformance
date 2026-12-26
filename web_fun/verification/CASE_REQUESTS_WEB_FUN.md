# CASE_REQUESTS_WEB_FUN

How each `web_fun` case of O-5 runs. `package_to_ledger.py` restates it from the specification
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
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7"}
  changes: []
- case: 2
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "0"}
  changes: []
- case: 3
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "27", step budget: "50"}
  changes: []
- case: 4
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "1"}
  changes: []
- case: 5
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "-3"}
  changes: []
- case: 6
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7.5"}
  changes: []
- case: 7
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "abc"}
  changes: []
- case: 8
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: ""}
  changes: []
- case: 9
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7"}
  changes: []
- case: 10
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7", step budget: "0"}
  changes: []
- case: 11
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7", step budget: "-5"}
  changes: []
- case: 12
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7", step budget: "7.5"}
  changes: []
- case: 13
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7", step budget: "abc"}
  changes: []
- case: 14
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: " 7 "}
  changes: []
- case: 15
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "007"}
  changes: []
- case: 16
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "+7"}
  changes: []
- case: 17
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "7,000"}
  changes: []
- case: 18
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "1e3"}
  changes: []
- case: 19
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "9007199254740991"}
  changes: []
- case: 20
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "100000000000000000000"}
  changes: []
- case: 21
  caller: "someone else"
  given: []
  request: {start: "7"}
  changes: []
- case: 22
  caller: ""
  given: []
  request: {start: "7"}
  changes: []
- case: 23
  caller: "Collatz User"
  given: []
  request: {start: "7"}
  changes: []
- case: 24
  caller: " collatz user "
  given: []
  request: {start: "7"}
  changes: []
- case: 25
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "2", step budget: " 1 "}
  changes: []
- case: 26
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "27", step budget: "   "}
  changes: []
- case: 27
  caller: "someone else"
  given: []
  request: {start: "0", step budget: "0"}
  changes: []
- case: 28
  caller: "liam.adams@omnibachi.org"
  acting_as: "collatz user"
  given: []
  request: {start: "0", step budget: "0"}
  changes: []
```
