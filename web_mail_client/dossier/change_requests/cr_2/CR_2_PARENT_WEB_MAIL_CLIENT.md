# CR_2 Contract · web_mail_client

## Non-authoritative

> CR_2 makes the mailbox owner a role that a person holds. The domain owner assigns the role, and a person who holds it reads and sends the mailbox's mail under their own name, so every run names who acted. web_contacts stays a member. This change holds only what it changes: the tools compose it with
> the earlier CRs into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The mailbox owner becomes a role. A person acts in it only while they hold it, and the domain owner assigns it and revokes it. Each workflow admits its caller by the kind of actor they act as: the mailbox owner by role, and web_contacts by its name.
2. `scope.owner_principal` · Bhash Ganti, `bachipeachy@gmail.com`, owns web_mail_client. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.mailbox_owner` | A person of the staff, by their sign-in name, who acts as `mailbox owner` while they hold the role. The cases use Bachi Peachy, `fakepeachy@gmail.com`, from the cast | Sets up the mailbox once, at first start; lists the inbox; opens, marks and sends messages | Use the service under any other name |
| `actor.web_contacts` | A member. The name web_contacts, which the platform gives a request it relays from that member. The service reads that name and never grants it | Asks for a notice to a registered person, naming the person by its own reference. Gives the person's address when web_mail_client asks for it | Send any other message, or read the inbox |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.list_inbox` | `web_mail_client.list_inbox` | `actor.mailbox_owner` | Lists one page of the inbox |
| `workflow.open_message` | `web_mail_client.open_message` | `actor.mailbox_owner` | Shows one message |
| `workflow.mark_message` | `web_mail_client.mark_message` | `actor.mailbox_owner` | Sets one mark of one message |
| `workflow.send_message` | `web_mail_client.send_message` | `actor.mailbox_owner` | Sends one message |
| `workflow.send_notice` | `web_mail_client.send_notice` | `actor.web_contacts`, through the services `notice` and `wallet notice` | Sends web_contacts' notice, or its wallet notice, to the address web_contacts gives at send time |
