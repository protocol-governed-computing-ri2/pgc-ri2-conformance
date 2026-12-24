# Workflow map

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    workflow_register_contact["register contact"]
    actor_person(["person"]) -->|"register contact"| workflow_register_contact
    workflow_register_contact --> event_contact_registered>"contact registered"]
    event_contact_registered -.-> event_contact_registered_none["no listener yet"]
    workflow_view_contact["view contact"]
    actor_person(["person"]) -->|"view contact"| workflow_view_contact
    actor_contacts_administrator(["contacts administrator"]) -->|"view contact"| workflow_view_contact
    workflow_view_contact --> event_contact_viewed>"contact viewed"]
    event_contact_viewed -.-> event_contact_viewed_none["no listener yet"]
    workflow_list_contacts["list contacts"]
    actor_contacts_administrator(["contacts administrator"]) -->|"list contacts"| workflow_list_contacts
    workflow_list_contacts --> event_contacts_listed>"contacts listed"]
    event_contacts_listed -.-> event_contacts_listed_none["no listener yet"]
    workflow_change_contact_email["change contact email"]
    actor_person(["person"]) -->|"change contact email"| workflow_change_contact_email
    workflow_change_contact_email --> event_contact_email_changed>"contact email changed"]
    event_contact_email_changed -.-> event_contact_email_changed_none["no listener yet"]
    workflow_forget_contact["forget contact"]
    actor_person(["person"]) -->|"forget contact"| workflow_forget_contact
    actor_contacts_administrator(["contacts administrator"]) -->|"forget contact"| workflow_forget_contact
    workflow_forget_contact --> event_contact_forgotten>"contact forgotten"]
    event_contact_forgotten -.-> event_contact_forgotten_none["no listener yet"]
    workflow_verify_person["verify person"]
    actor_member_domain(["member domain"]) -->|"verify person"| workflow_verify_person
    workflow_verify_person --> event_person_verified>"person verified"]
    event_person_verified -.-> event_person_verified_none["no listener yet"]
    workflow_complete_registration["complete registration"]
    actor_web_mail_client(["web_mail_client"]) -->|"complete registration"| workflow_complete_registration
    workflow_complete_registration --> event_registration_completed>"registration completed"]
    event_registration_completed -.-> event_registration_completed_none["no listener yet"]
    workflow_fail_notice["fail notice"]
    actor_web_mail_client(["web_mail_client"]) -->|"fail notice"| workflow_fail_notice
    workflow_fail_notice --> event_notice_failed>"notice failed"]
    event_notice_failed -.-> event_notice_failed_none["no listener yet"]
    workflow_mark_notice_uncertain["mark notice uncertain"]
    actor_web_mail_client(["web_mail_client"]) -->|"mark notice uncertain"| workflow_mark_notice_uncertain
    workflow_mark_notice_uncertain --> event_notice_uncertain>"notice uncertain"]
    event_notice_uncertain -.-> event_notice_uncertain_none["no listener yet"]
    workflow_retry_notice["retry notice"]
    actor_contacts_administrator(["contacts administrator"]) -->|"retry notice"| workflow_retry_notice
    workflow_retry_notice --> event_notice_retried>"notice retried"]
    event_notice_retried -.-> event_notice_retried_none["no listener yet"]
    workflow_confirm_non_delivery["confirm non-delivery"]
    actor_contacts_administrator(["contacts administrator"]) -->|"confirm non-delivery"| workflow_confirm_non_delivery
    workflow_confirm_non_delivery --> event_non_delivery_confirmed>"non-delivery confirmed"]
    event_non_delivery_confirmed -.-> event_non_delivery_confirmed_none["no listener yet"]
    workflow_give_address["give address"]
    actor_web_mail_client(["web_mail_client"]) -->|"give address"| workflow_give_address
    workflow_give_address --> event_address_given>"address given"]
    event_address_given -.-> event_address_given_none["no listener yet"]
    workflow_accept_kyc["accept KYC"]
    actor_contacts_administrator(["contacts administrator"]) -->|"accept KYC"| workflow_accept_kyc
    workflow_accept_kyc --> event_kyc_accepted>"KYC accepted"]
    event_kyc_accepted -.-> event_kyc_accepted_none["no listener yet"]
    workflow_reject_kyc["reject KYC"]
    actor_contacts_administrator(["contacts administrator"]) -->|"reject KYC"| workflow_reject_kyc
    workflow_reject_kyc --> event_kyc_rejected>"KYC rejected"]
    event_kyc_rejected -.-> event_kyc_rejected_none["no listener yet"]
    workflow_give_pseudonym["give pseudonym"]
    actor_web_wallet(["web_wallet"]) -->|"give pseudonym"| workflow_give_pseudonym
    workflow_give_pseudonym --> event_pseudonym_given>"pseudonym given"]
    event_pseudonym_given -.-> event_pseudonym_given_none["no listener yet"]
    workflow_request_wallet_notice["request wallet notice"]
    actor_web_wallet(["web_wallet"]) -->|"request wallet notice"| workflow_request_wallet_notice
    workflow_request_wallet_notice --> event_wallet_notice_requested>"wallet notice requested"]
    event_wallet_notice_requested -.-> event_wallet_notice_requested_none["no listener yet"]
    workflow_complete_wallet_notice["complete wallet notice"]
    actor_web_mail_client(["web_mail_client"]) -->|"complete wallet notice"| workflow_complete_wallet_notice
    workflow_complete_wallet_notice --> event_wallet_notice_sent>"wallet notice sent"]
    event_wallet_notice_sent -.-> event_wallet_notice_sent_none["no listener yet"]
    workflow_vouch_for_shopper["vouch for shopper"]
    actor_web_shop(["web_shop"]) -->|"vouch for shopper"| workflow_vouch_for_shopper
    workflow_vouch_for_shopper --> event_shopper_vouched_for>"shopper vouched for"]
    event_shopper_vouched_for -.-> event_shopper_vouched_for_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| register contact (workflow.register_contact) | intent: register contact | contact registered (event.contact_registered) | nobody yet |
| view contact (workflow.view_contact) | intent: view contact | contact viewed (event.contact_viewed) | nobody yet |
| list contacts (workflow.list_contacts) | intent: list contacts | contacts listed (event.contacts_listed) | nobody yet |
| change contact email (workflow.change_contact_email) | intent: change contact email | contact email changed (event.contact_email_changed) | nobody yet |
| forget contact (workflow.forget_contact) | intent: forget contact | contact forgotten (event.contact_forgotten) | nobody yet |
| verify person (workflow.verify_person) | intent: verify person | person verified (event.person_verified) | nobody yet |
| complete registration (workflow.complete_registration) | intent: complete registration | registration completed (event.registration_completed) | nobody yet |
| fail notice (workflow.fail_notice) | intent: fail notice | notice failed (event.notice_failed) | nobody yet |
| mark notice uncertain (workflow.mark_notice_uncertain) | intent: mark notice uncertain | notice uncertain (event.notice_uncertain) | nobody yet |
| retry notice (workflow.retry_notice) | intent: retry notice | notice retried (event.notice_retried) | nobody yet |
| confirm non-delivery (workflow.confirm_non_delivery) | intent: confirm non-delivery | non-delivery confirmed (event.non_delivery_confirmed) | nobody yet |
| give address (workflow.give_address) | intent: give address | address given (event.address_given) | nobody yet |
| accept KYC (workflow.accept_kyc) | intent: accept KYC | KYC accepted (event.kyc_accepted) | nobody yet |
| reject KYC (workflow.reject_kyc) | intent: reject KYC | KYC rejected (event.kyc_rejected) | nobody yet |
| give pseudonym (workflow.give_pseudonym) | intent: give pseudonym | pseudonym given (event.pseudonym_given) | nobody yet |
| request wallet notice (workflow.request_wallet_notice) | intent: request wallet notice | wallet notice requested (event.wallet_notice_requested) | nobody yet |
| complete wallet notice (workflow.complete_wallet_notice) | intent: complete wallet notice | wallet notice sent (event.wallet_notice_sent) | nobody yet |
| vouch for shopper (workflow.vouch_for_shopper) | intent: vouch for shopper | shopper vouched for (event.shopper_vouched_for) | nobody yet |
