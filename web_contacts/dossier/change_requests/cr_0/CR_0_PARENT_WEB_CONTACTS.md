# CR_0 Contract · web_contacts

## Non-authoritative

> web_contacts is the first domain of the PGC conformance suite. It keeps one contact for each
> person who registers, and it is the single place the family of web services learns who a person
> is. Before another service helps someone, it asks web_contacts whether that person is registered.
>
> This parent names the actors, the workflows each may start, the contact record, its lifecycle,
> the rules for every workflow and what stays private. Each child says what its one workflow does.
> The platform's state workflows carry out every change to a record when a domain workflow asks.
>
> Register is the genesis workflow: nothing else runs until a contact exists. List comes next,
> because the administrator learns from it which contact to view or forget. Workflows that only look
> come before those that change something. Forget comes last, because nobody can undo it.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_contacts`. The web_contacts domain owner decides every rule here.
2. `purpose.summary` · web_contacts keeps one contact for each person who registers. A person gives their names, their current email and whether they want a wallet. The service refuses a person already registered. It saves a new contact and announces it. web_mail then thanks the person, and KYC review starts for a person who wants a wallet. Every other member asks web_contacts whether a caller is registered before it serves them.
3. `purpose.registration` · A new person registers with a required first name, an optional middle and last name, a required current email and a web wallet choice of Yes or No. The service adds the registration email, a copy of the current email that never changes.
4. `purpose.outcomes` · Registration ends in one of three ways. A person already in the contacts database is refused, and login sends them a link. A new person who wants no wallet needs no identity check (KYC): the service saves them, and web_mail sends “Thank you for registering.” A new person who wants a wallet must pass KYC before the wallet opens.
5. `purpose.events_now` · CR_0 records each later step as an event now, and later members act on it.
6. `purpose.upkeep` · CR_0 holds registration and the upkeep of a contact, so its workflows use every record state workflow.
7. `purpose.fields_up_front` · The owner defines every field the domain needs up front, to keep later changes small.
8. `purpose.one_database` · The service keeps every contact in one database that people can read. Its key, the registration email, is unique and never changes. Mail providers give each address to one mailbox, and the service relies on that.
9. `purpose.single_source` · No other web_* domain serves a person who is not in the contacts database. web_contacts is the single source of people and the way into every other service. For example, a person plays no web_fun game until they register.
10. `purpose.cast` · The conformance suite draws its people from one reusable cast: Bachi Peachy, Bhash Ganti, Bachi, Gomer Adams, Isha Adams and Liam Adams.
11. `scope.authority` · In CR_0 the platform's domain authority governs web_contacts. web_contacts reads no other domain, and no federation includes it yet.
12. `scope.subdomain` · web_contacts has one subdomain, `contacts`: who the registered people are, and how to reach them.
13. `scope.later` · Later changes add the thank-you notice from web_mail, KYC review with its stages, its grounds and the wallet address, login with its link, the opening of a wallet by web_wallet, each other member's call to verify, and real sign-in security. web_mail and the KYC reviewer then hear web_contacts' events, and each member asks web_contacts whether a caller is registered. Nothing waits on a decision.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.thank_you_notice` | web_mail hears `event.contact_registered` | Sends “Thank you for registering.” The registration waits at a pending stage until the notice goes out |
| `scope.kyc_review` | The KYC reviewer hears `event.contact_registered` when the web wallet choice is Yes | Accepts or rejects. web_contacts hears the decision, moves the stage, and sets the KYC grounds and, on acceptance, the wallet address |
| `scope.login` | Login | Sends the login link to a person registration refused as already registered |
| `scope.open_wallet` | web_wallet hears the wallet address of an accepted person, and nothing else | Opens the wallet. web_mail then sends the person a second email |
| `scope.verify_callers` | Every other member calls `contacts.verify` before it serves a caller | Refuses a caller who is not registered |

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.contact` | The record of one registered person | A person's account in another domain |
| `term.current_email` | Where the service writes to the person. It may change | Registration email |
| `term.registration_email` | The email address the person registered with: the contact's key. It never changes | Current email |
| `term.forget` | Delete a contact for good, which frees its addresses | Erase some fields |
| `term.kyc` | The check of a person's identity before a wallet opens | Registration |
| `term.wallet_address` | The pseudonymous account web_wallet knows a person by | The contact id |
| `term.verify` | Answer another member whether a caller is registered | View |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.person` | By the name the platform gives the caller, taken on trust until login arrives. After registration that name is their current email. The cast's sample is Bachi Peachy, `fakepeachy@gmail.com` | Registers, views their own contact, changes their current email, asks to be forgotten | See another person's contact, or change their registration email |
| `actor.contacts_administrator` | Signs in as `contacts administrator`, taken on trust. In the cast, Bhash Ganti | Lists contacts, views any contact, forgets any contact | Register a person, or change a person's names or email addresses |
| `actor.member_domain` | By the name the platform gives a call from another service, `member domain`, such as web_fun | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.register_contact` | `contacts.register` | `actor.person` | Creates a contact |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows many contacts |
| `workflow.view_contact` | `contacts.view` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Shows one contact |
| `workflow.verify_person` | `contacts.verify` | `actor.member_domain` | Says whether a person is registered |
| `workflow.change_contact_email` | `contacts.change_email` | `actor.person`, for their own | Replaces the current email |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Deletes the contact |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.contact_registered` | `workflow.register_contact` | Once per successful run | The contact id and the web wallet choice | Nobody yet |
| `event.contacts_listed` | `workflow.list_contacts` | Once per successful run | Nothing | Nobody yet |
| `event.contact_viewed` | `workflow.view_contact` | Once per successful run | Nothing | Nobody yet |
| `event.person_verified` | `workflow.verify_person` | Once per successful run | Nothing | Nobody yet |
| `event.contact_email_changed` | `workflow.change_contact_email` | Once per successful run | The contact id | Nobody yet |
| `event.contact_forgotten` | `workflow.forget_contact` | Once per successful run | The contact id | Nobody yet |

### What we keep

1. `policy.one_record` · The service keeps one record type, the contact, in the subdomain `contacts`. It starts with no contacts. The contact holds no date of its own: the platform's record envelope keeps when it was created and last changed. It holds no handle. The KYC member keeps a person's KYC evidence in its own records.

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.contact` | `contact_id` | An identifier the platform assigns at registration. It holds no personal detail, and events and the activity trail use it in place of an email address | As given | Nobody. Nobody reuses it |
| `record.contact` | `first_name` | The person's first name. Every contact has one | As typed | Nobody in CR_0. Forget deletes it with the contact |
| `record.contact` | `middle_name` | The person's middle name | As typed | Nobody in CR_0 |
| `record.contact` | `last_name` | The person's last name | As typed | Nobody in CR_0 |
| `record.contact` | `current_email` | Where we write to the person. No two contacts share one | Prepared, as `policy.email_prepared` says | `workflow.change_contact_email` |
| `record.contact` | `registration_email` | A copy of the current email, made when the contact is created. It is the contact's key | Prepared | Nobody |
| `record.contact` | `web_wallet` | Whether the person wants a wallet | Yes or No | Nobody in CR_0 |
| `record.contact` | `stage` | Registered or deleted. A later change adds the KYC stages | One of the stages | `workflow.forget_contact` moves registered to deleted |
| `record.contact` | `kyc_grounds` | Why the reviewer accepted or rejected. Empty in CR_0 | Text | A later change sets it once |
| `record.contact` | `wallet_address` | The person's pseudonymous account. web_wallet knows the person only by it. Empty in CR_0 | Text | A later change sets it once, when KYC accepts the person |

2. `policy.email_prepared` · The service keeps each name as typed and writes each email address in lower case. It ignores the spaces at either end, and letter case, when it compares entries. An entry of spaces only counts as left out.
3. `policy.email_taken` · Two registrations are the same person when their email addresses match, ignoring letter case and the spaces at either end. The service refuses an address that matches any contact's registration email or current email.
4. `policy.email_key` · The registration email is the contact's key. It is unique, and it never changes.
5. `policy.email_as_written` · The service compares email addresses as written. `fakepeachy+new@gmail.com` and `fake.peachy@gmail.com` differ from `fakepeachy@gmail.com`, even where the mail provider delivers them to one mailbox.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.longest_name` | The longest name, for each of the first, middle and last names. The business may change it without changing the rules | 100 characters |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.register` | `record.contact` | Nothing | `workflow.register_contact` | registered |
| `transition.change_email` | `record.contact` | registered | `workflow.change_contact_email` | registered |
| `transition.forget` | `record.contact` | registered | `workflow.forget_contact` | deleted |

1. `policy.forget_frees` · Forget deletes the contact. Its registration email and current email are free again, and its contact id is never given again.
2. `privacy.no_personal_details` · Names and email addresses never appear in an event or the activity trail. An event carries the contact id, and the web wallet choice when it has one. Only web_contacts holds the link between a contact and its wallet address. web_wallet never reads web_contacts.
3. `privacy.activity_trail` · Each request, answered or refused, adds one entry to the activity trail: who asked, the operation, the time, the request identity, the contact id when there is one, and the outcome. The administrator reads the trail. Nobody edits it or removes an entry.
4. `privacy.contacts_file` · After each commit, the platform writes `data/web_contacts/contacts.json`: every registered contact, keyed by registration email. People read it. Nobody edits it. The record store stays the truth, and the state workflows alone change it.

### Rules for every workflow

1. `policy.check_order` · The service checks who is asking first, then that each entry is of the right kind and that nothing unexpected was sent, then the child's refusals in row order. The caller sees only the first failure. The platform words the message for an entry of the wrong kind, such as a web wallet choice that is neither Yes nor No.
2. `policy.upkeep_refusal` · Each upkeep workflow names a contact by its contact id. It refuses a caller who may not start it, or who names a contact that does not exist or is not theirs, with “Not authorized.” The caller cannot tell these apart.
3. `policy.no_other_change` · CR_0 lets no other field change. A later change may let the names or the web wallet choice change.
4. `policy.retries` · A request may carry a request identity. When a request arrives again under the same identity, the platform repeats the first outcome and message, and changes nothing. The repeat gives back the contact id a registration gave, and never a personal field, even after the contact is forgotten. The platform refuses the same identity with other input.
5. `policy.on_refusal` · A refusal changes nothing and announces nothing.
6. `testing.cast` · Every case draws its people from the cast in `pgc-ri2-conformance/cast/CAST.json`: Bachi Peachy (`fakepeachy@gmail.com`, wallet Yes), Bhash Ganti (`bachipeachy@gmail.com`, wallet Yes, the contacts administrator), Bachi (`centristuprising@gmail.com`, wallet Yes), Gomer Adams (`gomer.adams@omnibachi.org`, wallet No), Isha Adams (`isha.adams@omnibachi.org`, wallet No) and Liam Adams (`liam.adams@omnibachi.org`, wallet No). A mistake in a case is one a cast member makes while typing. No case makes up a person.
