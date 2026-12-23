# CR_1 Contract · web_contacts

## Non-authoritative

> CR_1 is the mail path of the `web` federation. Registration waits for its notice, which
> web_mail_client sends under web_contacts' reference for the person, asking web_contacts for the
> address at send time. A person may be forgotten at every stage, also while the notice waits. This
> change holds only what it changes: the tools compose it with CR_0 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_1 makes registration wait for its notice. web_mail_client sends the notice, under web_contacts' reference for the person, and asks web_contacts for the address at send time. A person may be forgotten at every stage. web_contacts becomes an authority, and accepts the `web` federation.
2. `scope.authority` · This amends CR_0's `scope.authority`: web_contacts claims authority of its own. It holds people's names and email addresses, so its owner, not the platform's domains authority, decides every change to its rules.
3. `scope.federation` · The `web` federation may compose web_contacts. Its manifest lets web_contacts ask web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send time. No other federation may compose web_contacts.
4. `scope.later` · This change leaves out KYC, its stages and the wallet enrollment, which the wallet path adds; a forget request to another member, which the wallet path adds with web_wallet's enrollment; login and its link, which a later slice adds, amending CR_0's login rows; the `web` federation's manifest, which its steward writes; and "my contact", a person's view of their own contact found by their name, which comes with login and needs a query the caller's name binds. Nothing waits on a decision.
5. `scope.first_response` · The first response keeps CR_0's words, “Thank you for registering.” A later change may say that the registration waits for its email.
6. `scope.address_service` · The address service answers `address given`, with the field `current email`; `refused, notice not pending`; or `refused`. web_mail_client's CR_0 asks for it with the same answers.
7. `purpose.same_as_before` · Every request, status and record of CR_0 stays as it states it, apart from the stages this change adds. Every run case of CR_0 gives the same outcome.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.stage` | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted | A KYC decision |
| `term.notice` | The email web_mail_client sends a person who registers | The wallet email |
| `term.reference` | web_contacts' own reference for a contact, which it gives one member alone | The contact id |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_mail_client` | The name web_mail_client, which the platform gives a request or reply it relays from that member | Sends the notice web_contacts asks for, and replies with the outcome. Asks web_contacts for the person's address at send time | Learn a person's names, keep their address, or ask for the address of a person whose notice is not pending |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.register_contact` | `contacts.register` | `actor.person` | Saves the contact awaiting notice, and asks web_mail_client for the notice in the same commit |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows contacts at every stage but deleted |
| `workflow.change_contact_email` | `contacts.change_email` | `actor.person` | Starts from registered, as in CR_0 |
| `workflow.verify_person` | `contacts.verify` | `actor.member_domain` | Answers yes only for a registered contact |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Forgets a contact at every stage but deleted |
| `workflow.complete_registration` | `contacts.complete_registration` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to registered |
| `workflow.fail_notice` | `contacts.fail_notice` | `actor.web_mail_client`, through its reply, and the notice deadline | Moves a contact awaiting notice to notice failed |
| `workflow.mark_notice_uncertain` | `contacts.mark_notice_uncertain` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to notice uncertain |
| `workflow.retry_notice` | `contacts.retry_notice` | `actor.contacts_administrator` | Moves a failed notice back to awaiting notice, and asks for a new notice |
| `workflow.confirm_non_delivery` | `contacts.confirm_non_delivery` | `actor.contacts_administrator` | Moves an uncertain notice to notice failed |
| `workflow.give_address` | `contacts.give_address` | `actor.web_mail_client`, through the service `address` | Gives the current email of a contact awaiting its notice |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.registration_completed` | `workflow.complete_registration` | Once per completed registration | The contact and its web wallet choice | KYC, in the wallet path, for a person who wants a wallet |
| `event.notice_failed` | `workflow.fail_notice` | Once per failed notice | The contact | Nobody yet |
| `event.notice_uncertain` | `workflow.mark_notice_uncertain` | Once per uncertain notice | The contact | Nobody yet |
| `event.notice_retried` | `workflow.retry_notice` | Once per retry | The contact | Nobody yet |
| `event.non_delivery_confirmed` | `workflow.confirm_non_delivery` | Once per confirmed non-delivery | The contact | Nobody yet |
| `event.address_given` | `workflow.give_address` | Once per address given | Nothing | Nobody yet |

### What we keep

1. `policy.asks_notice` · This amends CR_0's later notice: web_mail_client no longer hears an event to send the notice. web_contacts asks for the notice itself, under its own service authority, so sending it needs no registered person.
2. `policy.mail_reaches` · web_mail_client reaches web_contacts through a reply to its notice request and through an interactive request for the address. The platform relays each and names its sender.
3. `policy.settles_once` · A reply or a deadline settles a contact only while it awaits its notice. A late reply changes nothing.
4. `policy.new_stages` · The contact's stage gains three values: awaiting notice, notice failed and notice uncertain. No field changes.
5. `policy.migration` · Every contact registered before this change stays registered when the release takes effect. Nothing asks for a notice for it.
6. `policy.reference` · Each member knows a contact only by web_contacts' reference for it: a keyed hash of the contact id and the member's name, under web_contacts' secret. Each member gets its own, and only web_contacts can tell which contact a reference names.
7. `policy.upkeep_from_registered` · Each upkeep operation of CR_0 stays as it was. Changing a current email still starts from registered.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.notice_deadline` | How long a notice may wait for its reply | 900 seconds after registration or a retry |
| `setting.address_wait` | How long the address service may take | 30 seconds |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.await_notice` | `record.contact` | – | `workflow.register_contact` | Awaiting notice |
| `transition.complete` | `record.contact` | Awaiting notice | `workflow.complete_registration` | Registered |
| `transition.fail` | `record.contact` | Awaiting notice | `workflow.fail_notice` | Notice failed |
| `transition.uncertain` | `record.contact` | Awaiting notice | `workflow.mark_notice_uncertain` | Notice uncertain |
| `transition.retry` | `record.contact` | Notice failed | `workflow.retry_notice` | Awaiting notice |
| `transition.confirm` | `record.contact` | Notice uncertain | `workflow.confirm_non_delivery` | Notice failed |
| `transition.forget_any` | `record.contact` | Registered, awaiting notice, notice failed or notice uncertain | `workflow.forget_contact` | Deleted |

1. `privacy.address` · web_contacts gives the address only to web_mail_client's run that sends the notice. No trail entry, reply, event or evidence record holds it.
2. `privacy.other_members` · web_mail_client keeps nothing about a person, and its trail holds only web_contacts' reference, which no one can resolve once the contact is deleted. So forgetting asks no other member to forget. The first member that keeps something about a person, web_wallet's identity, adds that request.

### Rules for every workflow

1. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
2. `testing.after_notice` · The examples use the cast of CR_0. A case that changes, forgets or verifies a contact now starts after the contact's notice completes. Each such case of CR_0 gives the same outcome.
