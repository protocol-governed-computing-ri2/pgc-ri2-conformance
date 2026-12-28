# CASE_REQUESTS_WEB_MAIL_CLIENT

How each `web_mail_client` case of O-5 runs. `package_to_ledger.py` restates it from the specification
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
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: ""}
  changes: []
- case: 2
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: ""}
  changes: []
- case: 3
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: "2"}
  changes: []
- case: 4
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: "two"}
  changes: []
- case: 5
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: "0"}
  changes: []
- case: 6
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: " 1 "}
  changes: []
- case: 7
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: ""}
  changes: []
- case: 8
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {page: ""}
  changes: []
- case: 9
  caller: "stranger"
  given: []
  request: {page: ""}
  changes: []
- case: 10
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "2"}
  changes: []
- case: 11
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "7"}
  changes: []
- case: 12
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "two"}
  changes: []
- case: 13
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "01"}
  changes: []
- case: 14
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1"}
  changes: []
- case: 15
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1"}
  changes: []
- case: 16
  caller: "stranger"
  given: []
  request: {message: "1"}
  changes: []
- case: 17
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "2", mark: "read"}
  changes: []
- case: 18
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1", mark: "read"}
  changes: []
- case: 19
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "2", mark: "flagged"}
  changes: []
- case: 20
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1", mark: "unread"}
  changes: []
- case: 21
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "7", mark: "read"}
  changes: []
- case: 22
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "two", mark: "read"}
  changes: []
- case: 23
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1", mark: "starred"}
  changes: []
- case: 24
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1", mark: "read"}
  changes: []
- case: 25
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {message: "1", mark: "read"}
  changes: []
- case: 26
  caller: "stranger"
  given: []
  request: {message: "1", mark: "read"}
  changes: []
- case: 27
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "friend@example.org", subject: "Hello", text: "See you soon."}
  changes: []
- case: 28
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "friend@example.org, other@example.org", subject: "Hello", text: "See you soon."}
  changes: []
- case: 29
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "friend@example.org", subject: "", text: ""}
  changes: []
- case: 30
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "nobody", subject: "Hello", text: ""}
  changes: []
- case: 31
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "", subject: "Hello", text: ""}
  changes: []
- case: 32
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "friend@example.org", subject: "Hello", text: ""}
  changes: []
- case: 33
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {to: "friend@example.org", subject: "Hello", text: ""}
  changes: []
- case: 34
  caller: "stranger"
  given: []
  request: {to: "friend@example.org", subject: "Hello", text: ""}
  changes: []
- case: 35
  caller: "web_contacts"
  given: []
  request: {reference: "9e1c47b2"}
  changes: []
- case: 36
  caller: "bachi.peachy@omnibachi.org"
  acting_as: "mailbox owner"
  given: []
  request: {reference: "9e1c47b2"}
  changes: []
```
