# CR_0 Contract · web_contacts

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
> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.
>
> | Domain | Change | Workflow | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_contacts` | `CR_0`: the domain, its contact record, registration and the notice it waits for, the contact's upkeep, and the check every other member makes | `DBWF_REGISTER_CONTACT`, `DBWF_LIST_CONTACTS`, `DBWF_VIEW_CONTACT`, `DBWF_VERIFY_PERSON`, `DBWF_CHANGE_CONTACT_EMAIL`, `DBWF_CONFIRM_CONTACT_EMAIL`, `DBWF_FORGET_CONTACT`, `DBWF_COMPLETE_REGISTRATION`, `DBWF_FAIL_NOTICE`, `DBWF_MARK_NOTICE_UNCERTAIN`, `DBWF_RETRY_NOTICE`, `DBWF_CONFIRM_NON_DELIVERY`, `DBWF_GIVE_ADDRESS` | The worker, as the owner's proxy | Owner, at instance 7 |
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.19 |
>
> **From instance 7's `CR_1`.**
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
> | C2.2 | Who decides web_contacts' rules, and which federation may compose it? | Q2.21, Q2.22 |
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` A person | Registers; views their own contact; asks for a new current email and confirms it; asks to be forgotten | See another person's contact; change their registration email |
> | `Q3.2` The contacts administrator, one of the support staff. It is a role: the owner assigns it and revokes it. In the cast, Bhash Ganti | Lists contacts; views any contact; forgets any contact | Register a person; change a person's names or email addresses |
> | `Q3.3` web_fun, another member domain | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |
>
> `Q3.4` The person proves their email address: the platform mails a sign-in link to it, and only a
> person who reads that mail can open the link. They register the address they signed in with, and
> no other. After registration the service knows a person by the address they signed in with: their
> current email.
>
> `Q3.5` The KYC reviewer is the contacts administrator, who decides in `CR_1`. web_mail_client asks
> web_contacts for the address alone (Q3.6).
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | What may a person do, and never do? Who else takes part? | Q3.1 to Q3.3 |
> | C3.2 | How does the service know who asks? | Q3.4 |
> | C3.3 | Do web_mail_client or the KYC reviewer call web_contacts? | Q3.5 |
>
> **From instance 7's `CR_1`.**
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.4 | Who sends the notice, and how does it learn where to send it? | Q3.6 to Q3.8 |
>
> **Since instance 7.**
>
> `Q3.9` The sign-in link works once, within 15 minutes, and the sign-in lasts until the person
> signs out or the server stops. A caller who only states a name starts nothing. A person with two
> addresses counts as two people.
>
> `Q3.10` The administrator may forget their own contact, because every person may ask to be
> forgotten. They may also try their own notice again, or confirm that it never arrived, because
> neither step decides anything about them.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Register.** A person who is not yet registered chooses Register.
> 2. `Q4.2` The service asks for the fields below, and checks each one.
>
>    | Field | Required? | When left out | Valid when |
>    | --- | --- | --- | --- |
>    | `Q4.3` First name | Yes | Refused, with status S1 | It is not empty once the spaces at either end go. It has at most the longest name (Q4.27). It holds any letters, digits and punctuation except `<`, `>` and `@`. "Mary Ann", "O'Brien", "José" and "李" are valid |
>    | `Q4.4` Middle name | No | The service keeps "" | As for the first name |
>    | `Q4.5` Last name | No | The service keeps "" | As for the first name |
>    | `Q4.6` Current email | Yes | Refused, with status S1 | It has one `@` with text before it, and after it a domain that holds a dot with text on both sides. It has no blank inside it, such as a space, a tab or a line break |
>    | `Q4.7` Web wallet | No | The service keeps No | It is Yes or No. The service refuses any other entry before it checks anything else |
>
> 3. `Q4.8` The service keeps each name as typed, and writes each email address in lower case. It
>    ignores the spaces at either end, and letter case, when it compares entries. An entry of spaces
>    only counts as left out.
> 4. `Q4.9` The service checks whether the email address is already registered (Q5.1). If it is, the
>    service refuses with status S3.
> 5. `Q4.10` Otherwise the service saves the contact at the stage awaiting notice. It copies the
>    current email into the registration email, the contact's key. It announces "contact registered"
>    with the web wallet choice. For a person who wants a wallet, KYC review follows in `CR_1`, once
>    the registration completes.
> 6. `Q4.11` The service shows one status. When more than one applies, it shows the first in the order
>    S0 to S5.
>
>    | Status | When | The sender is told |
>    | --- | --- | --- |
>    | `Q4.12` S0 | The caller proves no address, asks in the contacts administrator's role, or is another member | "Sign in with the email address you want to register." |
>    | `Q4.13` S1 | The first name or the current email is missing | "Please enter your first name and current email." |
>    | `Q4.14` S2 | A field is not valid | "Please check your name." or "Please check your current email." |
>    | `Q4.15` S3 | The email address is already registered | "This address belongs to an existing registration. Sign in with your current address." |
>    | `Q4.16` S4 | Registration succeeds, and the person wants no wallet | "Thank you for registering." |
>    | `Q4.28` S5 | Registration succeeds, and the person wants a wallet | "Thank you for registering. We will send another email after a wallet is set up." |
>
> 7. `Q4.17` The refusal S3 sends nothing. The person signs in with their current address, and the
>    sign-in link is the link they need.
> 8. `Q4.18` **Upkeep.** Each upkeep operation names a contact by its current email address.
>
>    | Operation | Who | What happens | Refused when, and what the caller is told |
>    | --- | --- | --- | --- |
>    | `Q4.19` View | A person, for their own contact; the administrator, for any | The service shows the contact's names, email addresses, the waiting one too, web wallet choice and stage. It never shows the KYC grounds or the wallet address. It announces "contact viewed" | See Q4.24 |
>    | `Q4.20` List | The administrator | The service shows the contacts at the stage the administrator gives, or every contact when they give none: at most 100, in the order they registered, each with the fields a view shows. It announces "contacts listed" | See Q4.24 |
>    | `Q4.21` Change email | A person, for their own contact | The service keeps the new address waiting, and changes nothing else. It announces "new email waiting". The person reads "Sign in with your new address, and confirm it. Until then, nothing changes." | The new address is not valid: "Please check your current email." The contact does not stand at registered: "You cannot change your email at this stage." |
>    | `Q4.22` Forget | A person, for their own contact; the administrator, for any | The service deletes the contact, so its registration email is free again. It announces "contact forgotten" | See Q4.24 |
>    | `Q4.23` Verify | web_fun | The service answers yes or no, and nothing else: yes when a registered contact has this current email. A missing, blank or unknown address, or a forgotten contact's, answers no. It announces "person verified" | See Q4.24 |
>
> 9. `Q4.24` The service refuses an upkeep caller who may not perform the operation, or who names a
>    contact that does not exist or is not theirs, with "Not authorized." The caller cannot tell these
>    apart.
> 10. `Q4.25` CR_0 lets no other field change. A later change may let the names or the web wallet
>     choice change.
>
> `Q4.26` **Values.** The business may change these values without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.27` Longest name | 100 characters, for each of the first, middle and last names |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | Which fields does registration take, and when is each valid? What may a name hold? | Q4.2 to Q4.8 |
> | C4.2 | Which statuses can registration end in, and which comes first? | Q4.11 to Q4.16, Q4.28 |
> | C4.3 | A refusal announces no event. How does a person who registered before get in? | Q4.17 |
> | C4.4 | Which upkeep operations exist, and may any other field change? | Q4.18 to Q4.22, Q4.24, Q4.25 |
> | C4.5 | How does another member check that a caller is registered, and what does it learn? | Q4.23 |
> | C4.6 | Which settings may the business change? | Q4.26, Q4.27 |
>
> **From instance 7's `CR_1`.**
>
> 1. `Q4.29` **Register.** Registration saves the contact at the stage awaiting notice, and asks
>    web_mail_client for the notice in the same commit. The request holds web_contacts' own reference
>    for the person, and nothing else. The person sees the same status as before (Q4.11).
> 2. `Q4.30` **Give the address.** web_mail_client asks for the address under that reference.
>    web_contacts finds the contact the reference names, and gives its current email only while the
>    contact awaits its notice. web_mail_client keeps the address nowhere.
> 3. `Q4.31` **Complete.** When web_mail_client replies that the notice was sent, the contact moves to
>    registered, and web_contacts announces "registration completed".
> 4. `Q4.32` **Fail.** When web_mail_client replies not sent, no address or refused, or no reply comes
>    within the notice deadline (Q4.42), the contact moves to notice failed.
> 5. `Q4.33` **Uncertain.** When web_mail_client replies that the mail server's answer was lost, the
>    contact moves to notice uncertain. Nobody sends that notice again on their own.
> 6. `Q4.34` **Retry.** The contacts administrator retries a failed notice. The contact moves back to
>    awaiting notice, and web_contacts asks for a new notice.
> 7. `Q4.35` **Confirm non-delivery.** For an uncertain notice, the contacts administrator confirms
>    that the person got no email. The contact moves to notice failed, and may then be retried.
> 8. `Q4.36` A reply or a deadline settles a contact only while it awaits its notice. A late reply
>    changes nothing.
> 9. `Q4.37` **Verify** answers yes only for a registered contact. It answers no while the notice
>    waits, after it fails, and while it is uncertain.
> 10. `Q4.38` **List** shows contacts at every stage but deleted.
> 11. `Q4.39` Asking for a new current email and confirming it both start from registered. At any
>     other stage the person reads "You cannot change your email at this stage."
> 12. `Q4.40` web_contacts refuses a caller who may not perform an operation with "Not authorized."
>
> `Q4.41` **Values.**
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.42` Notice deadline | 900 seconds after registration or a retry |
> | `Q4.43` The address service's wait | 30 seconds |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.7 | How does registration wait for its notice, and how does it settle? | Q4.29 to Q4.36 |
> | C4.8 | What does verify answer while the notice waits, and what does list show? | Q4.37, Q4.38 |
> | C4.9 | Which settings may the business change? | Q4.42, Q4.43 |
>
> **From instance 7's `CR_2`.**
>
> 1. `Q4.44` **Forget.** A person, or the contacts administrator, forgets a contact at every stage but
>    deleted: registered, awaiting notice, notice failed or notice uncertain. The contact is deleted,
>    and its names and addresses are erased.
> 2. `Q4.45` A notice that waits for a forgotten contact finds no contact. web_contacts gives no
>    address for it, and a late reply about it changes nothing. The federation's case SF-17 shows
>    the late reply.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.10 | At which stages may a person be forgotten, and what happens to a notice that waits for them? | Q4.44, Q4.45 |
>
> **Since instance 7.**
>
> `Q4.46` **Your own address only.** A person registers the address they signed in with. For any
> other address they read S0's words, once their entries are valid. The answer is the same whether
> or not that address is registered, so nobody learns who is.
>
> `Q4.47` **Confirm a new email.** The person signs in with the new address, and names their contact
> by its current email. The new address becomes the current email, and no address waits any more.
> The registration email and the stage stay. The person reads "Your email address is changed."
>
> `Q4.48` The service refuses to confirm when the caller did not sign in with the waiting address:
> "Not authorized." It refuses a contact that no longer stands at registered: "You cannot change
> your email at this stage." It refuses an address that is already registered: "This email address
> is already registered."
>
> `Q4.49` A waiting address claims nothing and opens nothing. A new request replaces it. It waits
> until the person confirms it, asks for another or is forgotten.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.50` The registration service's wait | 30 seconds |
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two registrations are the same person when their email addresses match, ignoring letter case
> and the spaces at either end. The service refuses an address that matches any contact's
> registration email or current email.
>
> `Q5.2` The registration email is the contact's key. It is unique, and it never changes.
>
> `Q5.3` Forgetting deletes a contact, so its addresses are free again.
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C5.1 | When are two registrations the same person? Which field is the key? | Q5.1 to Q5.3 |
> | C5.2 | Do plus tags and dots make a different address? | Q5.4 |
> | C5.3 | What happens when the same request arrives twice, or after the contact is forgotten? | Q5.5 |
>
> **Since instance 7.**
>
> `Q5.6` Nobody holds an address, as a registration email or a current email, before they prove it
> with a sign-in link.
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
> `Q6.16` **How a record ends.** Forget deletes the contact. Its registration email and current email
> are free again, and its contact id is never given again.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.17` Contact | The record of one registered person | A person's account in another domain |
> | `Q6.18` Current email | Where the service writes to the person. It may change | Registration email |
> | `Q6.19` Registration email | The email address the person registered with: the contact's key. It never changes | Current email |
> | `Q6.20` Forget | Delete a contact for good, which frees its addresses | Erase some fields |
> | `Q6.21` KYC | The check of a person's identity before a wallet opens | Registration |
> | `Q6.22` Wallet address | The pseudonymous account web_wallet knows a person by | The contact id |
> | `Q6.23` Verify | Answer another member whether a caller is registered | View |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | Which fields does the contact hold, now and for every later change? | Q6.1 to Q6.11 |
> | C6.2 | Where do people inspect the contacts database, and is it the store? | Q6.12 |
> | C6.3 | How does web_wallet know a person without knowing who they are? | Q6.11, Q6.14 |
> | C6.4 | Does the contact keep dates, a handle or KYC evidence? | Q6.13 |
> | C6.5 | What stays private, and what does the activity trail hold? | Q6.14, Q6.15 |
> | C6.6 | How does a record end? | Q6.16 |
> | C6.7 | Which words could a reader take two ways? | Q6.17 to Q6.23 |
>
> **From instance 7's `CR_1`.**
>
> `Q6.24` The contact's stage gains three values: awaiting notice, notice failed and notice uncertain.
> No field changes.
>
> `Q6.26` Each member knows a contact only by web_contacts' reference for it: a keyed hash of the
> contact id and the member's name, under web_contacts' secret. Each member gets its own, and only
> web_contacts can tell which contact a reference names.
>
> `Q6.27` web_contacts gives the address only to web_mail_client's run that sends the notice. No trail
> entry, reply, event or evidence record holds it.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.28` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted | A KYC decision |
> | `Q6.29` Notice | The email web_mail_client sends a person who registers | The wallet email |
> | `Q6.30` Reference | web_contacts' own reference for a contact, which it gives one member alone | The contact id |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.8 | Which stages does the notice add, and with which contacts does the service start? | Q6.1, Q6.24 |
> | C6.9 | How does a member know a person, and where may the address appear? | Q6.26, Q6.27 |
> | C6.10 | Which words could a reader take two ways? | Q6.28 to Q6.30 |
>
> **From instance 7's `CR_2`.**
>
> 1. `Q6.31` The contact's stages stay the same. Forget leaves each of them for deleted.
> 2. `Q6.32` web_mail_client keeps nothing about a person (as its own `CR_0` says), and its trail
>    holds only web_contacts' reference, which no one can resolve once the contact is deleted. So
>    forgetting asks no other member to forget. The first member that keeps something about a
>    person, web_wallet's identity, adds that request.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.11 | Which stages does forget leave, and does another member keep anything to forget? | Q6.31, Q6.32 |
>
> **Since instance 7.**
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which events does the domain announce, and who picks them up? | Q7.1, Q7.2, Q7.4, Q7.6, Q7.7, Q7.9 |
>
> **From instance 7's `CR_1`.**
>
> `Q7.8` Each successful run announces one event (Q8.28 to Q8.33). A completed registration
> announces "registration completed", which carries the contact and its web wallet choice. KYC hears
> it in `CR_1` for a person who wants a wallet.
>
> `Q7.9` web_contacts asks web_mail_client for the notice itself.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.2 | Which events does the change announce, and who hears them? | Q7.8, Q7.9 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | Kind | Name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_REGISTER_CONTACT` |
> | `Q8.2` Workflow | `DBWF_VIEW_CONTACT` |
> | `Q8.3` Workflow | `DBWF_LIST_CONTACTS` |
> | `Q8.4` Workflow | `DBWF_CHANGE_CONTACT_EMAIL` |
> | `Q8.5` Workflow | `DBWF_FORGET_CONTACT` |
> | `Q8.6` Workflow | `DBWF_VERIFY_PERSON` |
> | `Q8.7` Event | "contact registered" |
> | `Q8.8` Event | "contact viewed" |
> | `Q8.9` Event | "contacts listed" |
> | `Q8.10` Event | "contact email changed" |
> | `Q8.11` Event | "contact forgotten" |
> | `Q8.12` Event | "person verified" |
> | `Q8.13` Actor | `DBAC_PERSON` |
> | `Q8.14` Actor | `DBAC_CONTACTS_ADMINISTRATOR` |
> | `Q8.15` Actor | `DBAC_WEB_FUN` |
> | `Q8.16` Public name | `contacts.register` |
> | `Q8.17` Public name | `contacts.view` |
> | `Q8.18` Public name | `contacts.list` |
> | `Q8.19` Public name | `contacts.change_email` |
> | `Q8.20` Public name | `contacts.forget` |
> | `Q8.21` Public name | `contacts.verify` |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflows, events, actors and public names? | Q8.1 to Q8.21 |
>
> **From instance 7's `CR_1`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.22` Workflow | `DBWF_COMPLETE_REGISTRATION` |
> | `Q8.23` Workflow | `DBWF_FAIL_NOTICE` |
> | `Q8.24` Workflow | `DBWF_MARK_NOTICE_UNCERTAIN` |
> | `Q8.25` Workflow | `DBWF_RETRY_NOTICE` |
> | `Q8.26` Workflow | `DBWF_CONFIRM_NON_DELIVERY` |
> | `Q8.27` Workflow | `DBWF_GIVE_ADDRESS` |
> | `Q8.28` Event | "registration completed" |
> | `Q8.29` Event | "notice failed" |
> | `Q8.30` Event | "notice uncertain" |
> | `Q8.31` Event | "notice retried" |
> | `Q8.32` Event | "non delivery confirmed" |
> | `Q8.33` Event | "address given" |
> | `Q8.34` Actor | `DBAC_WEB_MAIL_CLIENT` |
> | `Q8.35` Service | `address`, which web_contacts serves |
> | `Q8.36` Public name | `contacts.complete_registration` |
> | `Q8.37` Public name | `contacts.fail_notice` |
> | `Q8.38` Public name | `contacts.mark_notice_uncertain` |
> | `Q8.39` Public name | `contacts.retry_notice` |
> | `Q8.40` Public name | `contacts.confirm_non_delivery` |
> | `Q8.41` Public name | `contacts.give_address` |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.2 | What does the business call the workflows, events, actor, service and public names? | Q8.22 to Q8.41 |
>
> **Since instance 7.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.42` Workflow | `DBWF_CONFIRM_CONTACT_EMAIL` |
> | `Q8.43` Event | "new email waiting" |
> | `Q8.44` Public name | `contacts.confirm_email` |
> | `Q8.45` Service | `registration`, which web_contacts serves |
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_0 leave to later changes? | Q9.1, Q9.3, Q9.5, Q9.6 |
>
> **From instance 7's `CR_1`.**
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.2 | What does CR_1 leave out, and what did the owner decide? | Q9.3, Q9.5, Q9.9, Q9.12, Q9.14 to Q9.17 |
>
> **From instance 7's `CR_2`.**
>
> `Q9.18` **Out of scope, in instance 7's `CR_2`:**
>
> - `Q9.21` A forget request to another member, which `CR_1` adds with web_wallet's enrollment.
>
> `Q9.23` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.3 | What does CR_2 leave out, and what did the owner decide? | Q9.3, Q9.5, Q9.14, Q9.18, Q9.21, Q9.23 |
>
> **Since instance 7.**
>
> - `Q9.24` A mail that tells the old address about a changed email: a later change.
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
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.3` No contacts | Bachi Peachy registers: Bachi, Peachy, `bachi.peachy@omnibachi.org`, web wallet Yes | Saved at awaiting notice; S5. The event carries web wallet Yes | This change |
> | `Q10.4` No contacts | Gomer registers: Gomer, Adams, `gomer.adams@omnibachi.org` | Saved at awaiting notice, with web wallet No; S4 | This change |
> | `Q10.5` No contacts | Bachi registers with one name: Bachi, `bachi@omnibachi.org`, web wallet Yes | Saved at awaiting notice; S5 | This change |
> | `Q10.6` Bachi Peachy registered | Bachi Peachy registers again: Bachi, ` Bachi.Peachy@Omnibachi.org ` | Refused; S3 | This change |
> | `Q10.7` No contacts | Isha registers: a first name of spaces only, `isha.adams@omnibachi.org` | Refused; S1 | This change |
> | `Q10.8` No contacts | Isha registers: Isha, Adams, `isha.adams@omnibachi` | Refused; S2, "Please check your current email." | This change |
> | `Q10.9` No contacts | Liam registers: `L<iam>`, Adams, `liam.adams@omnibachi.org` | Refused; S2, "Please check your name." | This change |
> | `Q10.10` No contacts | Liam registers: Liam, Adams, `liam.adams@omnibachi.org`, web wallet No | Saved at awaiting notice; S4 | This change |
> | `Q10.11` No contacts | A caller the platform cannot name registers Liam | Refused; S0 | This change |
> | `Q10.12` Bachi Peachy registered | Bachi Peachy views her contact | Shown | This change |
> | `Q10.13` Bachi Peachy and Gomer registered | Bachi Peachy views Gomer's contact | Refused: "Not authorized." | This change |
> | `Q10.14` Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | Refused: "Not authorized." | This change |
> | `Q10.15` Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | Both contacts | This change |
> | `Q10.16` Bachi Peachy registered | Bachi Peachy lists contacts | Refused: "Not authorized." | This change |
> | `Q10.17` Bachi Peachy registered | Bachi Peachy asks to change her email to `bachi.peachy+new@omnibachi.org` | The new address waits; the current email and the registration email stay `bachi.peachy@omnibachi.org` | This change |
> | `Q10.18` Bachi Peachy and Gomer registered | Bachi Peachy asks to change her email to `gomer.adams@omnibachi.org` | The new address waits, word for word the answer of Q10.17. Gomer's contact stays as it is | This change |
> | `Q10.19` Bachi Peachy registered | Bachi Peachy asks to change her email to `bachi.peachy@omnibachi` | Refused: "Please check your current email." | This change |
> | `Q10.20` Bachi Peachy registered | A caller the platform cannot name changes Bachi Peachy's email | Refused: "Not authorized." | This change |
> | `Q10.21` Bachi Peachy registered, then changed her email to `bachi.peachy+new@omnibachi.org` | Bachi Peachy, signed in with the old address, registers again: Bachi, Peachy, `bachi.peachy@omnibachi.org` | Refused; S3. The registration email stays taken | This change |
> | `Q10.22` Bachi Peachy registered | Bachi Peachy asks to be forgotten | Deleted | This change |
> | `Q10.23` Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | Refused: "Not authorized." | This change |
> | `Q10.24` Bachi Peachy forgotten | Bachi Peachy registers again as `bachi.peachy@omnibachi.org`, web wallet Yes | Registered, with a new contact id; S5 | This change |
> | `Q10.25` Gomer registered | Bhash, as the administrator, forgets Gomer's contact | Deleted | This change |
> | `Q10.26` Bachi Peachy registered | web_fun verifies `bachi.peachy@omnibachi.org` | Registered | This change |
> | `Q10.27` No contacts | web_fun verifies `liam.adams@omnibachi.org` | Not registered | This change |
> | `Q10.28` Bachi Peachy registered | Bachi Peachy verifies `bachi.peachy@omnibachi.org` | Refused: "Not authorized." Only a member domain verifies | This change |
> | `Q10.29` Bachi Peachy registered | web_fun verifies an address of spaces only | Not registered | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which cast do the examples use, and how does an example show a mistake? | Q10.1, Q10.2 |
> | C10.2 | Which successes and refusals show the rules, with real values? | Q10.3 to Q10.29 |
>
> **From instance 7's `CR_1`.**
>
> `Q10.30` The examples use the cast of Q10.1. A case that changes, forgets or verifies a contact
> starts after the contact's notice completes, as Q10.31 and Q10.32 show.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.31` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered | This change |
> | `Q10.32` Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered | This change |
> | `Q10.33` Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | Refused: "Not authorized." | This change |
> | `Q10.34` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed | This change |
> | `Q10.35` Bachi Peachy registered, awaiting notice | The administrator fails the notice | Refused: "Not authorized." | This change |
> | `Q10.36` Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain | This change |
> | `Q10.37` Bachi Peachy's notice failed | The administrator retries it | Awaiting notice again; a new notice request | This change |
> | `Q10.38` Bachi Peachy's notice failed | Bachi Peachy retries it | Refused: "Not authorized." | This change |
> | `Q10.39` Bachi Peachy registered, awaiting notice | The administrator retries the notice | Refused: "Only a failed notice is retried." | This change |
> | `Q10.40` Bachi Peachy's notice uncertain | The administrator confirms non-delivery | Notice failed | This change |
> | `Q10.41` Bachi Peachy's notice uncertain | Bachi Peachy confirms non-delivery | Refused: "Not authorized." | This change |
> | `Q10.42` Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email | This change |
> | `Q10.43` Bachi Peachy registered | web_mail_client asks for her address | Refused, notice not pending | This change |
> | `Q10.44` Bachi Peachy registered, awaiting notice | The administrator asks for her address | Refused: "Not authorized." | This change |
> | `Q10.45` Bachi Peachy registered, awaiting notice | A member verifies `bachi.peachy@omnibachi.org` | Not registered | This change |
> | `Q10.46` Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | Refused: "Not authorized." | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.3 | Which cases show each new operation, and how do `CR_0`'s cases still hold? | Q10.30 to Q10.46 |
>
> **From instance 7's `CR_2`.**
>
> `Q10.47` The examples use the cast of Q10.1.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.48` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
> | `Q10.49` Bachi Peachy's notice failed | The administrator forgets her | Contact forgotten | This change |
> | `Q10.50` Bachi Peachy's notice uncertain | The administrator forgets her | Contact forgotten | This change |
> | `Q10.51` Bachi Peachy forgotten while her notice waits | web_mail_client asks for her address | Refused, notice not pending | This change |
> | `Q10.52` Bachi Peachy registered, then changed her email to `bachi.peachy+new@omnibachi.org` | The administrator forgets her | Contact forgotten | This change |
> | `Q10.53` Bachi Peachy changed her email and was forgotten | Liam, who signs in with the freed address, registers with `bachi.peachy@omnibachi.org` | Contact registered, with a new contact id | This change |
>
> **Since instance 7.**
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.54` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Bachi Peachy, signed in with the new address, confirms it | Changed; the registration email stays `bachi.peachy@omnibachi.org` | This change |
> | `Q10.55` Bachi Peachy asked for `bachi.peachy+new@omnibachi.org` | Liam, signed in with their own address, confirms it for Bachi Peachy's contact | Refused: "Not authorized." | This change |
> | `Q10.56` Bachi Peachy asked for Gomer's address | Gomer confirms it for Bachi Peachy's contact | Refused: "This email address is already registered." Both contacts stay as they are | This change |
> | `Q10.57` Bachi Peachy registered, awaiting notice | Bachi Peachy asks to change her email | Refused: "You cannot change your email at this stage." | This change |
> | `Q10.58` Bachi Peachy registered | Isha, signed in with their own address, registers `bachi.peachy@omnibachi.org` | Refused, with S0's words. The answer does not say that the address is registered | This change |
> | `Q10.59` No contacts | Isha, signed in with their own address, registers `bachi.peachy@omnibachi.org` | Refused, word for word the answer above | This change |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` None.
>
> **Where each answer came from.** This statement joins `CR_0`, `CR_1` and `CR_2` of instance 7.
> Events have plain names here, people have the addresses of today's cast, and the federation is
> called `web`.
>
> | Instance 7 | Its answers | Here | What later decisions changed |
> | --- | --- | --- | --- |
> | `CR_0` | Q1.1, Q2.1 to Q2.9, Q2.12, Q2.15 to Q2.18, Q4.1 to Q4.5, Q4.7 to Q4.9, Q4.11, Q4.13, Q4.14, Q4.16, Q4.20, Q4.22, Q4.24 to Q4.28, Q5.1 to Q5.4, Q6.1 to Q6.5, Q6.7, Q6.8, Q6.13, Q6.15 to Q6.23, Q7.1, Q8.1 to Q8.14, Q8.16 to Q8.21, Q9.1, Q9.8, Q10.1, Q10.2, Q10.6 to Q10.9, Q10.11 to Q10.16, Q10.20, Q10.22 to Q10.29, Q11.1 | The same number | Nothing |
> | `CR_0` | Q2.10, Q3.2, Q3.4, Q4.12, Q4.15, Q4.17, Q10.21 | The same number | People prove their address with a mailed sign-in link |
> | `CR_0` | Q2.11, Q2.19, Q3.5, Q4.10, Q6.9, Q6.14, Q10.3 to Q10.5, Q10.10 | The same number | web_contacts asks web_mail_client for the notice, and the registration waits for it |
> | `CR_0` | Q2.13, Q6.10, Q6.11, Q7.4, Q7.6, Q7.7, Q9.3, Q9.5, Q9.6 | The same number | Slices became change requests |
> | `CR_0` | Q2.14, Q6.12 | The same number | Today's names for the platform's parts |
> | `CR_0` | Q3.1, Q4.19, Q4.21, Q6.6, Q10.17 to Q10.19 | The same number | A new email address waits until the person proves it |
> | `CR_0` | Q3.3, Q4.23, Q8.15 | The same number | web_contacts admits each member by name |
> | `CR_0` | Q4.6 | The same number | A tab and a line break count as blanks too |
> | `CR_0` | Q4.18 | The same number | A person names a contact by an address, not by an id |
> | `CR_0` | Q5.5 | The same number | The platform keeps a request identity for 30 days |
> | `CR_0` | Q7.2 | The same number | This change now holds CR_0 to CR_2 |
> | `CR_0` | Q2.20 | Q2.21, Q2.22 | web_contacts claimed an authority of its own, and joined the federation |
> | `CR_0` | Q7.3 | Q7.9 | web_contacts asks web_mail_client for the notice, and the registration waits for it |
> | `CR_0` | Q7.5, Q9.4, Q9.7 | Q3.4 | Done: the sign-in link |
> | `CR_0` | Q9.2 | Q3.8 | Done: web_mail_client sends the notice |
> | `CR_1` | Q2.1, Q2.2 | Q2.21, Q2.22 | Nothing |
> | `CR_1` | Q3.1, Q3.2 | Q3.6, Q3.7 | Nothing |
> | `CR_1` | Q4.1 to Q4.10, Q4.12 to Q4.15 | Q4.29 to Q4.38, Q4.40 to Q4.43 | Nothing |
> | `CR_1` | Q6.1, Q6.3 to Q6.7 | Q6.24, Q6.26 to Q6.30 | Nothing |
> | `CR_1` | Q7.2 | Q7.9 | Nothing |
> | `CR_1` | Q8.1 to Q8.20 | Q8.22 to Q8.41 | Nothing |
> | `CR_1` | Q9.1, Q9.4, Q9.9 | Q9.9, Q9.12, Q9.17 | Nothing |
> | `CR_1` | Q10.2 to Q10.17 | Q10.31 to Q10.46 | Nothing |
> | `CR_1` | Q3.3 | Q3.8 | The old plan it replaced is gone |
> | `CR_1` | Q4.11 | Q4.39 | A new email address waits until the person proves it |
> | `CR_1` | Q7.1 | Q7.8 | KYC is now in this domain's `CR_1` |
> | `CR_1` | Q9.6 | Q9.14 | People prove their address with a mailed sign-in link |
> | `CR_1` | Q9.7, Q10.1 | Q9.15, Q10.30 | CR_0 and CR_1 are one change now |
> | `CR_1` | Q9.8 | Q9.16 | web_mail_client's CR_1 is now in its `CR_0` |
> | `CR_1` | Q6.2 | Q6.1 | The rebased CR_0 starts with no contacts |
> | `CR_1` | Q9.2 | Q9.3, Q9.5 | Said once |
> | `CR_1` | Q9.3 | Q3.4 | Done: the sign-in link |
> | `CR_1` | Q9.5 | Q4.44 | Done in CR_2 |
> | `CR_1` | Q11.1 | Q11.1 | It only said that CR_0 stays as it is |
> | `CR_2` | Q4.1, Q4.2 | Q4.44, Q4.45 | Nothing |
> | `CR_2` | Q9.1, Q9.6 | Q9.18, Q9.23 | Nothing |
> | `CR_2` | Q10.2 to Q10.6 | Q10.48 to Q10.52 | Nothing |
> | `CR_2` | Q6.1, Q10.1 | Q6.31, Q10.47 | CR_0 to CR_2 are one change now |
> | `CR_2` | Q6.2 | Q6.32 | web_mail_client's CR_1 is now in its `CR_0` |
> | `CR_2` | Q9.4 | Q9.21 | web_wallet's enrollment is now in this domain's `CR_1` |
> | `CR_2` | Q10.7 | Q10.53 | People prove their address with a mailed sign-in link |
> | `CR_2` | Q9.2 | Q9.3, Q9.5 | Said once |
> | `CR_2` | Q9.3 | Q3.4 | Done: the sign-in link |
> | `CR_2` | Q9.5 | Q9.14 | Said once |
>
> Decisions after instance 7 added Q3.9, Q3.10, Q4.46 to Q4.50, Q5.6, Q6.33 to Q6.35, Q8.42 to
> Q8.45, Q9.24, Q10.54 to Q10.59.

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
