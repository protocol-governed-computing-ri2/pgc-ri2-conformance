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
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 14
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}}
  request: {}
  changes: []
- case: 15
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {}
  changes: []
- case: 16
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy+new@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {current_email: "bachi.peachy+new@omnibachi.org"}}
- case: 17
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", current email: "gomer.adams@omnibachi.org"}
  changes: []
- case: 18
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy@omnibachi"}
  changes: []
- case: 19
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy+new@omnibachi.org"}
  changes: []
- case: 20
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy+new@omnibachi.org"}}
  request: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 21
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 22
  caller: ""
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 23
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 24
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wallet_left_out"}}
  request: {contact: "gomer.adams@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 25
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 26
  caller: "web_fun"
  given: []
  request: {current email: "liam.adams@omnibachi.org"}
  changes: []
- case: 27
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 28
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "   "}
  changes: []
- case: 29
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: registered}}
- case: 30
  caller: "web_mail_client"
  given:
    - {caller: "gomer.adams@omnibachi.org", operation: register contact, inputs: {first name: "Gomer", last name: "Adams", current email: "gomer.adams@omnibachi.org"}, as: register_contact_case_wallet_left_out}
  request: {contact: "@register_contact_case_wallet_left_out"}
  changes:
    - {type: contact, change: updated, record: {stage: registered}}
- case: 31
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 32
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_failed}}
- case: 33
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 34
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_uncertain}}
- case: 35
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: awaiting_notice}}
- case: 36
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 37
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 38
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: notice_failed}}
- case: 39
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 40
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 41
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 42
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 43
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 44
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 45
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 46
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: fail notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 47
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: mark notice uncertain, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 48
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 49
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy+new@omnibachi.org"}}
  request: {contact: "bachi.peachy+new@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 50
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: change contact email, inputs: {contact: "bachi.peachy@omnibachi.org", current email: "bachi.peachy+new@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: forget contact, inputs: {contact: "bachi.peachy+new@omnibachi.org"}}
  request: {first name: "Liam", current email: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: created, record: {stage: awaiting_notice}}
- case: 51
  caller: "isha.adams@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}}
  request: {first name: "Isha", last name: "Adams", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 52
  caller: "isha.adams@omnibachi.org"
  given: []
  request: {first name: "Isha", last name: "Adams", current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 53
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}
  changes:
    - {type: contact, change: updated, record: {stage: kyc_accepted, kyc_grounds: "passport checked"}}
- case: 54
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 55
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "owner@omnibachi.org", operation: register contact, inputs: {first name: "Bhash", last name: "Ganti", current email: "owner@omnibachi.org", web wallet: true}, as: register_contact_case_administrator_registers}
  request: {contact: "owner@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 56
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 57
  cr: 1
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 58
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}
  changes:
    - {type: contact, change: updated, record: {stage: kyc_rejected, kyc_grounds: "document expired"}}
- case: 59
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}
  changes: []
- case: 60
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "owner@omnibachi.org", operation: register contact, inputs: {first name: "Bhash", last name: "Ganti", current email: "owner@omnibachi.org", web wallet: true}, as: register_contact_case_administrator_registers}
  request: {contact: "owner@omnibachi.org", KYC grounds: "passport checked"}
  changes: []
- case: 61
  cr: 1
  caller: "web_fun"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: reject KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 62
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: reject KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "document expired"}}
  request: {contact: "bachi.peachy@omnibachi.org"}
  changes:
    - {type: contact, change: updated, record: {stage: forgotten}}
- case: 63
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 64
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {current email: "bachi.peachy@omnibachi.org"}
  changes: []
- case: 65
  cr: 1
  caller: "web_wallet"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes:
    - {type: contact, change: updated, record: {stage: wallet_notice_pending}}
- case: 66
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 67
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
- case: 68
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 69
  cr: 1
  caller: "web_mail_client"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: accept KYC, inputs: {contact: "bachi.peachy@omnibachi.org", KYC grounds: "passport checked"}}
    - {caller: "web_wallet", operation: request wallet notice, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 70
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
- case: 71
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
- case: 72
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
- case: 73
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
- case: 74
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
- case: 75
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 76
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet", member: "web_shop"}
  changes: []
- case: 77
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 78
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
- case: 79
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 80
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet", member: "web_wallet"}
  changes: []
- case: 81
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {contact: "@register_contact_case_wants_wallet"}
  changes: []
- case: 82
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
- case: 83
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
- case: 84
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
- case: 85
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 86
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
- case: 87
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
- case: 88
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
    - {caller: "owner@omnibachi.org", acting_as: "contacts administrator", operation: ask web_wallet to forget, inputs: {contact: "@register_contact_case_wants_wallet"}, as: ask_web_wallet_to_forget_case_asks_again}
  request: {forget request: "@ask_web_wallet_to_forget_case_asks_again"}
  changes: []
- case: 89
  cr: 1
  caller: "owner@omnibachi.org"
  acting_as: "contacts administrator"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {}
  changes: []
- case: 90
  cr: 1
  caller: "bachi.peachy@omnibachi.org"
  given:
    - {caller: "bachi.peachy@omnibachi.org", operation: register contact, inputs: {first name: "Bachi", last name: "Peachy", current email: "bachi.peachy@omnibachi.org", web wallet: true}, as: register_contact_case_wants_wallet}
    - {caller: "web_mail_client", operation: complete registration, inputs: {contact: "@register_contact_case_wants_wallet"}}
    - {caller: "bachi.peachy@omnibachi.org", operation: forget contact, inputs: {contact: "bachi.peachy@omnibachi.org"}}
  request: {}
  changes: []
```
