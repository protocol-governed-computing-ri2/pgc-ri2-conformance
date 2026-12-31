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

### Domain

```yaml
domain: web_contacts
why: web_contacts keeps one contact for each person who registers, and tells the other services who is registered.
owner: the web_contacts owner
owner decides because: >-
  web_contacts holds people's names and email addresses, so its owner decides every change to its rules.
federation: web
trail read by: the contacts administrator
```

### Information model

```yaml
# ---- What values are valid ----

# A name has at most 100 characters and none of < > @.
# Moat: every workflow.
Name:
  category: Definition
  has:
    word: name
    tests: [at most 100 characters, none of < > @]
  otherwise: "Please check your name."
  examples:
    Mary Ann, O'Brien, José or 李: a name
    L<iam>: not a name
  from: [Q4.3, Q4.14, Q4.27]

# An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Moat: every workflow.
Email address:
  category: Definition
  has:
    word: email address
    tests: [one @, text before the @, a dot after the @ with text on both sides, no blank inside]
  otherwise: "Please check your current email."
  examples:
    bachi.peachy@omnibachi.org: an email address
    isha.adams@omnibachi: not one, because no dot follows the @
  from: [Q4.6, Q4.14]

# An email address is the same as another when only letter case or the spaces at either end differ.
# Moat: every workflow.
Same address:
  category: Definition
  true when:
    thing: an email address
    word: the same as another
    condition: only letter case or the spaces at either end differ
  examples:
    Bachi.Peachy@Omnibachi.org and bachi.peachy@omnibachi.org: the same
    bachi.peachy+new@omnibachi.org and bachi.peachy@omnibachi.org: two addresses
  from: [Q4.8, Q5.1, Q5.4]

# ---- What we keep, and how it may change ----

# The contacts subdomain keeps each contact.
# It holds who the registered people are, and how to reach them.
# Moat: every workflow.
Contacts subdomain:
  category: Definition
  subdomain:
    subdomain: contacts
    keeps: [contact]
    holds: who the registered people are, and how to reach them
  from: [Q6.1]

# We keep each contact under a contact id, which we give and which never changes.
# It is at "awaiting notice", "registered", "notice failed", "notice uncertain" or "deleted", and "deleted" is final.
# It starts at "awaiting notice", and may move from "awaiting notice" to "registered", "notice failed" or "notice uncertain"; from "notice failed" to "awaiting notice"; from "notice uncertain" to "notice failed"; from any other stage to "deleted".
# Moat: every workflow.
Contact:
  category: Definition
  kept:
    record: contact
    under: contact id
    stages: [awaiting notice, registered, notice failed, notice uncertain, deleted]
    starts at: awaiting notice
    moves:
      awaiting notice: [registered, notice failed, notice uncertain]
      notice failed: [awaiting notice]
      notice uncertain: [notice failed]
      any other stage: [deleted]
    fields:
      first name: {is: a name, always there: "yes", personal: names}
      middle name: {is: a name, always there: "no", personal: names}
      last name: {is: a name, always there: "no", personal: names}
      current email: {is: an email address, always there: "yes", personal: contact details, names: a person}
      registration email: {is: an email address, always there: "yes", personal: contact details, names: a person}
      waiting email: {is: an email address, always there: "no", personal: contact details}
      web wallet: {is: yes or no, always there: "yes"}
      KYC grounds: {is: text, always there: "no", personal: identity check}
      wallet address: {is: text, always there: "no", personal: wallet link}
  from: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q6.24, Q6.33]

# ---- What is always true of it ----

# Two contacts must never hold the same current email or registration email.
# Moat: 2 of the 13 workflows.
One contact for each address:
  category: Constraint
  unique:
    record: contact
    field: [current email, registration email]
  otherwise: "This email address is already registered."
  because: two registrations with one address are the same person
  examples:
    Bachi Peachy registers again: refused
    one contact holds the same address in both fields: allowed
  from: [Q5.1, Q5.2, Q4.48]

# We must never change a contact's registration email.
# Moat: every workflow.
Registration email never changes:
  category: Constraint
  never changed:
    record: contact
    field: registration email
  because: it is the contact's key
  from: [Q2.8, Q5.2, Q6.7]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The contact card shows: first name, middle name, last name, current email, waiting email, registration email, web wallet, stage.
# Moat: 2 of the 13 workflows.
Contact card:
  category: Definition
  shows:
    card: contact card
    fields: [first name, middle name, last name, current email, waiting email, registration email, web wallet, stage]
  from: [Q4.19, Q4.20]

# A reference stands for one contact.
# Each other domain gets its own, and only we can tell which contact it names.
# Moat: 3 of the 13 workflows.
Reference:
  category: Definition
  stands for:
    word: reference
    record: contact
  from: [Q6.26, Q6.30]

# A person is somebody who signed in.
# We know a person by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 5 of the 13 workflows.
Person:
  category: Definition
  known:
    who: a person
    as: somebody who signed in
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.1, Q3.4, Q3.9]

# The contacts administrator is a role.
# We know the contacts administrator by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 5 of the 13 workflows.
Contacts administrator:
  category: Definition
  known:
    who: the contacts administrator
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.2, Q3.9]

# web_fun is another domain.
# We know web_fun by its key.
# That lasts one message.
# Moat: Verify person.
web_fun:
  category: Definition
  known:
    who: web_fun
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.3]

# web_mail_client is another domain.
# We know web_mail_client by its key.
# That lasts one message.
# Moat: 4 of the 13 workflows.
web_mail_client:
  category: Definition
  known:
    who: web_mail_client
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.6, Q3.7]

# ---- What is always true ----

# A person must prove a contact's current email or registration email before we keep it.
# Moat: 2 of the 13 workflows.
Address is proved first:
  category: Constraint
  proved first:
    who: a person
    record: contact
    field: [current email, registration email]
  because: a wrong or mistyped address must never take another person's place
  from: [Q5.6]

# A list must never show more than 100 contacts.
# Moat: List contacts.
Longest list:
  category: Constraint
  list limit:
    number: "100"
    record: contact
  from: [Q4.20]

# An announcement must never carry a contact's names, contact details, identity check or wallet link.
# Moat: every workflow.
Nothing personal in an announcement:
  category: Constraint
  never announced:
    record: contact
    field: [names, contact details, identity check, wallet link]
  because: other domains hear announcements, and the activity trail keeps them
  from: [Q6.14]

# ---- What nobody may do or see ----

# Nobody may ask for a workflow unless a grant lets them.
# Moat: every workflow.
Nobody starts a workflow without a grant:
  category: Ban
  nobody may ask:
    what: a workflow
    unless: a grant lets them
  otherwise: "Not authorized."
  because: every request needs its own permission, and a stranger learns nothing more
  from: [Q4.40]

# Nobody may see a contact's KYC grounds or wallet address.
# Moat: every workflow.
KYC grounds and wallet address stay hidden:
  category: Ban
  nobody may see:
    record: contact
    field: [KYC grounds, wallet address]
  because: they say what the reviewer decided, and which wallet is whose
  from: [Q4.19, Q6.34]

# ---- What we trust ----

# To know a person and the contacts administrator, we trust that only the person opens mail sent to their address.
# We look again when web_contacts keeps more about a person than their names, addresses and KYC grounds.
# Moat: everything that rests on it. No workflow can check it.
Only the person reads their mail:
  category: Trust
  trust:
    to know: [a person, the contacts administrator]
    what: only the person opens mail sent to their address
    moment: web_contacts keeps more about a person than their names, addresses and KYC grounds
  because: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
  from: [Q3.4, Q3.9]

# To know web_fun and web_mail_client, we trust that only the member holds its key, and a platform that runs both members names each sender truthfully.
# We look again when somebody else runs the platform of a member.
# Moat: everything that rests on it. No workflow can check it.
Only the member holds its key:
  category: Trust
  trust:
    to know: [web_fun, web_mail_client]
    what: only the member holds its key, and a platform that runs both members names each sender truthfully
    moment: somebody else runs the platform of a member
  because: >-
    the key signs every message and every answer between two platforms. When one platform runs both members, it reads
    the message from the sender's own store
  from: [Q3.7]
```

### Where test cases start

```yaml
starts:
  no contacts:
    given: no contact exists
  one contact:
    after: [register_contact/case.wants_wallet]
    given: Bachi Peachy registered, and awaits her notice
  two contacts:
    after: [register_contact/case.wants_wallet, register_contact/case.wallet_left_out]
    given: Bachi Peachy and Gomer Adams registered, and await their notices
  registered:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent]
    given: Bachi Peachy registered, and her notice reached her
  notice failed:
    after: [register_contact/case.wants_wallet, fail_notice/case.notice_not_sent]
    given: Bachi Peachy registered, and her notice failed
  notice uncertain:
    after: [register_contact/case.wants_wallet, mark_notice_uncertain/case.answer_lost]
    given: Bachi Peachy registered, and nobody knows whether her notice reached her
  new address waits:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits]
    given: Bachi Peachy is registered, and asked to change her email to bachi.peachy+new@omnibachi.org
  email changed:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, change_contact_email/case.new_address_waits, confirm_contact_email/case.confirms]
    given: Bachi Peachy is registered, and changed her email to bachi.peachy+new@omnibachi.org
```
