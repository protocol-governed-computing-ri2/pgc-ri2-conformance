# CASE_REQUESTS_WEB_CONTACTS

How each `web_contacts` case of O-5 runs. `package_to_ledger.py` restates it from the specification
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
  given: []
  request: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 2
  caller: "gomer.adams@omnibachi.org"
  given: []
  request: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 3
  caller: "bachi@omnibachi.org"
  given: []
  request: {first name: "Bachi", current email: "bachi@omnibachi.org", web wallet: true}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 4
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {first name: "Bachi", current email: " Bachi.Peachy@Omnibachi.org "}
  changes: []
- case: 5
  caller: "isha.adams@omnibachi.org"
  given: []
  request: {first name: "   ", current email: "isha.adams@omnibachi.org"}
  changes: []
- case: 6
  caller: "isha.adams@omnibachi.org"
  given: []
  request: {first name: "Isha", last name: "Adams", current email: "isha.adams@omnibachi"}
  changes: []
- case: 7
  caller: "liam.adams@omnibachi.org"
  given: []
  request: {first name: "L<iam>", last name: "Adams", current email: "liam.adams@omnibachi.org"}
  changes: []
- case: 8
  caller: "liam.adams@omnibachi.org"
  given: []
  request: {first name: "Liam", last name: "Adams", current email: "liam.adams@omnibachi.org", web wallet: false}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 9
  caller: ""
  given: []
  request: {first name: "Liam", last name: "Adams", current email: "liam.adams@omnibachi.org"}
  changes: []
- case: 10
  caller: "owner@omnibachi.org"
  given: []
  request: {first name: "Bhash", last name: "Ganti", current email: "owner@omnibachi.org", web wallet: true}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 11
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 12
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
  request: {contact: "gomer.adams@omnibachi.org"}
  changes: []
- case: 13
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {contact: "liam.adams@omnibachi.org"}
  changes: []
- case: 14
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 15
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}}
  request: {}
  changes: []
- case: 16
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {}
  changes: []
- case: 17
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "bachi.peachy+new@omnibachi.org"}}
- case: 18
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "gomer.adams@omnibachi.org"}}
- case: 19
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+other@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "bachi.peachy+other@omnibachi.org"}}
- case: 20
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "gomer.adams@omnibachi.org"}}
- case: 21
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy@omnibachi"}
  changes: []
- case: 22
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 23
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 24
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
  request: {contact: "gomer.adams@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 25
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {contact: "liam.adams@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 26
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {current_email: "bachi.peachy+new@omnibachi.org"}}
- case: 27
  caller: "liam.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 28
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 29
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 30
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 31
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+other@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 32
  caller: "gomer.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "gomer.adams@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 33
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "bachi.peachy+new@omnibachi.org", waiting email: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "bachi.peachy@omnibachi.org"}}
- case: 34
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy+new@omnibachi.org", waiting email: "bachi.peachy@omnibachi.org"}}
  request: {contact: "bachi.peachy+new@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {current_email: "bachi.peachy@omnibachi.org"}}
- case: 35
  caller: "liam.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {contact: "isha.adams@omnibachi.org"}
  changes: []
- case: 36
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 37
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 38
  caller: "gomer.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "gomer.adams@omnibachi.org"}}
  request: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 39
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 40
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 41
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 42
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {contact: "liam.adams@omnibachi.org"}
  changes: []
- case: 43
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 44
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wallet_left_out"}}
  request: {contact: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 45
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 46
  caller: "web_fun"
  given: []
  request: {current email: "liam.adams@omnibachi.org"}
  changes: []
- case: 47
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 48
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "   "}
  changes: []
- case: 49
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: registered}}
- case: 50
  caller: "web_mail_client"
  given:
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
  request: {contact: "@register_contact_case_wallet_left_out"}
  changes:
    - {type: contact, change: updated, record: {stage: registered}}
- case: 51
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 52
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_failed}}
- case: 53
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 54
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_uncertain}}
- case: 55
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: awaiting_notice}}
- case: 56
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 57
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 58
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_failed}}
- case: 59
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 60
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 61
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 62
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 63
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 64
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 65
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 66
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 67
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 68
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 69
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "bachi.peachy+new@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 70
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "bachi.peachy+new@omnibachi.org", operation: confirm contact email, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: forget contact, inputs: {contact: "bachi.peachy+new@omnibachi.org"}}
  request: {first name: "Liam", current email: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 71
  caller: "isha.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {first name: "Isha", last name: "Adams", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 72
  caller: "isha.adams@omnibachi.org"
  given: []
  request: {first name: "Isha", last name: "Adams", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 73
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}
  changes:
    - {type: contact, change: updated, record: {stage: kyc_accepted, kyc_grounds: "passport checked"}}
- case: 74
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 75
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "owner@omnibachi.org", operation: register contact, inputs: {first name: "Bhash", last name: "Ganti", current email: "owner@omnibachi.org", web wallet: true}, as: register_contact_case_administrator_registers}
  request: {contact: "owner@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 76
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", waiting email: "owner@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {waiting_email: "owner@omnibachi.org"}}
- case: 77
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "owner@omnibachi.org"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}
  changes:
    - {type: contact, change: updated, record: {stage: kyc_accepted, kyc_grounds: "passport checked"}}
- case: 78
  cr: 1
  caller: "bachi.peachy+new@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", waiting email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 79
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 80
  cr: 1
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 81
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}
  changes:
    - {type: contact, change: updated, record: {stage: kyc_rejected, kyc_grounds: "document expired"}}
- case: 82
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}
  changes: []
- case: 83
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "owner@omnibachi.org", operation: register contact, inputs: {first name: "Bhash", last name: "Ganti", current email: "owner@omnibachi.org", web wallet: true}, as: register_contact_case_administrator_registers}
  request: {contact: "owner@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 84
  cr: 1
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: reject KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 85
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: reject KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 86
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 87
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 88
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: wallet_notice_pending}}
- case: 89
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 90
  cr: 1
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: wallet_holder}}
- case: 91
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 92
  cr: 1
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 93
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "web_mail_client", operation: complete wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 94
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "web_mail_client", operation: complete wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 95
  cr: 1
  caller: "web_shop"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "web_mail_client", operation: complete wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 96
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "web_mail_client", operation: complete wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 97
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: forget_request, change: created, record: {stage: asked}}
- case: 98
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 99
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet", member: "web_shop"}
  changes: []
- case: 100
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 101
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: forget_request, change: created, record: {stage: asked}}
- case: 102
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 103
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet", member: "web_wallet"}
  changes: []
- case: 104
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 105
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes:
    - {type: forget_request, change: updated, record: {stage: settled}}
- case: 106
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes:
    - {type: forget_request, change: updated, record: {stage: settled}}
- case: 107
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: mark forget request overdue, inputs: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes:
    - {type: forget_request, change: updated, record: {stage: settled}}
- case: 108
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: settle forget request, inputs: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 109
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 110
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes:
    - {type: forget_request, change: updated, record: {stage: overdue}}
- case: 111
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: settle forget request, inputs: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 112
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 113
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {}
  changes: []
- case: 114
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {}
  changes: []
```
