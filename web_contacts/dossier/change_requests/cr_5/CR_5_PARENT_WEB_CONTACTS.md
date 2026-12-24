# CR_5 Contract · web_contacts

## Non-authoritative

> CR_5 lets a person and the contacts administrator name a contact by its current email address,
> which they know, instead of the contact's number, which they lose track of. The members' replies
> still name a contact by its number. The administrator now proves their address with a sign-in
> link. This change holds only what it changes: the tools compose it with the earlier CRs into the
> full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · Each workflow a person or the contacts administrator starts on one contact finds it by its current email address, which is unique within the service. A request that names an address no contact holds is refused, as a missing number was. The workflows that answer a member's reply or request keep the contact's number. A person signs in by link, so the administrator is the person who proves their address, acting in the role the owner gave them.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.contacts_administrator` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `contacts administrator` while they hold the role. The cases use Bhash Ganti, the owner, from the cast | Lists contacts, views any contact, forgets any contact | Register a person, or change a person's names or email addresses |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.view_contact` | `contacts.view` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Shows one contact |
| `workflow.change_contact_email` | `contacts.change_email` | `actor.person` | Starts from registered, as in CR_0 |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Forgets a contact at every stage but deleted, and asks web_wallet to forget the person in the same commit |
| `workflow.retry_notice` | `contacts.retry_notice` | `actor.contacts_administrator` | Moves a failed notice back to awaiting notice, and asks for a new notice |
| `workflow.confirm_non_delivery` | `contacts.confirm_non_delivery` | `actor.contacts_administrator` | Moves an uncertain notice to notice failed |
| `workflow.accept_kyc` | `contacts.accept_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC accepted with its KYC grounds, and asks web_wallet to enroll the person in the same commit |
| `workflow.reject_kyc` | `contacts.reject_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC rejected with its KYC grounds. web_wallet hears nothing |
