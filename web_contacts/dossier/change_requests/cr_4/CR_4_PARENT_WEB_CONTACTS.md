# CR_4 Contract · web_contacts

## Non-authoritative

> CR_4 makes the contacts administrator a role that a person holds. The domain owner assigns the role, and a person who holds it acts in it under their own name, so every run names who acted. Each member that calls web_contacts stays a member, and a person stays a person. This change holds only what it changes: the tools compose it with
> the earlier CRs into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The contacts administrator becomes a role. A person acts in it only while they hold it, and the domain owner assigns it and revokes it. Each workflow admits its caller by the kind of actor they act as: the contacts administrator by role, each member by its name, and a person as a person.
2. `scope.owner_principal` · Bhash Ganti, `bachipeachy@gmail.com`, owns web_contacts. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.person` | A person. By the name the platform gives the caller, taken on trust until login arrives. After registration that name is their current email. The cast's sample is Bachi Peachy, `fakepeachy@gmail.com` | Registers, views their own contact, changes their current email, asks to be forgotten | See another person's contact, or change their registration email |
| `actor.contacts_administrator` | A person of the staff, by their sign-in name, who acts as `contacts administrator` while they hold the role. The cases use Bhash Ganti, `bachipeachy@gmail.com`, from the cast | Lists contacts, views any contact, forgets any contact | Register a person, or change a person's names or email addresses |
| `actor.member_domain` | A member. By the name the platform gives a call from another service, `member domain`, such as web_fun | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |
| `actor.web_mail_client` | A member. The name web_mail_client, which the platform gives a request or reply it relays from that member | Sends the notice web_contacts asks for, and replies with the outcome. Asks web_contacts for the person's address at send time | Learn a person's names, keep their address, or ask for the address of a person whose notice is not pending |
| `actor.web_wallet` | A member. The name web_wallet, which the platform gives a request or reply it relays from that member | Enrolls a person web_contacts accepted, and replies once their wallets open. Asks web_contacts for its reference for a person who signed in | Learn the person's name, email address, contact id or KYC grounds |
| `actor.web_shop` | A member. The name web_shop, which the platform gives a request it relays from that member | Asks web_contacts to vouch for a person who signed in | Learn the person's name, email address, contact id, wallet address or KYC grounds |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.register_contact` | `contacts.register` | `actor.person` | Saves the contact awaiting notice, and asks web_mail_client for the notice in the same commit |
| `workflow.view_contact` | `contacts.view` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Shows one contact |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows contacts at every stage but deleted, the new stages too |
| `workflow.change_contact_email` | `contacts.change_email` | `actor.person` | Starts from registered, as in CR_0 |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Forgets a contact at every stage but deleted, and asks web_wallet to forget the person in the same commit |
| `workflow.verify_person` | `contacts.verify` | `actor.member_domain` | Answers yes for a registered contact and for each stage after a KYC decision |
| `workflow.complete_registration` | `contacts.complete_registration` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to registered |
| `workflow.fail_notice` | `contacts.fail_notice` | `actor.web_mail_client`, through its reply, and the notice deadline | Moves a contact awaiting notice to notice failed |
| `workflow.mark_notice_uncertain` | `contacts.mark_notice_uncertain` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to notice uncertain |
| `workflow.retry_notice` | `contacts.retry_notice` | `actor.contacts_administrator` | Moves a failed notice back to awaiting notice, and asks for a new notice |
| `workflow.confirm_non_delivery` | `contacts.confirm_non_delivery` | `actor.contacts_administrator` | Moves an uncertain notice to notice failed |
| `workflow.give_address` | `contacts.give_address` | `actor.web_mail_client`, through the service `address` | Gives the current email of a contact awaiting its notice or its wallet notice |
| `workflow.accept_kyc` | `contacts.accept_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC accepted with its KYC grounds, and asks web_wallet to enroll the person in the same commit |
| `workflow.reject_kyc` | `contacts.reject_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC rejected with its KYC grounds. web_wallet hears nothing |
| `workflow.give_pseudonym` | `contacts.give_pseudonym` | `actor.web_wallet`, through the service `pseudonym` | Gives web_wallet its own reference for a signed-in person at KYC accepted, wallet notice pending or wallet holder |
| `workflow.request_wallet_notice` | `contacts.request_wallet_notice` | `actor.web_wallet`, through its reply "user enrolled" | Moves a contact at KYC accepted to wallet notice pending, and asks web_mail_client for the wallet notice in the same commit |
| `workflow.complete_wallet_notice` | `contacts.complete_wallet_notice` | `actor.web_mail_client`, through its reply "notice sent" | Moves a contact at wallet notice pending to wallet holder |
| `workflow.vouch_for_shopper` | `contacts.vouch_for_shopper` | `actor.web_shop`, through the service `shopper` | Gives web_shop its own reference for a signed-in wallet holder, or nothing |
