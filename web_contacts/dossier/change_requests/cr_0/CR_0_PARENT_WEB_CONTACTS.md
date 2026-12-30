# CR_0 · web_contacts

## Non-authoritative

> web_contacts is the first domain of the PGC conformance suite. It keeps one contact for each
> person who registers, and it is the single place the family of web services learns who a person
> is. Before another service helps someone, it asks web_contacts whether that person is registered.
>
> This parent names the actors, the workflows each may start, the contact record, its lifecycle,
> the rules for every workflow and what stays private. Each child says what its one workflow does.
> The platform's state operations carry out every change to a record when a domain workflow asks.
>
> Register is the genesis workflow: nothing else runs until a contact exists. List comes next,
> because the administrator learns from it which contact to view or forget. Workflows that only look
> come before those that change something. Forget comes last, because nobody can undo it.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
>
> ## Problem statement · `web_contacts`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_contacts` | `CR_0`: the domain, its contact record, registration and the notice it waits for, the contact's upkeep, and the check every other member makes | The web_contacts owner | The worker, as the owner's proxy | Owner, at instance 7 |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Register contact | A person who is new to the web services registers once, and every other service then knows them. | [CR_0_REGISTER_CONTACT.md](CR_0_REGISTER_CONTACT.md) |
> | List contacts | The administrator sees who is registered, and finds the contact to view or forget. | [CR_0_LIST_CONTACTS.md](CR_0_LIST_CONTACTS.md) |
> | View contact | A person checks what the service holds about them. | [CR_0_VIEW_CONTACT.md](CR_0_VIEW_CONTACT.md) |
> | Verify person | Before another member serves someone, it asks web_contacts whether that person is registered, and learns nothing more. | [CR_0_VERIFY_PERSON.md](CR_0_VERIFY_PERSON.md) |
> | Change contact email | A person moves to a new mailbox and keeps their contact. | [CR_0_CHANGE_CONTACT_EMAIL.md](CR_0_CHANGE_CONTACT_EMAIL.md) |
> | Confirm contact email | A person proves that a new address is theirs by signing in with it. | [CR_0_CONFIRM_CONTACT_EMAIL.md](CR_0_CONFIRM_CONTACT_EMAIL.md) |
> | Forget contact | A person leaves for good, or the administrator removes a contact. | [CR_0_FORGET_CONTACT.md](CR_0_FORGET_CONTACT.md) |
> | Complete registration | A sent notice completes the registration. | [CR_0_COMPLETE_REGISTRATION.md](CR_0_COMPLETE_REGISTRATION.md) |
> | Fail notice | A notice that was not sent fails. | [CR_0_FAIL_NOTICE.md](CR_0_FAIL_NOTICE.md) |
> | Mark notice uncertain | A lost answer leaves the notice uncertain. | [CR_0_MARK_NOTICE_UNCERTAIN.md](CR_0_MARK_NOTICE_UNCERTAIN.md) |
> | Retry notice | The administrator retries a failed notice. | [CR_0_RETRY_NOTICE.md](CR_0_RETRY_NOTICE.md) |
> | Confirm non-delivery | An uncertain notice may be confirmed lost. | [CR_0_CONFIRM_NON_DELIVERY.md](CR_0_CONFIRM_NON_DELIVERY.md) |
> | Give address | web_mail_client learns the address only to send a pending notice. | [CR_0_GIVE_ADDRESS.md](CR_0_GIVE_ADDRESS.md) |
>
> ---
>
> ### Q1 · What is the domain name?
>
> `Q1.1` `web_contacts`
>
> ### Q2 · What is the domain for?
>
> `Q2.1` The requirements, in summary.
>
> 1. `Q2.2` A new person registers with these entries:
>    - `Q2.3` first name: required. Letters, digits and other characters are fine;
>    - `Q2.4` middle name: optional, empty when left out;
>    - `Q2.5` last name: optional, empty when left out;
>    - `Q2.6` current email: required, the address the person writes from;
>    - `Q2.7` web wallet: optional, Yes or No, No when left out.
> 2. `Q2.8` The service adds the registration email: a copy of the current email that never changes.
> 3. `Q2.9` Registration ends in one of three ways:
>    - `Q2.10` The person is already in the contacts database. The service refuses the registration,
>      and the person signs in with their current address instead.
>    - `Q2.11` The person is new and wants no wallet. The person needs no identity check (KYC). The
>      service saves them, and web_mail_client sends their notice.
>    - `Q2.12` The person is new and wants a wallet. The person must pass KYC before the wallet opens.
> 4. `Q2.13` CR_0 records each later step as an event now, and later members act on it.
> 5. `Q2.14` CR_0 holds registration and the upkeep of a contact, so its workflows use every record
>    state operation.
> 6. `Q2.15` The owner defines every field the domain needs up front, to keep later CRs small.
> 7. `Q2.16` The service keeps every contact in one database that people can read. Its key, the
>    registration email, is unique and never changes. Mail providers give each address to one
>    mailbox, and the service relies on that.
> 8. `Q2.17` No other web_* domain serves a person who is not in the contacts database. web_contacts
>    is its own domain: the single source of people, and the way into every other service. For
>    example, a person plays no web_fun game until they register.
> 9. `Q2.18` The conformance suite draws its people from one reusable cast: Bachi Peachy, Bhash Ganti,
>    Bachi, Gomer Adams, Isha Adams and Liam Adams.
>
> `Q2.19` **In short.** web_contacts keeps one contact for each person who registers. A person gives
> their names, their current email address and whether they want a wallet. The service refuses a
> person already registered. It saves a new contact and announces it. web_mail_client then sends the
> person a notice, which completes the registration. KYC review follows for a person who wants a
> wallet. Every other member asks web_contacts whether a caller is registered before it serves them.
>
> `Q2.21` web_contacts claims authority of its own. It holds people's names
> and email addresses, so its owner, not the platform's domains authority, decides every change to its
> rules.
>
> `Q2.22` The `web` federation may compose web_contacts. Its manifest lets web_contacts ask
> web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send
> time. No other federation may compose web_contacts.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.19 |
> | C2.2 | Who decides web_contacts' rules, and which federation may compose it? | Q2.21, Q2.22 |
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` A person | Registers; views their own contact; asks for a new current email and confirms it; asks to be forgotten | See another person's contact; change their registration email |
> | `Q3.2` The contacts administrator, one of the support staff. It is a role: the owner assigns it and revokes it. In the cast, Bhash Ganti | Lists contacts; views any contact; forgets any contact | Register a person; change a person's names or email addresses |
>
> `Q3.4` The person proves their email address: the platform mails a sign-in link to it, and only a
> person who reads that mail can open the link. They register the address they signed in with, and
> no other. After registration the service knows a person by the address they signed in with: their
> current email.
>
> `Q3.5` The KYC reviewer is the contacts administrator, who decides in `CR_1`. web_mail_client asks
> web_contacts for the address alone (Q3.6).
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.6` web_mail_client, the mail service | Sends the notice web_contacts asks for, and replies with the outcome. Asks web_contacts for the person's address at send time | Learn a person's names, keep their address, or ask for the address of a person whose notice is not pending |
>
> `Q3.7` web_mail_client reaches web_contacts through a reply to its notice request and through an
> interactive request for the address. The platform relays each and names its sender.
>
> `Q3.8` web_mail_client hears no event to send the notice. web_contacts asks for the notice itself,
> under its own service authority, so sending it needs no registered person.
>
> `Q3.9` The sign-in link works once, within 15 minutes, and the sign-in lasts until the person
> signs out or the server stops. A caller who only states a name starts nothing. A person with two
> addresses counts as two people.
>
> `Q3.10` The administrator may forget their own contact, because every person may ask to be
> forgotten. They may also try their own notice again, or confirm that it never arrived, because
> neither step decides anything about them.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | What may a person do, and never do? Who else takes part? | Q3.1 to Q3.3 |
> | C3.2 | How does the service know who asks? | Q3.4 |
> | C3.3 | Do web_mail_client or the KYC reviewer call web_contacts? | Q3.5 |
> | C3.4 | Who sends the notice, and how does it learn where to send it? | Q3.6 to Q3.8 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.18` **Upkeep.** Each upkeep operation names a contact by its current email address.
> 2. `Q4.24` The service refuses an upkeep caller who may not perform the operation, or who names a
>    contact that does not exist or is not theirs, with "Not authorized." The caller cannot tell these
>    apart.
> 3. `Q4.25` CR_0 lets no other field change. A later change may let the names or the web wallet
>    choice change.
> 4. `Q4.36` A reply or a deadline settles a contact only while it awaits its notice. A late reply
>    changes nothing.
> 5. `Q4.39` Asking for a new current email and confirming it both start from registered. At any
>    other stage the person reads "You cannot change your email at this stage."
> 6. `Q4.40` web_contacts refuses a caller who may not perform an operation with "Not authorized."
>
> `Q4.49` A waiting address claims nothing and opens nothing. A new request replaces it. It waits
> until the person confirms it, asks for another or is forgotten.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.4 | Which upkeep operations exist, and may any other field change? | Q4.18 to Q4.22, Q4.24, Q4.25 |
> | C4.7 | How does registration wait for its notice, and how does it settle? | Q4.29 to Q4.36 |
> | C4.8 | What does verify answer while the notice waits, and what does list show? | Q4.37, Q4.38 |
> | C4.9 | Which settings may the business change? | Q4.42, Q4.43 |
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two registrations are the same person when their email addresses match, ignoring letter case
> and the spaces at either end. The service refuses an address that matches any contact's
> registration email or current email.
>
> `Q5.2` The registration email is the contact's key. It is unique, and it never changes.
>
> `Q5.4` The service compares email addresses as written. `bachi.peachy+new@omnibachi.org` and
> `b.peachy@omnibachi.org` differ from `bachi.peachy@omnibachi.org`, even where the mail provider
> delivers them to one mailbox.
>
> `Q5.5` A request may carry a request identity. When a request arrives again under the same
> identity, the platform repeats the first outcome and message, and changes nothing. The repeat
> gives back the contact id a registration gave, and never a personal field, even after the contact
> is forgotten. The platform refuses the same identity with other input. It keeps an identity good
> for 30 days, and refuses a repeat that comes later.
>
> `Q5.6` Nobody holds an address, as a registration email or a current email, before they prove it
> with a sign-in link.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C5.1 | When are two registrations the same person? Which field is the key? | Q5.1 to Q5.3 |
> | C5.2 | Do plus tags and dots make a different address? | Q5.4 |
> | C5.3 | What happens when the same request arrives twice, or after the contact is forgotten? | Q5.5 |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.1` **What it keeps.** The service keeps one record type, the contact, in one subdomain,
> `contacts`. It starts with no contacts. Each contact holds:
>
> | Item | Changes? |
> | --- | --- |
> | `Q6.2` Contact id. The platform assigns it at registration. It holds no personal detail, and events and the activity trail use it in place of an email address | Never. Nobody reuses it |
> | `Q6.3` First name. Every contact has one | Forget deletes it, with the contact |
> | `Q6.4` Middle name | Forget deletes it |
> | `Q6.5` Last name | Forget deletes it |
> | `Q6.6` Current email, in lower case. No two contacts share one (Q5.1) | Confirming a new address replaces it. Forget deletes it |
> | `Q6.7` Registration email, in lower case: the contact's key (Q5.2) | Never. Forget deletes it |
> | `Q6.8` Web wallet: Yes or No | Never in CR_0 |
> | `Q6.9` Stage: awaiting notice, registered, notice failed, notice uncertain or deleted. `CR_1` adds the KYC stages, with the workflows that reach them | The registration, notice and forget workflows move it |
> | `Q6.10` KYC grounds: why the reviewer accepted or rejected | Set once, by `CR_1`'s KYC review. Forget deletes it |
> | `Q6.11` Wallet address: the person's pseudonymous account, as on Ethereum. web_wallet knows the person only by it | Set once, by a later change, when KYC accepts the person. Forget deletes it, so the wallet points to nobody |
>
> `Q6.12` **The contacts database for people to read.** After each commit, the platform writes
> `data/web_contacts/contacts.json`: every registered contact, keyed by registration email. People
> read it. Nobody edits it. The record store stays the truth, and the state operations alone change
> it.
>
> `Q6.13` The contact holds no date of its own: the platform's record envelope keeps when the contact
> was created and last changed. The contact holds no handle. The KYC member keeps a person's KYC
> evidence, such as a date of birth or an identity document, in its own records.
>
> `Q6.14` **What stays private.** Names and email addresses never appear in an event or the activity
> trail. An event carries the contact id, and the web wallet choice when it has one. web_mail_client
> asks web_contacts for the email address when it sends the notice. Only web_contacts holds the link
> between a contact and its wallet address. web_wallet never reads web_contacts.
>
> `Q6.15` **Activity trail.** Each request, answered or refused, adds one entry: who asked, the
> operation, the time, the request identity, the contact id when there is one, and the outcome.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.17` Contact | The record of one registered person | A person's account in another domain |
> | `Q6.18` Current email | Where the service writes to the person. It may change | Registration email |
> | `Q6.19` Registration email | The email address the person registered with: the contact's key. It never changes | Current email |
> | `Q6.21` KYC | The check of a person's identity before a wallet opens | Registration |
> | `Q6.22` Wallet address | The pseudonymous account web_wallet knows a person by | The contact id |
>
> `Q6.24` The contact's stage gains three values: awaiting notice, notice failed and notice uncertain.
> No field changes.
>
> `Q6.26` Each member knows a contact only by web_contacts' reference for it: a keyed hash of the
> contact id and the member's name, under web_contacts' secret. Each member gets its own, and only
> web_contacts can tell which contact a reference names.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.28` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted | A KYC decision |
> | `Q6.29` Notice | The email web_mail_client sends a person who registers | The wallet email |
> | `Q6.30` Reference | web_contacts' own reference for a contact, which it gives one member alone | The contact id |
>
> | Item | Changes? |
> | --- | --- |
> | `Q6.33` Waiting email: the new address a person asked for. Empty when none waits | Asking for a new address sets it. Confirming empties it. Forget deletes it |
>
> `Q6.34` **Who sees what.** A person sees their own names and email addresses. The contacts
> administrator sees anyone's, to help them. web_mail_client learns an address when it sends a
> notice. No workflow shows anything else that is personal. Whoever runs the platform can also open
> the contacts database of Q6.12.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.35` Waiting email | A new email address that a person asked for and has not proved yet | Current email |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | Which fields does the contact hold, now and for every later change? | Q6.1 to Q6.11 |
> | C6.2 | Where do people inspect the contacts database, and is it the store? | Q6.12 |
> | C6.3 | How does web_wallet know a person without knowing who they are? | Q6.11, Q6.14 |
> | C6.4 | Does the contact keep dates, a handle or KYC evidence? | Q6.13 |
> | C6.5 | What stays private, and what does the activity trail hold? | Q6.14, Q6.15 |
> | C6.7 | Which words could a reader take two ways? | Q6.17 to Q6.23 |
> | C6.8 | Which stages does the notice add, and with which contacts does the service start? | Q6.1, Q6.24 |
> | C6.9 | How does a member know a person, and where may the address appear? | Q6.26, Q6.27 |
> | C6.10 | Which words could a reader take two ways? | Q6.28 to Q6.30 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Each successful run announces one event (Q8.7 to Q8.12). The events carry what Q6.14 allows.
>
> | Change | Workflow | Plan |
> | --- | --- | --- |
> | `Q7.2` `CR_0` | The workflows of Q8 | This change |
> | `Q7.4` `CR_1` | The contacts administrator reviews a registered person who wants a wallet | Accepts or rejects. web_contacts moves the stage, and sets the KYC grounds (Q2.12) |
> | `Q7.6` `CR_1` | web_wallet enrolls an accepted person, and knows them only by web_contacts' reference | Opens their wallets. web_mail_client then sends the person the second email that S5 promises |
> | `Q7.7` Later | Every other member asks web_contacts before it serves a caller | Refuses a caller who is not registered (Q2.17) |
>
> `Q7.8` Each successful run announces one event (Q8.28 to Q8.33). A completed registration
> announces "registration completed", which carries the contact and its web wallet choice. KYC hears
> it in `CR_1` for a person who wants a wallet.
>
> `Q7.9` web_contacts asks web_mail_client for the notice itself.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which events does the domain announce, and who picks them up? | Q7.1, Q7.2, Q7.4, Q7.6, Q7.7, Q7.9 |
> | C7.2 | Which events does the change announce, and who hears them? | Q7.8, Q7.9 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.13` Actor | `DBAC_PERSON` |
> | `Q8.14` Actor | `DBAC_CONTACTS_ADMINISTRATOR` |
> | `Q8.34` Actor | `DBAC_WEB_MAIL_CLIENT` |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflows, events, actors and public names? | Q8.1 to Q8.21 |
> | C8.2 | What does the business call the workflows, events, actor, service and public names? | Q8.22 to Q8.41 |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.1` **Out of scope, in instance 7's `CR_0`:**
>
> - `Q9.3` KYC review, its stages, and setting the KYC grounds: `CR_1`. The wallet address waits for
>   a later change.
> - `Q9.5` Opening a wallet: `CR_1`, web_wallet.
> - `Q9.6` Each other member's question whether a caller is registered: a later change.
>
> `Q9.8` Nothing waits on a decision.
>
> `Q9.9` **Out of scope, in instance 7's `CR_1`:**
>
> - `Q9.12` The `web` federation's manifest, which its steward writes. Q2.22 accepts the federation.
> - `Q9.14` "My contact", a page that finds a person's own contact by the address they signed in with.
>
> `Q9.15` The first response keeps the words "Thank you for registering." A later change may say
> that the registration waits for its email.
>
> `Q9.16` The address service answers `address given`, with the field `current email`;
> `refused, notice not pending`; or `refused`. web_mail_client's `CR_0` asks for it with the same
> answers.
>
> `Q9.17` **Not decided yet:** nothing.
>
> `Q9.18` **Out of scope, in instance 7's `CR_2`:**
>
> - `Q9.21` A forget request to another member, which `CR_1` adds with web_wallet's enrollment.
>
> `Q9.23` **Not decided yet:** nothing.
>
> - `Q9.24` A mail that tells the old address about a changed email: a later change.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_0 leave to later changes? | Q9.1, Q9.3, Q9.5, Q9.6 |
> | C9.2 | What does CR_1 leave out, and what did the owner decide? | Q9.3, Q9.5, Q9.9, Q9.12, Q9.14 to Q9.17 |
> | C9.3 | What does CR_2 leave out, and what did the owner decide? | Q9.3, Q9.5, Q9.14, Q9.18, Q9.21, Q9.23 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` Every example draws its people from the cast in `pgc-ri2-conformance/cast/CAST.json`:
> Bachi Peachy (`bachi.peachy@omnibachi.org`, wallet Yes), Bhash Ganti (`owner@omnibachi.org`,
> wallet Yes, the contacts administrator), Bachi (`bachi@omnibachi.org`, wallet Yes), Gomer Adams
> (`gomer.adams@omnibachi.org`, wallet No), Isha Adams (`isha.adams@omnibachi.org`, wallet No) and
> Liam Adams (`liam.adams@omnibachi.org`, wallet No). The scenario registers all six.
>
> `Q10.2` A mistake in an example is one a cast member makes while typing. No example makes up a
> person.
>
> `Q10.30` The examples use the cast of Q10.1. A case that changes, forgets or verifies a contact
> starts after the contact's notice completes, as Q10.31 and Q10.32 show.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which cast do the examples use, and how does an example show a mistake? | Q10.1, Q10.2 |
> | C10.2 | Which successes and refusals show the rules, with real values? | Q10.3 to Q10.29 |
> | C10.3 | Which cases show each new operation, and how do `CR_0`'s cases still hold? | Q10.30 to Q10.46 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` None.

## Authoritative

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_contacts`. The web_contacts domain owner decides every rule here.
2. `purpose.summary` · web_contacts keeps one contact for each person who registers. A person gives their names, their current email and whether they want a wallet. The service refuses a person already registered. It saves a new contact, and web_mail_client sends the person a notice, which completes the registration. Every other member asks web_contacts whether a caller is registered before it serves them.
3. `purpose.registration` · A new person registers with a required first name, an optional middle and last name, a required current email and a web wallet choice of Yes or No. The service adds the registration email, a copy of the current email that never changes.
4. `purpose.outcomes` · Registration ends in one of three ways. A person already in the contacts database is refused, and signs in with their current address instead. A new person who wants no wallet needs no identity check (KYC): the service saves them, and web_mail_client sends their notice. A new person who wants a wallet must also pass KYC before the wallet opens.
5. `purpose.events_now` · CR_0 records each later step as an event now, and later members act on it.
6. `purpose.upkeep` · CR_0 holds registration and the upkeep of a contact, so its workflows use every record state operation.
7. `purpose.fields_up_front` · The owner defines every field the domain needs up front, to keep later changes small.
8. `purpose.one_database` · The service keeps every contact in one database that people can read. Its key, the registration email, is unique and never changes. Mail providers give each address to one mailbox, and the service relies on that.
9. `purpose.single_source` · No other web_* domain serves a person who is not in the contacts database. web_contacts is the single source of people and the way into every other service. For example, a person plays no web_fun game until they register.
10. `purpose.cast` · The conformance suite draws its people from one reusable cast: Bachi Peachy, Bhash Ganti, Bachi, Gomer Adams, Isha Adams and Liam Adams.
11. `scope.authority` · web_contacts claims authority of its own. It holds people's names and email addresses, so its owner, not the platform's domains authority, decides every change to its rules.
12. `scope.owner_principal` · Bhash Ganti, `owner@omnibachi.org`, owns web_contacts. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.
13. `scope.federation` · The `web` federation may compose web_contacts. Its manifest lets web_contacts ask web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send time. No other federation may compose web_contacts.
14. `scope.subdomain` · web_contacts has one subdomain, `contacts`: who the registered people are, and how to reach them.
15. `scope.later` · This change leaves out KYC, its stages and the wallet enrollment, which the wallet path adds; a forget request to another member, which the wallet path adds with web_wallet's enrollment; the `web` federation's manifest, which its steward writes; and "my contact", a page that finds a person's own contact by the address they signed in with; and a mail that tells the old address about a changed email. Nothing waits on a decision.
16. `scope.first_response` · The first response is “Thank you for registering.” A later change may say that the registration waits for its email.
17. `scope.address_service` · The address service answers `address given`, with the field `current email`; `refused, notice not pending`; or `refused`. web_mail_client's CR_0 asks for it with the same answers.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.kyc_review` | `CR_1`, the wallet path | The contacts administrator accepts or rejects KYC for a registered person who wants a wallet, and the contact keeps the KYC grounds |
| `scope.open_wallet` | `CR_1`, the wallet path | web_wallet enrolls an accepted person and opens their wallets. web_mail_client then sends the person a second email |
| `scope.verify_callers` | Every other member asks the service `registration` before it serves a person | Refuses a caller who is not registered |

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.contact` | The record of one registered person | A person's account in another domain |
| `term.current_email` | Where the service writes to the person. It may change | Registration email |
| `term.waiting_email` | A new email address that a person asked for and has not proved yet | Current email |
| `term.registration_email` | The email address the person registered with: the contact's key. It never changes | Current email |
| `term.forget` | Delete a contact for good, which frees its addresses | Erase some fields |
| `term.kyc` | The check of a person's identity before a wallet opens | Registration |
| `term.wallet_address` | The pseudonymous account web_wallet knows a person by | The contact id |
| `term.verify` | Answer another member whether a caller is registered | View |
| `term.stage` | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted | A KYC decision |
| `term.notice` | The email web_mail_client sends a person who registers | The wallet email |
| `term.reference` | web_contacts' own reference for a contact, which it gives one member alone | The contact id |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.person` | A person. By the email address they prove with a sign-in link, as `policy.sign_in` says. After registration that address is their current email. To confirm a new email, it is the new address. The cast's sample is Bachi Peachy, `bachi.peachy@omnibachi.org` | Registers, views their own contact, asks for a new current email and confirms it, asks to be forgotten | See another person's contact, or change their registration email |
| `actor.contacts_administrator` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `contacts administrator` while they hold the role. The cases use Bhash Ganti, the owner, from the cast | Lists contacts, views any contact, forgets any contact | Register a person, or change a person's names or email addresses |
| `actor.web_fun` | A member. By its key, as `policy.members` says | Asks whether a person is registered, before it serves them | See a contact's names or email addresses |
| `actor.web_mail_client` | A member. By its key, as `policy.members` says | Sends the notice web_contacts asks for, and replies with the outcome. Asks web_contacts for the person's address at send time | Learn a person's names, keep their address, or ask for the address of a person whose notice is not pending |

1. `policy.roles` · The contacts administrator is a role. The domain owner assigns it and revokes it, and a person acts in it only while they hold it. Each workflow admits its caller by the kind of actor they act as: the contacts administrator by role, each member by its key, and a person as a person.
2. `policy.sign_in` · The platform mails a sign-in link to the address a person gives. Opening the link proves that the person controls that address. The link works once, within 15 minutes, and the sign-in lasts until the person signs out or the server stops. Every workflow a person starts, for themselves or in a role, needs that proof. So a caller who only states a name starts nothing. A person with two addresses counts as two people.
3. `policy.trust_sign_in` · We trust that only the person opens mail sent to their address. We looked at the link: it works once and soon ends, and the browser keeps only the session's random identifier. We look again when web_contacts keeps more about a person than their names, addresses and KYC grounds.
4. `policy.members` · Another member never starts a workflow here by command. It sends a request, a reply or an event. The platform knows the member by its key, which signs each message between two platforms. When one platform runs both members, it reads the message from the sender's own store.
5. `policy.trust_members` · We trust that only the member holds its key, and that a platform which runs both members names each sender truthfully. We looked at the key: it signs every message and every answer. We look again when somebody else runs a member's platform.
6. `policy.own_record` · A contact is the administrator's own when its registration email or its current email is the one they signed in with. A waiting email decides nothing. The administrator may forget their own contact, because every person may ask to be forgotten. They may also try their own notice again, or confirm that it never arrived, because neither step decides anything about them.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.register_contact` | `contacts.register` | `actor.person` | Saves the contact awaiting notice, and asks web_mail_client for the notice in the same commit |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows contacts at every stage but deleted |
| `workflow.view_contact` | `contacts.view` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Shows one contact |
| `workflow.verify_person` | `contacts.verify` | `actor.web_fun`, through the service `registration` | Answers yes only for a registered contact |
| `workflow.change_contact_email` | `contacts.change_email` | `actor.person`, for their own | Keeps a new email address waiting until the person proves it |
| `workflow.confirm_contact_email` | `contacts.confirm_email` | `actor.person`, who signed in with the waiting address | Makes the waiting address the current email of a registered contact |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, for their own; `actor.contacts_administrator`, for any | Forgets a contact at every stage but deleted |
| `workflow.complete_registration` | `contacts.complete_registration` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to registered |
| `workflow.fail_notice` | `contacts.fail_notice` | `actor.web_mail_client`, through its reply, and the notice deadline | Moves a contact awaiting notice to notice failed |
| `workflow.mark_notice_uncertain` | `contacts.mark_notice_uncertain` | `actor.web_mail_client`, through its reply | Moves a contact awaiting notice to notice uncertain |
| `workflow.retry_notice` | `contacts.retry_notice` | `actor.contacts_administrator` | Moves a failed notice back to awaiting notice, and asks for a new notice |
| `workflow.confirm_non_delivery` | `contacts.confirm_non_delivery` | `actor.contacts_administrator` | Moves an uncertain notice to notice failed |
| `workflow.give_address` | `contacts.give_address` | `actor.web_mail_client`, through the service `address` | Gives the current email of a contact awaiting its notice |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.contact_registered` | `workflow.register_contact` | Once per successful run | The contact id and the web wallet choice | Nobody yet. web_mail_client gets a request of its own for the notice |
| `event.contacts_listed` | `workflow.list_contacts` | Once per successful run | Nothing | Nobody yet |
| `event.contact_viewed` | `workflow.view_contact` | Once per successful run | Nothing | Nobody yet |
| `event.person_verified` | `workflow.verify_person` | Once per successful run | Nothing | Nobody yet |
| `event.new_email_waiting` | `workflow.change_contact_email` | Once per successful run | The contact id | Nobody yet |
| `event.contact_email_changed` | `workflow.confirm_contact_email` | Once per successful run | The contact id | Nobody yet |
| `event.contact_forgotten` | `workflow.forget_contact` | Once per successful run | The contact id | Nobody yet |
| `event.registration_completed` | `workflow.complete_registration` | Once per completed registration | The contact and its web wallet choice | KYC, in the wallet path, for a person who wants a wallet |
| `event.notice_failed` | `workflow.fail_notice` | Once per failed notice | The contact | Nobody yet |
| `event.notice_uncertain` | `workflow.mark_notice_uncertain` | Once per uncertain notice | The contact | Nobody yet |
| `event.notice_retried` | `workflow.retry_notice` | Once per retry | The contact | Nobody yet |
| `event.non_delivery_confirmed` | `workflow.confirm_non_delivery` | Once per confirmed non-delivery | The contact | Nobody yet |
| `event.address_given` | `workflow.give_address` | Once per address given | Nothing | Nobody yet |

### What we keep

1. `policy.one_record` · The service keeps one record type, the contact, in the subdomain `contacts`. It starts with no contacts. The contact holds no date of its own: the platform's record envelope keeps when it was created and last changed. It holds no handle. The KYC member keeps a person's KYC evidence in its own records.
2. `policy.email_prepared` · The service keeps each name as typed and writes each email address in lower case. It ignores the spaces at either end, and letter case, when it compares entries. An entry of spaces only counts as left out.
3. `policy.email_taken` · Two registrations are the same person when their email addresses match, ignoring letter case and the spaces at either end. The service refuses an address that matches any contact's registration email or current email.
4. `policy.email_key` · The registration email is the contact's key. It is unique, and it never changes.
5. `policy.email_as_written` · The service compares email addresses as written. `bachi.peachy+new@omnibachi.org` and `b.peachy@omnibachi.org` differ from `bachi.peachy@omnibachi.org`, even where the mail provider delivers them to one mailbox.
6. `policy.asks_notice` · web_contacts asks web_mail_client for each notice itself, in the same commit as the registration and under its own service authority, so sending it needs no registered person. The registration waits for the reply.
7. `policy.notice_stages` · A new contact stands at awaiting notice until its notice settles. It then moves to registered, notice failed or notice uncertain.
8. `policy.mail_reaches` · web_mail_client reaches web_contacts through a reply to its notice request and through an interactive request for the address. The platform relays each and names its sender.
9. `policy.settles_once` · A reply or a deadline settles a contact only while it awaits its notice. A reply that comes after the deadline changes nothing: the contact stands at notice failed, and the administrator may try the notice again. A reply about a deleted contact changes nothing either, because nobody is left to register.
10. `policy.reference` · Each member knows a contact only by web_contacts' reference for it: a keyed hash of the contact id and the member's name, under web_contacts' secret. Each member gets its own, and only web_contacts can tell which contact a reference names.
11. `policy.upkeep_from_registered` · Asking for a new current email and confirming it both start from registered. At any other stage the person reads that they cannot change it.
12. `policy.email_proof` · Nobody holds an address, as a registration email or a current email, before they prove it with a sign-in link. A person registers only the address they signed in with. A new current email waits until the person signs in with it and confirms it.
13. `policy.waiting_email` · A waiting email claims nothing and opens nothing. Every other workflow works as if nobody had asked for it, and no answer tells whether somebody holds it. The last request counts: a new one replaces the address that waits. An address waits until the person confirms it, asks for another or is forgotten.
14. `policy.registration_service` · Another member asks through the interactive service `registration` whether a person is registered. The reply says yes or no, and nothing else. web_contacts answers web_fun. A later change admits each further member by name.

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.contact` | `contact_id` | An identifier the platform assigns at registration. It holds no personal detail, and events and the activity trail use it in place of an email address | As given | Nobody. Nobody reuses it |
| `record.contact` | `first_name` | The person's first name. Every contact has one | As typed | Nobody in CR_0. Forget deletes it with the contact |
| `record.contact` | `middle_name` | The person's middle name | As typed | Nobody in CR_0 |
| `record.contact` | `last_name` | The person's last name | As typed | Nobody in CR_0 |
| `record.contact` | `current_email` | Where we write to the person. No two contacts share one | Prepared, as `policy.email_prepared` says | `workflow.confirm_contact_email` |
| `record.contact` | `waiting_email` | The new address a person asked for, until they confirm it. Empty when none waits | Prepared | `workflow.change_contact_email` sets it, and `workflow.confirm_contact_email` empties it |
| `record.contact` | `registration_email` | A copy of the current email, made when the contact is created. It is the contact's key | Prepared | Nobody |
| `record.contact` | `web_wallet` | Whether the person wants a wallet | Yes or No | Nobody in CR_0 |
| `record.contact` | `stage` | Awaiting notice, registered, notice failed, notice uncertain or deleted. A later change adds the KYC stages | One of the stages | The registration, notice and forget workflows |
| `record.contact` | `kyc_grounds` | Why the reviewer accepted or rejected. Empty in CR_0 | Text | A later change sets it once |
| `record.contact` | `wallet_address` | The person's pseudonymous account. web_wallet knows the person only by it. Empty in CR_0 | Text | A later change sets it once, when KYC accepts the person |

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.longest_name` | The longest name, for each of the first, middle and last names. The business may change it without changing the rules | 100 characters |
| `setting.notice_deadline` | How long a notice may wait for its reply | 900 seconds after registration or a retry |
| `setting.address_wait` | How long the address service may take | 30 seconds |
| `setting.registration_wait` | How long the registration service may take | 30 seconds |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.await_notice` | `record.contact` | – | `workflow.register_contact` | Awaiting notice |
| `transition.complete` | `record.contact` | Awaiting notice | `workflow.complete_registration` | Registered |
| `transition.fail` | `record.contact` | Awaiting notice | `workflow.fail_notice` | Notice failed |
| `transition.uncertain` | `record.contact` | Awaiting notice | `workflow.mark_notice_uncertain` | Notice uncertain |
| `transition.retry` | `record.contact` | Notice failed | `workflow.retry_notice` | Awaiting notice |
| `transition.confirm` | `record.contact` | Notice uncertain | `workflow.confirm_non_delivery` | Notice failed |
| `transition.change_email` | `record.contact` | registered | `workflow.change_contact_email` | registered |
| `transition.confirm_email` | `record.contact` | registered | `workflow.confirm_contact_email` | registered |
| `transition.forget_any` | `record.contact` | Registered, awaiting notice, notice failed or notice uncertain | `workflow.forget_contact` | Deleted |

1. `policy.forget_frees` · Forget deletes the contact, with any waiting email. Its registration email and current email are free again, and its contact id is never given again.
2. `privacy.no_personal_details` · Names and email addresses never appear in an event or the activity trail. An event carries the contact id, and the web wallet choice when it has one. Only web_contacts holds the link between a contact and its wallet address. web_wallet never reads web_contacts.
3. `privacy.activity_trail` · Each request, answered or refused, adds one entry to the activity trail: who asked, the operation, the time, the request identity, the contact id when there is one, and the outcome. The administrator reads the trail. Nobody edits it or removes an entry.
4. `privacy.contacts_file` · After each commit, the platform writes `data/web_contacts/contacts.json`: every registered contact, keyed by registration email. People read it. Nobody edits it. The record store stays the truth, and the state operations alone change it.
5. `privacy.address` · web_contacts gives the address only to web_mail_client's run that sends the notice. No trail entry, reply, event or evidence record holds it.
6. `privacy.other_members` · web_mail_client keeps nothing about a person, and its trail holds only web_contacts' reference, which no one can resolve once the contact is deleted. So forgetting asks no other member to forget. The first member that keeps something about a person, web_wallet's identity, adds that request.
7. `privacy.protected_fields` · A contact's personal fields are protected, each by a class. The three names are `names`. The registration email, the current email and the waiting email are `contact details`. The KYC grounds are an `identity check`, and the wallet address is a `wallet link`. A workflow shows a protected value only as the table below says. Whoever runs the platform can also open the file of `privacy.contacts_file`, which holds every field.

| Name | Who learns it | What they learn | About whom | Why |
| --- | --- | --- | --- | --- |
| `privacy.own_details` | A person | Names and contact details | Themselves | A person may see what web_contacts keeps about them |
| `privacy.staff_details` | The contacts administrator | Names and contact details | Anyone | The administrator finds the contact to view, help or forget |
| `privacy.mail_details` | web_mail_client | Contact details | Anyone | The notice needs the person's address when web_mail_client sends it |
| `privacy.own_registration` | A person who registers | That their address is already registered | Themselves | The person learns that they need no second contact |
| `privacy.address_in_use` | A person who confirms a new address | That the address is already registered | Themselves | They proved the address, so they learn this about their own address alone, and must choose another |

### Rules for every workflow

1. `policy.check_order` · The service checks who is asking first, then that each entry is of the right kind and that nothing unexpected was sent, then the child's refusals in row order. The caller sees only the first failure. The platform words the message for an entry of the wrong kind, such as a web wallet choice that is neither Yes nor No.
2. `policy.found_by_email` · Each workflow a person or the contacts administrator starts on one contact finds it by its current email address, which is unique within the service. A request that names an address no contact holds is refused. The workflows that answer a member's reply or request keep the contact id.
3. `policy.upkeep_refusal` · Each upkeep workflow refuses a caller who may not start it, or who names a contact that does not exist or is not theirs, with “Not authorized.” The caller cannot tell these apart.
4. `policy.no_other_change` · CR_0 lets no other field change. A later change may let the names or the web wallet choice change.
5. `policy.retries` · A request may carry a request identity. When a request arrives again under the same identity, the platform repeats the first outcome and message, and changes nothing. The repeat gives back the contact id a registration gave, and never a personal field, even after the contact is forgotten. The platform refuses the same identity with other input. The platform keeps an identity good for 30 days, and refuses a repeat that comes later.
6. `policy.on_refusal` · A refusal changes nothing and announces nothing.
7. `testing.cast` · Every case draws its people from the cast in `pgc-ri2-conformance/cast/CAST.json`: Bachi Peachy (`bachi.peachy@omnibachi.org`, wallet Yes), Bhash Ganti (`owner@omnibachi.org`, wallet Yes, the contacts administrator), Bachi (`bachi@omnibachi.org`, wallet Yes), Gomer Adams (`gomer.adams@omnibachi.org`, wallet No), Isha Adams (`isha.adams@omnibachi.org`, wallet No) and Liam Adams (`liam.adams@omnibachi.org`, wallet No). A mistake in a case is one a cast member makes while typing. No case makes up a person.
8. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
9. `testing.after_notice` · A case that changes, forgets or verifies a contact starts after the contact's notice completes, unless the case names another stage.
