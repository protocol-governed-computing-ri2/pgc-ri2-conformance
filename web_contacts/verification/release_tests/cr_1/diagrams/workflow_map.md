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
    workflow_add_note["add note"]
    actor_contacts_administrator(["contacts administrator"]) -->|"add note"| workflow_add_note
    workflow_add_note --> event_note_added>"note added"]
    event_note_added -.-> event_note_added_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| register contact (workflow.register_contact) | intent: register contact | contact registered (event.contact_registered) | nobody yet |
| view contact (workflow.view_contact) | intent: view contact | contact viewed (event.contact_viewed) | nobody yet |
| list contacts (workflow.list_contacts) | intent: list contacts | contacts listed (event.contacts_listed) | nobody yet |
| change contact email (workflow.change_contact_email) | intent: change contact email | contact email changed (event.contact_email_changed) | nobody yet |
| forget contact (workflow.forget_contact) | intent: forget contact | contact forgotten (event.contact_forgotten) | nobody yet |
| verify person (workflow.verify_person) | intent: verify person | person verified (event.person_verified) | nobody yet |
| add note (workflow.add_note) | intent: add note | note added (event.note_added) | nobody yet |
