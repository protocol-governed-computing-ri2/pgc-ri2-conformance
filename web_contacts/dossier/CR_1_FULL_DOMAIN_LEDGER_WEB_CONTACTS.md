# CR_1_FULL_DOMAIN_LEDGER_WEB_CONTACTS

identity: `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 1
merges: `bd620539176a3e8fe0dcb8b343049c1513ea82713f1379f6622468348850684c` · `07715161956aa1f111d86bbe454b6897847b525a743b01904db9c4207a6c4337`

## P. Problem

### Front office: the end user's view

### P-1 · domain · Is this a new domain or a change to an existing one, and what is it called?
`value` · seeds the domain profile · traces `6c` §10, DP-6
fields: `change`, either `new` or `existing`; `name`, suggested for a new domain
```yaml
change: new
name: web_contacts
```

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: A new person registers with a required first name, an optional middle and last name, a required current email, and a web wallet choice: Yes or No, No when left out. The service adds the registration email: a copy of the current email that never changes. The service refuses a person already in the contacts database. A new person waits for their notice: web_contacts asks web_mail_client to send it, under web_contacts' own reference for the person, and gives web_mail_client the address only while it sends. The notice's reply completes the registration, or leaves it failed or uncertain for the administrator. A registered person may ask for a new current email, which counts only once they sign in with it and confirm it. The contacts administrator accepts or rejects KYC for a registered person who wants a wallet. On acceptance web_contacts asks web_wallet to enroll them. Once web_wallet opens their wallets, web_contacts asks web_mail_client to tell them, and the sent notice makes them a wallet holder. When they sign in, web_contacts gives web_wallet its own reference for them, so web_wallet shows them their own wallets. For web_shop it does the same for a wallet holder alone, so only a person with a wallet shops. A person may be forgotten at every stage. web_contacts then erases the contact, asks web_wallet and web_shop to forget the person, and keeps each request on record until the member settles it. The contacts administrator answers for a missing reply. The service keeps every contact in one database that people can read, keyed by the registration email. No other web_* domain serves a person who is not registered.
leaves_out:
  - Sending the wallet notice again.
  - A check that the person chose a wallet before KYC.
  - Changing the current email after a KYC decision.
  - The other members' check of each caller, which each member adds.
  - A page that finds a person's own contact by the address they signed in with.
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `through`, such as a web page; `enters`; `sees`; `updates`; `messages`
```yaml
- through: a web page
  enters:
    contact: a first name, a middle name, a last name, a current email, and the web wallet choice
  sees: one status
  updates: registers a contact
  messages:
    - Please enter your first name and current email.
    - Please check your name.
    - Please check your current email.
    - Sign in with the email address you want to register.
    - Thank you for registering.
    - This address belongs to an existing registration. Sign in with your current address.
- through: a web page
  enters:
    contact: the contact id
  sees: the contact's names, its email addresses, the waiting one too, its web wallet choice and its stage
  updates: nothing
  messages:
    - Not authorized.
    - Not authorized.
- through: a web page
  enters:
    stage: a stage, or nothing for every contact
  sees: the contacts, each with its id, names, email addresses, web wallet choice and stage
  updates: nothing
  messages:
    - Not authorized.
- through: a web page
  enters:
    waiting email: the new email address
  sees: one status
  updates: the waiting email
  messages:
    - Please check your current email.
    - Not authorized.
    - Sign in with your new address, and confirm it. Until then, nothing changes.
    - You cannot change your email at this stage.
    - Not authorized.
- through: a web page
  enters:
    contact: the contact id
  sees: one status
  updates: the current email and the waiting email
  messages:
    - Not authorized.
    - Your email address is changed.
    - You cannot change your email at this stage.
    - This email address is already registered.
    - Not authorized.
- through: a web page
  enters:
    contact: the contact's current email address
  sees: one status
  updates: erases the contact; web_contacts then asks web_wallet and web_shop to forget the person
  messages:
    - Not authorized.
    - The contact is forgotten.
    - Not authorized.
- through: an interactive request from web_fun
  enters:
    current email: the person's email address
  sees: registered, or not registered
  updates: nothing
  messages:
    - Not authorized.
- through: a reply from web_mail_client
  enters:
    contact: the contact the notice request was about
  sees: the outcome
  updates: moves the contact to registered
  messages:
    - Not authorized.
- through: a reply from web_mail_client, or the notice deadline
  enters:
    contact: the contact the notice request was about
  sees: the outcome
  updates: moves the contact to notice failed
  messages:
    - Not authorized.
- through: a reply from web_mail_client
  enters:
    contact: the contact the notice request was about
  sees: the outcome
  updates: moves the contact to notice uncertain
  messages:
    - Not authorized.
- through: a web page
  enters:
    contact: the contact id
  sees: one status
  updates: moves the contact back to awaiting notice, and asks for a new notice
  messages:
    - Not authorized.
    - The notice is on its way again.
    - Only a failed notice is retried.
- through: a web page
  enters:
    contact: the contact id
  sees: one status
  updates: moves the contact to notice failed
  messages:
    - Not authorized.
- through: an interactive request from web_mail_client
  enters:
    contact: web_contacts' reference for the person
  sees: the current email, which it keeps nowhere
  updates: nothing
  messages:
    - Not authorized.
- through: a web page
  enters:
    contact: the contact id and the KYC grounds
  sees: one status
  updates: moves the contact to KYC accepted, and asks web_wallet to enroll the person
  messages:
    - Not authorized.
    - You may not decide your own KYC. Ask another administrator.
    - KYC is accepted. web_wallet opens the person's wallets.
- through: a web page
  enters:
    contact: the contact id and the KYC grounds
  sees: one status
  updates: moves the contact to KYC rejected
  messages:
    - Not authorized.
    - You may not decide your own KYC. Ask another administrator.
    - KYC is rejected. The person gets no wallet.
- through: an interactive request from web_wallet
  enters:
    current email: the name the person signed in with
  sees: web_wallet's reference for the person, or nothing
  updates: nothing
  messages:
    - Not authorized.
- through: a reply from web_wallet
  enters:
    contact: the contact the enrollment request was about
  sees: the outcome
  updates: moves the contact to wallet notice pending, and asks web_mail_client for the wallet notice
  messages:
    - Not authorized.
- through: a reply from web_mail_client
  enters:
    contact: the contact the wallet notice request was about
  sees: the outcome
  updates: moves the contact to wallet holder
  messages:
    - Not authorized.
- through: an interactive request from web_shop
  enters:
    current email: the name the person signed in with
  sees: web_shop's reference for the person, or nothing
  updates: nothing
  messages:
    - Not authorized.
- through: a web page
  enters:
    contact: the contact id the list of forget requests shows
  sees: one status
  updates: records a forget request, and asks web_wallet to forget the person
  messages:
    - This operation asks only web_wallet.
    - Not authorized.
    - web_wallet is asked to forget this person.
    - No forgotten contact has this id.
- through: a web page
  enters:
    contact: the contact id the list of forget requests shows
  sees: one status
  updates: records a forget request, and asks web_shop to forget the person
  messages:
    - This operation asks only web_shop.
    - Not authorized.
    - web_shop is asked to forget this person.
    - No forgotten contact has this id.
- through: a web page, or a reply from web_wallet or web_shop
  enters:
    forget request: the forget request's id, as the list shows it
  sees: one status
  updates: moves the forget request to settled
  messages:
    - Not authorized.
    - The forget request is settled.
    - This forget request waits for no answer.
- through: a web page
  enters:
    forget request: the forget request's id, as the list shows it
  sees: one status
  updates: moves the forget request to overdue
  messages:
    - Not authorized.
    - The forget request is overdue.
    - This forget request waits for no answer.
- through: a web page
  enters:
    member: a member, or nothing for every member
  sees: the forget requests that wait, each with its id, contact id, member and stage
  updates: nothing
  messages:
    - Not authorized.
```

### Back office: the support staff's view

### P-4 · platform_support · What do support staff need from the platform to run the domain?
`many` · seeds requests to the platform lanes · traces `3e`, `industry`
fields: `need`, such as a console log for troubleshooting; `for`; `kept`
```yaml
- need: the platform's debug log: a line with a timestamp when each run starts, naming the public operation, and one when it ends, with its outcome and result class. The log holds no inputs, results or personal details, and web_contacts writes nothing of its own to it
  for: troubleshooting
  kept: as long as the platform's debug log keeps it
```

### P-5 · application_support · What does the domain keep or do for support staff that the end user never sees?
`many` · seeds `DBCS` · traces `6c` §5 (its stores), §6
fields: `need`, `keeps`, `reviewed_by`, `removed_by`
```yaml
- need: the contacts database for people to read
  keeps: data/web_contacts/contacts.json, every registered contact keyed by registration email, which the platform writes after each commit as a view of the record store
  reviewed_by: the contacts administrator
  removed_by: the platform rewrites it after each commit; forget drops the contact from it
- need: the activity trail
  keeps: every request, answered or refused, with no personal details
  reviewed_by: the contacts administrator
  removed_by: nobody; the trail keeps every entry
```

## B. Boundary

### B-1 · owner · Who decides this ledger?
`value` · seeds the domain profile · traces `6c` §3
fields: `owner`
```yaml
owner: the web_contacts domain owner
```

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_contacts holds people's names and email addresses, so its owner decides every change to its rules.
  owner: owner@omnibachi.org
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC`, `DEID` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (another member of the federation, which never calls by command); `identified_by`, the method by which the platform knows them, one of `a mailed link`, `a member's key`, `a sign-in through a member` or `a declared name`; `signs_in_through`, for a sign-in through a member, that member and its service, `from` and `service`, so the domain sees the caller only under the reference that service gives; `proves`, the facts about the caller that the method proves, among `controls the address`, `holds the key` and `one principal per person`, or `[]` for a declared name; `lasts`, how long one identification lasts, and what ends it; `trusts`, what the method takes on trust: `covers`, `looked_at`, what the owner looked at before they decided to trust it, and `look_again`, when to look again
```yaml
- actor: person
  kind: person
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when web_contacts keeps more about a person than their names, addresses and KYC grounds
- actor: contacts administrator
  kind: role
  identified_by: a mailed link
  proves:
    - controls the address
  lasts: until the person signs out or the server stops
  trusts:
    covers: only the person opens mail sent to their address
    looked_at: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
    look_again: when web_contacts keeps more about a person than their names, addresses and KYC grounds
- actor: web_fun
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
- actor: web_mail_client
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
- actor: web_wallet
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
- actor: web_shop
  kind: member
  identified_by: a member's key
  proves:
    - holds the key
  lasts: one message
  trusts:
    covers: only the member holds its key, and a platform that runs both members names each sender truthfully
    looked_at: the key signs every message and every answer between two platforms. When one platform runs both members, it reads the message from the sender's own store
    look_again: when somebody else runs the platform of a member
```

### B-5 · authorization · Who may start each operation, and what must the platform know about them?
`many` · seeds `DPCN`, `DBWF` · traces `2e`, `6c` §5
fields: `operation`; `actors`, each person and role that may command the operation, and each member whose request or reply starts it (O-6); `needs`, for an operation a person or a role may command, the facts about the caller that the platform must have proved, in the words of B-4's `proves`; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state operation checks (`3f` §4); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: register contact
  actors:
    - person
  needs:
    - controls the address
  guard: contact.current_email == actor.name
  refuses_with: Sign in with the email address you want to register.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: any person may register the address they signed in with. A caller who proves no address, asks in a role, is another member or enters another address gets status S0 (actor.contacts_administrator, policy.sign_in)
- operation: view contact
  actors:
    - person
    - contacts administrator
  needs:
    - controls the address
  guard: actor.role == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads the contact
  reason: a person sees only their own contact; the administrator sees any
- operation: list contacts
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: only the administrator sees every contact
- operation: change contact email
  actors:
    - person
  needs:
    - controls the address
  guard: contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the person asks for their own new current email; the staff and other members never do (actor.contacts_administrator)
- operation: confirm contact email
  actors:
    - person
  needs:
    - controls the address
  guard: contact.waiting_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only a person who signed in with the new address has proved that it is theirs
- operation: forget contact
  actors:
    - person
    - contacts administrator
  needs:
    - controls the address
  guard: actor.role == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: a person asks to be forgotten; the administrator may forget any contact
- operation: verify person
  actors:
    - web_fun
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_contacts is the single source of people. Every other member serves only a registered person
- operation: complete registration
  actors:
    - web_mail_client
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply completes a registration (workflow.complete_registration)
- operation: fail notice
  actors:
    - web_mail_client
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply or its deadline fails a notice (workflow.fail_notice)
- operation: mark notice uncertain
  actors:
    - web_mail_client
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply says the mail server's answer was lost (workflow.mark_notice_uncertain)
- operation: retry notice
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: the administrator retries only a notice that failed for certain (workflow.retry_notice)
- operation: confirm non-delivery
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator, who checked with the person, confirms that no email arrived (workflow.confirm_non_delivery)
- operation: give address
  actors:
    - web_mail_client
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads the contact
  reason: web_mail_client needs the address only to send a pending notice (workflow.give_address)
- operation: accept KYC
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator runs KYC (workflow.accept_kyc)
- operation: reject KYC
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator runs KYC (workflow.reject_kyc)
- operation: give pseudonym
  actors:
    - web_wallet
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_wallet serves a person only under its own reference for them
- operation: request wallet notice
  actors:
    - web_wallet
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only web_wallet's enrollment reply starts the wallet notice (workflow.request_wallet_notice)
- operation: complete wallet notice
  actors:
    - web_mail_client
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the wallet notice's reply completes it (workflow.complete_wallet_notice)
- operation: vouch for shopper
  actors:
    - web_shop
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_shop serves only a person who holds a wallet, under its own reference for them
- operation: ask web_wallet to forget
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: web_contacts asks web_wallet on its own when it forgets a person; the administrator may ask again when no answer comes (policy.who_answers)
- operation: ask web_shop to forget
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: web_contacts asks web_shop on its own when it forgets a person; the administrator may ask again when no answer comes (policy.who_answers)
- operation: settle forget request
  actors:
    - contacts administrator
    - web_wallet
    - web_shop
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: a member's answer settles a request on its own; the administrator settles one by hand once the member's owner confirms (policy.who_answers)
- operation: mark forget request overdue
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: a request that waits too long becomes overdue on its own; the administrator may mark one sooner (policy.forget_wait)
- operation: list forget requests
  actors:
    - contacts administrator
  needs:
    - controls the address
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any forget request
  reason: only the contacts administrator answers for a missing reply
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBWF` · traces `6c` §5 (its boundary exposure), `5a`
fields: `operation`, `public_name`, `result_classes`, each outcome with its result class; `says`, for an outcome a rule or the authorization does not refuse, the sentence a person sees (P-3); `adds`, for such an outcome, the words its sentence gains when a condition in CEL over the inputs holds, each with `when` and `words`
```yaml
- operation: register contact
  public_name: contacts.register
  result_classes:
    contact registered: accepted
    refused, email already registered: refused
    refused: refused
  says:
    contact registered: Thank you for registering.
    refused, email already registered: This address belongs to an existing registration. Sign in with your current address.
  adds:
    contact registered:
      when: web_wallet == true
      words: We will send another email after a wallet is set up.
- operation: view contact
  public_name: contacts.view
  result_classes:
    contact viewed: accepted
    refused: refused
  says:
    refused: Not authorized.
- operation: list contacts
  public_name: contacts.list
  result_classes:
    contacts listed: accepted
    refused: refused
- operation: change contact email
  public_name: contacts.change_email
  result_classes:
    new email waiting: accepted
    refused, wrong stage: refused
    refused: refused
  says:
    new email waiting: Sign in with your new address, and confirm it. Until then, nothing changes.
    refused, wrong stage: You cannot change your email at this stage.
    refused: Not authorized.
- operation: confirm contact email
  public_name: contacts.confirm_email
  result_classes:
    contact email changed: accepted
    refused, wrong stage: refused
    refused, email already registered: refused
    refused: refused
  says:
    contact email changed: Your email address is changed.
    refused, wrong stage: You cannot change your email at this stage.
    refused, email already registered: This email address is already registered.
    refused: Not authorized.
- operation: forget contact
  public_name: contacts.forget
  result_classes:
    contact forgotten: accepted
    refused: refused
  says:
    contact forgotten: The contact is forgotten.
    refused: Not authorized.
- operation: verify person
  public_name: contacts.verify
  result_classes:
    person verified: accepted
    refused: refused
- operation: complete registration
  public_name: contacts.complete_registration
  result_classes:
    registration completed: accepted
    refused: refused
- operation: fail notice
  public_name: contacts.fail_notice
  result_classes:
    notice failed: accepted
    refused: refused
- operation: mark notice uncertain
  public_name: contacts.mark_notice_uncertain
  result_classes:
    notice uncertain: accepted
    refused: refused
- operation: retry notice
  public_name: contacts.retry_notice
  result_classes:
    notice retried: accepted
    refused, notice not failed: refused
    refused: refused
  says:
    notice retried: The notice is on its way again.
    refused, notice not failed: Only a failed notice is retried.
- operation: confirm non-delivery
  public_name: contacts.confirm_non_delivery
  result_classes:
    non-delivery confirmed: accepted
    refused: refused
- operation: give address
  public_name: contacts.give_address
  result_classes:
    address given: accepted
    refused, notice not pending: refused
    refused: refused
- operation: accept KYC
  public_name: contacts.accept_kyc
  result_classes:
    KYC accepted: accepted
    refused: refused
  says:
    KYC accepted: KYC is accepted. web_wallet opens the person's wallets.
- operation: reject KYC
  public_name: contacts.reject_kyc
  result_classes:
    KYC rejected: accepted
    refused: refused
  says:
    KYC rejected: KYC is rejected. The person gets no wallet.
- operation: give pseudonym
  public_name: contacts.give_pseudonym
  result_classes:
    pseudonym given: accepted
    refused: refused
- operation: request wallet notice
  public_name: contacts.request_wallet_notice
  result_classes:
    wallet notice requested: accepted
    refused: refused
- operation: complete wallet notice
  public_name: contacts.complete_wallet_notice
  result_classes:
    wallet notice sent: accepted
    refused: refused
- operation: vouch for shopper
  public_name: contacts.vouch_for_shopper
  result_classes:
    shopper vouched for: accepted
    refused: refused
- operation: ask web_wallet to forget
  public_name: contacts.ask_web_wallet_to_forget
  result_classes:
    web_wallet asked: accepted
    refused, not forgotten: refused
    refused: refused
  says:
    web_wallet asked: web_wallet is asked to forget this person.
    refused, not forgotten: No forgotten contact has this id.
- operation: ask web_shop to forget
  public_name: contacts.ask_web_shop_to_forget
  result_classes:
    web_shop asked: accepted
    refused, not forgotten: refused
    refused: refused
  says:
    web_shop asked: web_shop is asked to forget this person.
    refused, not forgotten: No forgotten contact has this id.
- operation: settle forget request
  public_name: contacts.settle_forget_request
  result_classes:
    forget request settled: accepted
    refused, not waiting: refused
    refused: refused
  says:
    forget request settled: The forget request is settled.
    refused, not waiting: This forget request waits for no answer.
- operation: mark forget request overdue
  public_name: contacts.mark_forget_request_overdue
  result_classes:
    forget request overdue: accepted
    refused, not waiting: refused
    refused: refused
  says:
    forget request overdue: The forget request is overdue.
    refused, not waiting: This forget request waits for no answer.
- operation: list forget requests
  public_name: contacts.list_forget_requests
  result_classes:
    forget requests listed: accepted
    refused: refused
```

### B-7 · subdomain · Which parts of the domain own their own records?
`many` · seeds `DPSD` · traces `3a` §6.2, `industry` (bounded contexts)
fields: `subdomain`; `purpose`, one sentence: the part of the business it covers. When the answer names subdomains, each C-1 state, C-4 link and O-1 operation names its one subdomain. An empty answer means the domain is one subdomain, named after the domain
```yaml
- subdomain: contacts
  purpose: who the registered people are, and how to reach them
```

### B-8 · federations · Which federations may compose the domain?
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, `2g` §6
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
- federation: web
  reason: The web federation lets web_contacts ask web_mail_client for each notice and each wallet notice, web_wallet for each enrollment, and web_wallet and web_shop for each forget. It lets web_mail_client ask for the address at send time, web_wallet ask for a signed-in person's reference, and web_shop ask whether a signed-in person holds a wallet.
```

### B-9 · separation · Which acts does the domain keep apart, so nobody decides too much alone?
`many` · seeds `DPCN` · traces `2e`, `industry` (separation of duties)
fields: `roles`, two or more roles that one principal never holds together; or `operations`, each operation that a role may command and that changes a record about a person, with `own_record`, either `refused` or `allowed`, whether the role's holder may act there on a record about themselves; `refuses_with`, for `refused`, what the holder reads; `reason`, why the domain keeps the acts apart, or lets one person do both. Construction refuses the domain while such an operation has no answer
```yaml
- operations:
    - forget contact
    - retry notice
    - confirm non-delivery
  own_record: allowed
  reason: every person may ask to be forgotten, and neither step about a notice decides anything about the administrator
- operations:
    - accept KYC
    - reject KYC
  own_record: refused
  refuses_with: You may not decide your own KYC. Ask another administrator.
  reason: nobody decides about themselves
```

### B-10 · disclosure · Who may learn each protected value, and why?
`many` · seeds `DPCN` · traces `2e`, `industry` (data protection)
fields: `classes`, one or more classes that protect a C-1 field, or `operation` with `outcome`, an outcome that reveals that a protected value is already in use; `to`, the B-4 actor who may learn it; `about`, either `themselves` or `anyone`, whose values the actor may learn; `reason`, why the actor needs it. Construction refuses the domain while an operation shows a protected value to an actor without one, and while a disclosure opens a value that no operation shows
```yaml
- classes:
    - names
    - contact details
  to: person
  about: themselves
  reason: a person may see what web_contacts keeps about them
- classes:
    - names
    - contact details
  to: contacts administrator
  about: anyone
  reason: the administrator finds the contact to view, help or forget
- classes:
    - contact details
  to: web_mail_client
  about: anyone
  reason: the notice needs the person's address when web_mail_client sends it
- operation: register contact
  outcome: refused, email already registered
  to: person
  about: themselves
  reason: the person learns that they need no second contact
- operation: confirm contact email
  outcome: refused, email already registered
  to: person
  about: themselves
  reason: the person proved the address, so they learn this about their own address alone, and must choose another
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field the record takes from one of the operation's inputs or, in a change to one record, from another field of that record when no input has its name, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: register contact
  subdomain: contacts
  does: create
  thing: contact
  creates: a contact at awaiting notice, with the contact id the platform assigns
  inputs:
    first name:
      type: text
      required: true
      means: the person's first name
    middle name:
      type: text
      required: false
      when_empty: ""
      means: the person's middle name
    last name:
      type: text
      required: false
      when_empty: ""
      means: the person's last name
    current email:
      type: text
      required: true
      means: the email address the person registers from
    web wallet:
      type: yes_no
      required: false
      when_empty: false
      means: true when the person wants a wallet
  outcomes:
    - contact registered
    - refused, email already registered
    - refused
  refuses:
    refused, email already registered: current email
  affects:
    contact:
      change: created
      to: awaiting notice
      copies:
        registration email: current email
  requests:
    - from: web_mail_client
      service: notice
      on: contact registered
      about: contact
      takes:
        reference: reference
  type: simple
- operation: view contact
  subdomain: contacts
  does: read
  thing: contact
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
  outcomes:
    - contact viewed
    - refused
  finds:
    contact:
      missing: refused
  visible:
    - first name
    - middle name
    - last name
    - current email
    - waiting email
    - registration email
    - web wallet
    - stage
  type: simple
- operation: list contacts
  subdomain: contacts
  does: query
  thing: contact
  inputs:
    stage:
      type: text
      required: false
      when_empty: ""
      means: the stage to list, or nothing for every contact
  outcomes:
    - contacts listed
    - refused
  filters:
    match:
      stage: stage
    same_when: exactly
    states:
      - awaiting notice
      - registered
      - notice failed
      - notice uncertain
      - KYC accepted
      - KYC rejected
      - wallet notice pending
      - wallet holder
    when_none_given: lists every record
  visible:
    - first name
    - middle name
    - last name
    - current email
    - registration email
    - web wallet
    - stage
  at_most: 100
  type: simple
- operation: change contact email
  subdomain: contacts
  does: change
  thing: contact
  may_change: the waiting email
  keeps: the contact id, the names, the current email, the registration email, the web wallet choice and the stage
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
    waiting email:
      type: text
      required: true
      means: the new email address
  outcomes:
    - new email waiting
    - refused, wrong stage
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused, wrong stage
  affects:
    contact:
      change: waiting email
      from: registered
      to: registered
  type: simple
- operation: confirm contact email
  subdomain: contacts
  does: change
  thing: contact
  may_change: the current email, which takes the waiting email
  keeps: the contact id, the names, the registration email, the web wallet choice and the stage
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address, which the new address replaces
      by: current email
  outcomes:
    - contact email changed
    - refused, wrong stage
    - refused, email already registered
    - refused
  refuses:
    refused, email already registered: current email
  finds:
    contact:
      missing: refused
      out_of_state: refused, wrong stage
  affects:
    contact:
      change: current email
      from: registered
      to: registered
      copies:
        current email: waiting email
      erases:
        - waiting email
  type: simple
- operation: forget contact
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage, and every personal detail, which it erases
  keeps: the contact id, which is never given again, and the web wallet choice
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
  outcomes:
    - contact forgotten
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: forgotten
      from:
        - registered
        - awaiting notice
        - notice failed
        - notice uncertain
        - KYC accepted
        - KYC rejected
        - wallet notice pending
        - wallet holder
      to: forgotten
      erases:
        - first name
        - middle name
        - last name
        - current email
        - waiting email
        - registration email
        - KYC grounds
        - wallet address
  type: simple
- operation: verify person
  subdomain: contacts
  does: query
  thing: contact
  inputs:
    current email:
      type: text
      required: true
      means: the email address the person proved to the member that asks
  outcomes:
    - person verified
    - refused
  filters:
    match:
      current email: current email
    same_when: ignoring case and repeated spaces
    states:
      - registered
      - KYC accepted
      - KYC rejected
      - wallet notice pending
      - wallet holder
    when_none_given: lists nothing
  visible: []
  at_most: 1
  answers: registered
  type: simple
- operation: complete registration
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every field
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
  outcomes:
    - registration completed
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: registered
      from: awaiting notice
      to: registered
  type: simple
- operation: fail notice
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every field
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
  outcomes:
    - notice failed
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: notice failed
      from: awaiting notice
      to: notice failed
  type: simple
- operation: mark notice uncertain
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every field
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
  outcomes:
    - notice uncertain
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: notice uncertain
      from: awaiting notice
      to: notice uncertain
  type: simple
- operation: retry notice
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every field
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
  outcomes:
    - notice retried
    - refused, notice not failed
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused, notice not failed
  affects:
    contact:
      change: awaiting notice
      from: notice failed
      to: awaiting notice
  requests:
    - from: web_mail_client
      service: notice
      on: notice retried
      about: contact
      takes:
        reference: reference
  type: simple
- operation: confirm non-delivery
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every field
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
  outcomes:
    - non-delivery confirmed
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: notice failed
      from: notice uncertain
      to: notice failed
  type: simple
- operation: give address
  subdomain: contacts
  does: read
  thing: contact
  inputs:
    contact:
      type: text
      required: true
      means: the contact web_mail_client names by web_contacts' reference
  outcomes:
    - address given
    - refused, notice not pending
    - refused
  finds:
    contact:
      missing: refused, notice not pending
      out_of_state: refused, notice not pending
      in:
        - awaiting notice
        - wallet notice pending
  visible:
    - current email
  type: simple
- operation: accept KYC
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage and the KYC grounds
  keeps: every other field
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
    KYC grounds:
      type: text
      required: true
      means: a short note of what the KYC review checked
  outcomes:
    - KYC accepted
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: KYC accepted
      from: registered
      to: KYC accepted
  requests:
    - from: web_wallet
      service: enroll
      on: KYC accepted
      about: contact
      takes:
        reference: reference
  type: simple
- operation: reject KYC
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage and the KYC grounds
  keeps: every other field
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
    KYC grounds:
      type: text
      required: true
      means: a short note of what the KYC review found
  outcomes:
    - KYC rejected
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: KYC rejected
      from: registered
      to: KYC rejected
  type: simple
- operation: give pseudonym
  subdomain: contacts
  does: query
  thing: contact
  inputs:
    current email:
      type: text
      required: true
      means: the name the person signed in with
  outcomes:
    - pseudonym given
    - refused
  filters:
    match:
      current email: current email
    same_when: ignoring case and repeated spaces
    states:
      - KYC accepted
      - wallet notice pending
      - wallet holder
    when_none_given: lists nothing
  visible: []
  at_most: 1
  type: simple
- operation: request wallet notice
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every other field
  inputs:
    contact:
      type: text
      required: true
      means: the contact web_wallet enrolled
  outcomes:
    - wallet notice requested
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: wallet notice pending
      from: KYC accepted
      to: wallet notice pending
  requests:
    - from: web_mail_client
      service: wallet notice
      on: wallet notice requested
      about: contact
      takes:
        reference: reference
  type: simple
- operation: complete wallet notice
  subdomain: contacts
  does: change
  thing: contact
  may_change: the stage
  keeps: every other field
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
  outcomes:
    - wallet notice sent
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: wallet holder
      from: wallet notice pending
      to: wallet holder
  type: simple
- operation: vouch for shopper
  subdomain: contacts
  does: query
  thing: contact
  inputs:
    current email:
      type: text
      required: true
      means: the name the person signed in with
  outcomes:
    - shopper vouched for
    - refused
  filters:
    match:
      current email: current email
    same_when: ignoring case and repeated spaces
    states:
      - wallet holder
    when_none_given: lists nothing
  visible: []
  at_most: 1
  type: simple
- operation: ask web_wallet to forget
  subdomain: contacts
  does: create
  thing: forget request
  creates: a forget request at asked, for web_wallet and the forgotten contact
  inputs:
    contact:
      type: text
      required: true
      means: the contact id of a forgotten contact
    member:
      type: text
      required: false
      when_empty: web_wallet
      means: the member asked, web_wallet when the entry is empty
  outcomes:
    - web_wallet asked
    - refused, not forgotten
    - refused
  finds:
    contact:
      missing: refused, not forgotten
      out_of_state: refused, not forgotten
      in:
        - forgotten
  affects:
    forget request:
      change: created
      to: asked
  requests:
    - from: web_wallet
      service: forget
      on: web_wallet asked
      about: forget request
      takes:
        reference: contact
  type: simple
- operation: ask web_shop to forget
  subdomain: contacts
  does: create
  thing: forget request
  creates: a forget request at asked, for web_shop and the forgotten contact
  inputs:
    contact:
      type: text
      required: true
      means: the contact id of a forgotten contact
    member:
      type: text
      required: false
      when_empty: web_shop
      means: the member asked, web_shop when the entry is empty
  outcomes:
    - web_shop asked
    - refused, not forgotten
    - refused
  finds:
    contact:
      missing: refused, not forgotten
      out_of_state: refused, not forgotten
      in:
        - forgotten
  affects:
    forget request:
      change: created
      to: asked
  requests:
    - from: web_shop
      service: forget
      on: web_shop asked
      about: forget request
      takes:
        reference: contact
  type: simple
- operation: settle forget request
  subdomain: contacts
  does: change
  thing: forget request
  may_change: the stage
  keeps: the contact id and the member
  inputs:
    forget request:
      type: text
      required: true
      means: the forget request's id
  outcomes:
    - forget request settled
    - refused, not waiting
    - refused
  finds:
    forget request:
      missing: refused, not waiting
      out_of_state: refused, not waiting
  affects:
    forget request:
      change: settled
      from:
        - asked
        - overdue
      to: settled
  type: simple
- operation: mark forget request overdue
  subdomain: contacts
  does: change
  thing: forget request
  may_change: the stage
  keeps: the contact id and the member
  inputs:
    forget request:
      type: text
      required: true
      means: the forget request's id
  outcomes:
    - forget request overdue
    - refused, not waiting
    - refused
  finds:
    forget request:
      missing: refused, not waiting
      out_of_state: refused, not waiting
  affects:
    forget request:
      change: overdue
      from: asked
      to: overdue
  type: simple
- operation: list forget requests
  subdomain: contacts
  does: query
  thing: forget request
  inputs:
    member:
      type: text
      required: false
      when_empty: ""
      means: the member whose requests to list, or nothing for every member
  outcomes:
    - forget requests listed
    - refused
  filters:
    match:
      member: member
    same_when: exactly
    states:
      - asked
      - overdue
    when_none_given: lists every record
  visible:
    - contact
    - member
    - stage
  at_most: 100
  type: simple
```

### O-2 · rule · What must an operation meet?
`many` · seeds `DPCN` · traces `6c` §5 (its governance), DP-2
fields: `applies_to`, `holds` in CEL, `refuses_with`, `reason`
```yaml
- applies_to: register contact
  holds: first_name.matches('[^ ]') && current_email.matches('[^ ]')
  refuses_with: Please enter your first name and current email.
  reason: a contact needs a name and an address that reaches the person (status S1)
- applies_to: register contact
  holds: size(first_name) <= 100 && size(middle_name) <= 100 && size(last_name) <= 100 && !first_name.matches('[<>@]') && !middle_name.matches('[<>@]') && !last_name.matches('[<>@]')
  refuses_with: Please check your name.
  reason: a name has at most 100 characters, and holds no <, > or @ (status S2, table.settings)
- applies_to: register contact
  holds: current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') && !blank_inside(current_email)
  refuses_with: Please check your current email.
  reason: one @, some text before it, and a domain with a dot after it (status S2)
- applies_to: change contact email
  holds: waiting_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') && !blank_inside(waiting_email)
  refuses_with: Please check your current email.
  reason: one @, some text before it, and a domain with a dot after it
- applies_to: ask web_wallet to forget
  holds: member == 'web_wallet'
  refuses_with: This operation asks only web_wallet.
  reason: each member has a workflow of its own, because each request goes to one member
- applies_to: ask web_shop to forget
  holds: member == 'web_shop'
  refuses_with: This operation asks only web_shop.
  reason: each member has a workflow of its own, because each request goes to one member
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBWF` · traces `3a` §8
fields: `operation`; `event`, named once in the domain; `carries`, the C-1 states the operation affects whose identifiers the event carries; `meaning`, one sentence for the fact the event reports; `subject`, the carried state the fact is about, when the event carries more than one; `fields`, for each carried state, the fields the event carries with it; `published`, `yes` when other members of a federation may subscribe to the event
```yaml
- operation: register contact
  event: contact registered
  carries:
    - contact
  fields:
    contact:
      - web wallet
- operation: view contact
  event: contact viewed
  carries: []
- operation: list contacts
  event: contacts listed
  carries: []
- operation: change contact email
  event: new email waiting
  carries:
    - contact
- operation: confirm contact email
  event: contact email changed
  carries:
    - contact
- operation: forget contact
  event: contact forgotten
  meaning: web_contacts erased a person's contact, and each member that keeps a record about them is asked to forget them.
  carries:
    - contact
- operation: verify person
  event: person verified
  carries: []
- operation: complete registration
  event: registration completed
  meaning: A person's notice reached them, and they are registered.
  carries:
    - contact
  fields:
    contact:
      - web wallet
- operation: fail notice
  event: notice failed
  meaning: A person's notice did not go out, or no reply came in time.
  carries:
    - contact
- operation: mark notice uncertain
  event: notice uncertain
  meaning: The mail server's answer about a person's notice was lost.
  carries:
    - contact
- operation: retry notice
  event: notice retried
  meaning: The administrator asked for a failed notice again.
  carries:
    - contact
- operation: confirm non-delivery
  event: non-delivery confirmed
  meaning: The administrator confirmed that an uncertain notice never arrived.
  carries:
    - contact
- operation: give address
  event: address given
  meaning: web_contacts gave web_mail_client an address for a pending notice, and kept no copy.
  carries: []
- operation: accept KYC
  event: KYC accepted
  meaning: The administrator accepted a person's KYC, and web_wallet is asked to enroll them.
  carries:
    - contact
- operation: reject KYC
  event: KYC rejected
  meaning: The administrator rejected a person's KYC, and the person gets no wallet.
  carries:
    - contact
- operation: give pseudonym
  event: pseudonym given
  meaning: web_contacts gave web_wallet its reference for a signed-in person, or nothing.
  carries: []
- operation: request wallet notice
  event: wallet notice requested
  meaning: web_wallet opened a person's wallets, and web_mail_client is asked to tell them.
  carries:
    - contact
- operation: complete wallet notice
  event: wallet notice sent
  meaning: The wallet notice reached the person, and they hold wallets.
  carries:
    - contact
- operation: vouch for shopper
  event: shopper vouched for
  meaning: web_contacts gave web_shop its reference for a wallet holder, or nothing.
  carries: []
- operation: ask web_wallet to forget
  event: web_wallet asked
  meaning: web_contacts asked web_wallet to forget a person, and waits for its answer.
  carries:
    - forget request
- operation: ask web_shop to forget
  event: web_shop asked
  meaning: web_contacts asked web_shop to forget a person, and waits for its answer.
  carries:
    - forget request
- operation: settle forget request
  event: forget request settled
  meaning: A member holds nothing that names a forgotten person any more.
  carries:
    - forget request
- operation: mark forget request overdue
  event: forget request overdue
  meaning: A member did not settle a forget request in time, and the contacts administrator answers for it.
  carries:
    - forget request
- operation: list forget requests
  event: forget requests listed
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `known_as`, when `caller` names a role and the domain's people sign in through another member, the reference that member gives for the caller; `signed_in_as`, the address this person signed in with, when it is not the actor's `sample_name`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: register contact
  caller: person
  given: no contacts
  request:
    first name: Bachi
    last name: Peachy
    current email: bachi.peachy@omnibachi.org
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a contact at registered, with web wallet Yes and registration email bachi.peachy@omnibachi.org, and a trail entry
  because: no contact uses the address; the event carries web wallet Yes, which slice 2's KYC review hears
- when: register contact
  caller: person
  signed_in_as: gomer.adams@omnibachi.org
  given: no contacts
  request:
    first name: Gomer
    last name: Adams
    current email: gomer.adams@omnibachi.org
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a contact at registered, with web wallet No, and a trail entry
  because: web wallet left out means No
- when: register contact
  caller: person
  signed_in_as: bachi@omnibachi.org
  given: no contacts
  request:
    first name: Bachi
    current email: bachi@omnibachi.org
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a contact at registered, with no middle or last name, and a trail entry
  because: only the first name is required
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet
  request:
    first name: Bachi
    current email: " Bachi.Peachy@Omnibachi.org "
  then: refused, email already registered
  shows:
    message: This address belongs to an existing registration. Sign in with your current address.
  keeps: only a trail entry
  because: the address matches Bachi Peachy's, ignoring case and spaces
- when: register contact
  caller: isha.adams@omnibachi.org
  given: no contacts
  request:
    first name: "   "
    current email: isha.adams@omnibachi.org
  then: refused
  shows:
    message: Please enter your first name and current email.
  keeps: only a trail entry
  because: spaces only count as left out
- when: register contact
  caller: isha.adams@omnibachi.org
  given: no contacts
  request:
    first name: Isha
    last name: Adams
    current email: isha.adams@omnibachi
  then: refused
  shows:
    message: Please check your current email.
  keeps: only a trail entry
  because: the domain holds no dot
- when: register contact
  caller: liam.adams@omnibachi.org
  given: no contacts
  request:
    first name: L<iam>
    last name: Adams
    current email: liam.adams@omnibachi.org
  then: refused
  shows:
    message: Please check your name.
  keeps: only a trail entry
  because: the first name holds < and >
- when: register contact
  caller: person
  signed_in_as: liam.adams@omnibachi.org
  given: no contacts
  request:
    first name: Liam
    last name: Adams
    current email: liam.adams@omnibachi.org
    web wallet: false
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a contact at registered, with web wallet No, and a trail entry
  because: a person who chooses No gets one sentence
- when: register contact
  caller: ""
  given: no contacts
  request:
    first name: Liam
    last name: Adams
    current email: liam.adams@omnibachi.org
  then: refused
  shows:
    message: Sign in with the email address you want to register.
  keeps: only a trail entry
  because: a person signs in before they start anything (S0, policy.sign_in)
- when: register contact
  caller: person
  signed_in_as: owner@omnibachi.org
  given: no contacts
  request:
    first name: Bhash
    last name: Ganti
    current email: owner@omnibachi.org
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a contact awaiting its notice, with web wallet Yes, and a trail entry
  because: no contact uses the address, and a person who holds a role registers like any other
- when: view contact
  caller: person
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact viewed
  keeps: a trail entry
  because: the contact's current email is the caller's
- when: view contact
  caller: bachi.peachy@omnibachi.org
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request:
    contact: gomer.adams@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the guard refuses a contact whose current email is not the caller's
- when: view contact
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: liam.adams@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the answer is the one another person's contact gets
- when: view contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: list contacts
  caller: contacts administrator
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request: {}
  then: contacts listed
  keeps: a trail entry
  because: with no stage given, the list holds every contact
- when: list contacts
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator lists contacts
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: bachi.peachy+new@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: the contact with waiting email bachi.peachy+new@omnibachi.org, current email and registration email bachi.peachy@omnibachi.org, and a trail entry
  because: the person has not signed in with the new address yet
- when: change contact email
  caller: person
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out, with register_contact/case.wants_wallet registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: gomer.adams@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: Bachi Peachy's contact with waiting email gomer.adams@omnibachi.org, and Gomer's contact as it was
  because: the answer is the one a free address gets, and only Gomer can confirm theirs
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: bachi.peachy+other@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: the contact with waiting email bachi.peachy+other@omnibachi.org, and a trail entry
  because: one contact has one waiting address
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: gomer.adams@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: the contact with waiting email gomer.adams@omnibachi.org, and a trail entry
  because: Gomer has not registered, and the answer is the same
- when: change contact email
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: bachi.peachy@omnibachi
  then: refused
  shows:
    message: Please check your current email.
  keeps: only a trail entry
  because: the domain holds no dot
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: bachi.peachy+new@omnibachi.org
  then: refused, wrong stage
  shows:
    message: You cannot change your email at this stage.
  keeps: only a trail entry
  because: the contact still awaits its notice
- when: change contact email
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: bachi.peachy+new@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: change contact email
  caller: bachi.peachy@omnibachi.org
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request:
    contact: gomer.adams@omnibachi.org
    waiting email: bachi.peachy+new@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the guard refuses a contact whose current email is not the caller's, at every stage
- when: change contact email
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: liam.adams@omnibachi.org
    waiting email: bachi.peachy+new@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the answer is the one another person's contact gets
- when: confirm contact email
  caller: person
  signed_in_as: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact email changed
  shows:
    message: Your email address is changed.
  keeps: the contact with current email bachi.peachy+new@omnibachi.org, registration email bachi.peachy@omnibachi.org and no waiting email, and a trail entry
  because: the person signed in with the address that waits, and no contact uses it
- when: confirm contact email
  caller: liam.adams@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the address that waits is not the one Liam signed in with
- when: confirm contact email
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a sign-in with the new address proves it
- when: confirm contact email
  caller: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no address waits
- when: confirm contact email
  caller: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, with current email bachi.peachy+new@omnibachi.org as in confirm_contact_email/case.confirms
  request:
    contact: bachi.peachy+new@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no address waits any more
- when: confirm contact email
  caller: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, whose first new address of change_contact_email/case.new_address_waits gave way to the second of change_contact_email/case.another_request
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the second address waits in place of the first
- when: confirm contact email
  caller: person
  signed_in_as: gomer.adams@omnibachi.org
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out, where Bachi Peachy asked for Gomer's address as in change_contact_email/case.taken_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused, email already registered
  shows:
    message: This email address is already registered.
  keeps: only a trail entry
  because: Gomer's own contact holds the address, and Gomer learns this about their own address alone
- when: change contact email
  caller: person
  signed_in_as: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, with current email bachi.peachy+new@omnibachi.org as in confirm_contact_email/case.confirms
  request:
    contact: bachi.peachy+new@omnibachi.org
    waiting email: bachi.peachy@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: the contact with waiting email bachi.peachy@omnibachi.org and current email bachi.peachy+new@omnibachi.org, and a trail entry
  because: the first address waits like any other
- when: confirm contact email
  caller: person
  signed_in_as: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, whose current email changed as in confirm_contact_email/case.confirms, and who asked for the registration email again as in change_contact_email/case.first_address_again
  request:
    contact: bachi.peachy+new@omnibachi.org
  then: contact email changed
  shows:
    message: Your email address is changed.
  keeps: the contact with current email and registration email bachi.peachy@omnibachi.org, and a trail entry
  because: the registration email is the contact's own, so nobody else holds it
- when: confirm contact email
  caller: liam.adams@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: isha.adams@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the answer is the one another person's contact gets
- when: confirm contact email
  caller: ""
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: view contact
  caller: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose new address waits as in change_contact_email/case.new_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the person has not confirmed the address, so the contact is not theirs by it
- when: register contact
  caller: person
  signed_in_as: gomer.adams@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, where Bachi Peachy asked for Gomer's address as in change_contact_email/case.free_address_waits
  request:
    first name: Gomer
    last name: Adams
    current email: gomer.adams@omnibachi.org
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a contact at awaiting notice for Gomer, and a trail entry
  because: a waiting email claims nothing
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, with current email bachi.peachy+new@omnibachi.org as in confirm_contact_email/case.confirms
  request:
    first name: Bachi
    last name: Peachy
    current email: bachi.peachy@omnibachi.org
  then: refused, email already registered
  shows:
    message: This address belongs to an existing registration. Sign in with your current address.
  keeps: only a trail entry
  because: the address is Bachi Peachy's registration email, the contact's key
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a person may ask to be forgotten
- when: forget contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: forget contact
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: liam.adams@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the answer is the one another person's contact gets
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent and forgotten as in forget_contact/case.person_forgets
  request:
    first name: Bachi
    last name: Peachy
    current email: bachi.peachy@omnibachi.org
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a new contact at awaiting notice, with a new contact id
  because: forgetting deleted the old contact, so its addresses are free
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wallet_left_out, registered as in complete_registration/case.gomer_notice_sent
  request:
    contact: gomer.adams@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: the administrator may forget any contact
- when: verify person
  caller: web_fun
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    current email: bachi.peachy@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: a registered contact has the address
- when: verify person
  caller: web_fun
  given: no contacts
  request:
    current email: liam.adams@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: the answer is not registered, and the member refuses Liam
- when: verify person
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    current email: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_fun asks whether a person is registered
- when: verify person
  caller: web_fun
  given: the contact of register_contact/case.wants_wallet
  request:
    current email: "   "
  then: person verified
  keeps: a trail entry
  because: the answer is not registered; an empty address matches nobody
- when: complete registration
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: registration completed
  keeps: the contact at registered, and a trail entry
  because: the notice reached the person
- when: complete registration
  caller: web_mail_client
  given: the contact of register_contact/case.wallet_left_out, awaiting notice
  request:
    contact: @register_contact/case.wallet_left_out
  then: registration completed
  keeps: the contact at registered, and a trail entry
  because: the notice reached the person
- when: complete registration
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_mail_client's reply completes a registration
- when: fail notice
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: notice failed
  keeps: the contact at notice failed, and a trail entry
  because: the mail server refused the notice
- when: fail notice
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the administrator never fails a notice by hand
- when: mark notice uncertain
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: notice uncertain
  keeps: the contact at notice uncertain, and a trail entry
  because: the person may have the email
- when: retry notice
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, whose notice failed as in fail_notice/case.notice_not_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: notice retried
  shows:
    message: The notice is on its way again.
  keeps: the contact at awaiting notice, a new notice request, and a trail entry
  because: a failed notice may be sent again
- when: retry notice
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, whose notice failed as in fail_notice/case.notice_not_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator retries a notice
- when: retry notice
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused, notice not failed
  shows:
    message: Only a failed notice is retried.
  keeps: only a trail entry
  because: only a failed notice is retried
- when: confirm non-delivery
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, whose notice is uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: bachi.peachy@omnibachi.org
  then: non-delivery confirmed
  keeps: the contact at notice failed, and a trail entry
  because: the administrator checked with the person
- when: confirm non-delivery
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, whose notice is uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator confirms non-delivery
- when: give address
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: address given
  keeps: a trail entry that holds no address
  because: the contact awaits its notice
- when: give address
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: @register_contact/case.wants_wallet
  then: refused, notice not pending
  keeps: only a trail entry
  because: web_contacts gives the address only for a pending notice
- when: give address
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_mail_client asks for an address
- when: verify person
  caller: web_fun
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    current email: bachi.peachy@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: the answer is not registered while the notice waits
- when: mark notice uncertain
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the administrator never marks a notice uncertain by hand
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a person may be forgotten at every stage
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, at notice failed as in fail_notice/case.notice_not_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a failed notice holds no person back from being forgotten
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, at notice uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: an uncertain notice holds no person back from being forgotten
- when: give address
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.notice_waits while the notice waited
  request:
    contact: @register_contact/case.wants_wallet
  then: refused, notice not pending
  keeps: only a trail entry
  because: the contact is forgotten, so no notice is pending for it
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, with current email bachi.peachy+new@omnibachi.org as in confirm_contact_email/case.confirms
  request:
    contact: bachi.peachy+new@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: the administrator may forget any contact
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, which changed its email as in confirm_contact_email/case.confirms and was forgotten as in forget_contact/case.changed_email
  request:
    first name: Liam
    current email: bachi.peachy@omnibachi.org
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a new contact at awaiting notice, with a new contact id and registration email bachi.peachy@omnibachi.org
  because: forgetting erased the old contact's registration email, so the address is free and the new contact starts empty
- when: register contact
  caller: person
  signed_in_as: isha.adams@omnibachi.org
  given: the contact of register_contact/case.wants_wallet
  request:
    first name: Isha
    last name: Adams
    current email: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Sign in with the email address you want to register.
  keeps: only a trail entry
  because: the address is not the caller's, so the answer comes before the search for it
- when: register contact
  caller: person
  signed_in_as: isha.adams@omnibachi.org
  given: no contacts
  request:
    first name: Isha
    last name: Adams
    current email: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Sign in with the email address you want to register.
  keeps: only a trail entry
  because: the caller has not proved the address, and the answer is the one a registered address gets
- when: accept KYC
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    KYC grounds: passport checked
  then: KYC accepted
  shows:
    message: KYC is accepted. web_wallet opens the person's wallets.
  keeps: the contact at KYC accepted with its KYC grounds, an enrollment request to web_wallet, and a trail entry
  because: the person is registered, and the administrator runs KYC
- when: accept KYC
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    KYC grounds: passport checked
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator runs KYC
- when: accept KYC
  caller: contacts administrator
  given: the contact of register_contact/case.administrator_registers, which is the administrator's own
  request:
    contact: owner@omnibachi.org
    KYC grounds: passport checked
  then: refused
  shows:
    message: You may not decide your own KYC. Ask another administrator.
  keeps: only a trail entry
  because: nobody decides about themselves
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    waiting email: owner@omnibachi.org
  then: new email waiting
  shows:
    message: Sign in with your new address, and confirm it. Until then, nothing changes.
  keeps: the contact with waiting email owner@omnibachi.org, and a trail entry
  because: the answer is the one any address gets, and only the administrator can confirm theirs
- when: accept KYC
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, whose person asked for the administrator's address as in change_contact_email/case.administrators_address_waits
  request:
    contact: bachi.peachy@omnibachi.org
    KYC grounds: passport checked
  then: KYC accepted
  shows:
    message: KYC is accepted. web_wallet opens the person's wallets.
  keeps: the contact at KYC accepted with its KYC grounds, an enrollment request to web_wallet, and a trail entry
  because: the contact is Bachi Peachy's until somebody proves the new address, so the administrator decides
- when: confirm contact email
  caller: person
  signed_in_as: bachi.peachy+new@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, whose new address waits as in change_contact_email/case.new_address_waits, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    contact: bachi.peachy@omnibachi.org
  then: refused, wrong stage
  shows:
    message: You cannot change your email at this stage.
  keeps: only a trail entry
  because: the contact no longer stands at registered, so the current email stays
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a person may be forgotten at every stage
- when: verify person
  caller: web_fun
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: bachi.peachy@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: KYC accepted counts as registered
- when: reject KYC
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    KYC grounds: document expired
  then: KYC rejected
  shows:
    message: KYC is rejected. The person gets no wallet.
  keeps: the contact at KYC rejected with its KYC grounds, and a trail entry
  because: the person is registered, and the administrator runs KYC
- when: reject KYC
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
    KYC grounds: document expired
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator runs KYC
- when: reject KYC
  caller: contacts administrator
  given: the contact of register_contact/case.administrator_registers, which is the administrator's own
  request:
    contact: owner@omnibachi.org
    KYC grounds: passport checked
  then: refused
  shows:
    message: You may not decide your own KYC. Ask another administrator.
  keeps: only a trail entry
  because: nobody decides about themselves
- when: verify person
  caller: web_fun
  given: the contact of register_contact/case.wants_wallet, at KYC rejected as in reject_kyc/case.administrator_rejects
  request:
    current email: bachi.peachy@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: KYC rejected counts as registered
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, at KYC rejected as in reject_kyc/case.administrator_rejects
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a person may be forgotten at every stage
- when: give pseudonym
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: bachi.peachy@omnibachi.org
  then: pseudonym given
  keeps: a trail entry
  because: a contact at KYC accepted has the address
- when: give pseudonym
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_wallet asks for a pseudonym
- when: request wallet notice
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    contact: @register_contact/case.wants_wallet
  then: wallet notice requested
  keeps: the contact at wallet notice pending, a wallet notice request to web_mail_client, and a trail entry
  because: web_wallet opened the person's wallets
- when: request wallet notice
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_wallet's reply starts the wallet notice
- when: complete wallet notice
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, at wallet notice pending as in request_wallet_notice/case.user_enrolled
  request:
    contact: @register_contact/case.wants_wallet
  then: wallet notice sent
  keeps: the contact at wallet holder, and a trail entry
  because: the wallet notice reached the person
- when: complete wallet notice
  caller: bachi.peachy@omnibachi.org
  given: the contact of register_contact/case.wants_wallet, at wallet notice pending as in request_wallet_notice/case.user_enrolled
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the wallet notice's reply completes it
- when: give address
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, at wallet notice pending as in request_wallet_notice/case.user_enrolled
  request:
    contact: @register_contact/case.wants_wallet
  then: address given
  keeps: a trail entry that holds no address
  because: the contact's wallet notice is pending
- when: give pseudonym
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    current email: bachi.peachy@omnibachi.org
  then: pseudonym given
  keeps: a trail entry
  because: a wallet holder has the address
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    contact: bachi.peachy@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is forgotten.
  keeps: the contact at forgotten without any personal detail, and a trail entry
  delivers:
    - web_shop asked
    - web_wallet asked
  because: a person may be forgotten at every stage
- when: vouch for shopper
  caller: web_shop
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    current email: bachi.peachy@omnibachi.org
  then: shopper vouched for
  keeps: a trail entry
  because: a wallet holder has the address
- when: vouch for shopper
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    current email: bachi.peachy@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: each member asks only for its own reference
- when: ask web_wallet to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
  then: web_wallet asked
  shows:
    message: web_wallet is asked to forget this person.
  keeps: a forget request at asked, a request to web_wallet, and a trail entry
  because: the administrator answers for a missing reply, and may ask again
- when: ask web_wallet to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: @register_contact/case.wants_wallet
  then: refused, not forgotten
  shows:
    message: No forgotten contact has this id.
  keeps: only a trail entry
  because: web_contacts asks a member to forget only a person it forgot itself
- when: ask web_wallet to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
    member: web_shop
  then: refused
  shows:
    message: This operation asks only web_wallet.
  keeps: only a trail entry
  because: each member has a workflow of its own
- when: ask web_wallet to forget
  caller: person
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the contacts administrator asks by hand
- when: ask web_shop to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
  then: web_shop asked
  shows:
    message: web_shop is asked to forget this person.
  keeps: a forget request at asked, a request to web_shop, and a trail entry
  because: the administrator answers for a missing reply, and may ask again
- when: ask web_shop to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: @register_contact/case.wants_wallet
  then: refused, not forgotten
  shows:
    message: No forgotten contact has this id.
  keeps: only a trail entry
  because: web_contacts asks a member to forget only a person it forgot itself
- when: ask web_shop to forget
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
    member: web_wallet
  then: refused
  shows:
    message: This operation asks only web_shop.
  keeps: only a trail entry
  because: each member has a workflow of its own
- when: ask web_shop to forget
  caller: person
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the contacts administrator asks by hand
- when: settle forget request
  caller: contacts administrator
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, at asked
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: forget request settled
  shows:
    message: The forget request is settled.
  keeps: the request at settled, and a trail entry
  because: the member's owner confirmed that the member forgot the person
- when: settle forget request
  caller: web_wallet
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, at asked
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: forget request settled
  shows:
    message: The forget request is settled.
  keeps: the request at settled, and a trail entry
  because: web_wallet holds nothing that names the person any more
- when: settle forget request
  caller: contacts administrator
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, overdue as in mark_forget_request_overdue/case.marks
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: forget request settled
  shows:
    message: The forget request is settled.
  keeps: the request at settled, and a trail entry
  because: a late answer still counts
- when: settle forget request
  caller: contacts administrator
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, settled
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: refused, not waiting
  shows:
    message: This forget request waits for no answer.
  keeps: only a trail entry
  because: the member already answered
- when: settle forget request
  caller: person
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, at asked
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the contacts administrator settles by hand
- when: mark forget request overdue
  caller: contacts administrator
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, at asked
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: forget request overdue
  shows:
    message: The forget request is overdue.
  keeps: the request at overdue, and a trail entry
  because: the administrator knows that no answer comes
- when: mark forget request overdue
  caller: contacts administrator
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, settled
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: refused, not waiting
  shows:
    message: This forget request waits for no answer.
  keeps: only a trail entry
  because: the member already answered
- when: mark forget request overdue
  caller: person
  given: the forget request of ask_web_wallet_to_forget/case.asks_again, at asked
  request:
    forget request: @ask_web_wallet_to_forget/case.asks_again
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the contacts administrator marks by hand
- when: list forget requests
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets, with one request to each member
  request: {}
  then: forget requests listed
  keeps: a trail entry
  because: both members still owe an answer
- when: list forget requests
  caller: person
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets, with one request to each member
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the contacts administrator sees them
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `by`, for another member's event, the operation there that announces it; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`, and `otherwise`, for each other state the arrival can find the record in: the states `in`, the `answer`, `a later path starts it` or `it no longer matters`, and the `reason`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: give address
  request: address
  from: web_mail_client
  inputs:
    - input: contact
      field: reference
  reason: web_mail_client sends the notice web_contacts asked for, to the address web_contacts holds
- operation: verify person
  request: registration
  from: web_fun
  inputs:
    - input: current email
      field: current email
  reason: web_fun serves only a registered person, and web_contacts alone knows who is registered
- operation: complete registration
  reply: notice
  from: web_mail_client
  outcome: notice sent
  inputs:
    - input: contact
      about: true
  when:
    in:
      - awaiting notice
    otherwise:
      - in:
          - notice failed
        answer: it no longer matters
        reason: the deadline already failed the notice, and the administrator may try it again
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to register
  reason: a person is registered once the notice reaches them
- operation: fail notice
  reply: notice
  from: web_mail_client
  outcome: notice not sent
  inputs:
    - input: contact
      about: true
  when:
    in:
      - awaiting notice
    otherwise:
      - in:
          - notice failed
        answer: it no longer matters
        reason: the deadline already failed the notice, and the administrator may try it again
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to register
  reason: the mail server refused the notice, so the administrator may retry it
- operation: fail notice
  reply: notice
  from: web_mail_client
  outcome: no address
  inputs:
    - input: contact
      about: true
  when:
    in:
      - awaiting notice
    otherwise:
      - in:
          - notice failed
        answer: it no longer matters
        reason: the deadline already failed the notice, and the administrator may try it again
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to register
  reason: web_mail_client sent nothing, so the administrator may retry it
- operation: fail notice
  reply: notice
  from: web_mail_client
  outcome: refused
  inputs:
    - input: contact
      about: true
  when:
    in:
      - awaiting notice
    otherwise:
      - in:
          - notice failed
        answer: it no longer matters
        reason: the deadline already failed the notice, and the administrator may try it again
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to register
  reason: web_mail_client refused the request, so nothing was sent
- operation: mark notice uncertain
  reply: notice
  from: web_mail_client
  outcome: notice uncertain
  inputs:
    - input: contact
      about: true
  when:
    in:
      - awaiting notice
    otherwise:
      - in:
          - notice failed
        answer: it no longer matters
        reason: the deadline already failed the notice, and the administrator may try it again
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to register
  reason: the person may have the email, so nobody sends it again on their own
- operation: give pseudonym
  request: pseudonym
  from: web_wallet
  inputs:
    - input: current email
      field: name
  reason: a person signs in once, and web_wallet sees them only under its own reference
- operation: request wallet notice
  reply: enroll
  from: web_wallet
  outcome: user enrolled
  inputs:
    - input: contact
      about: true
  when:
    in:
      - KYC accepted
  reason: the person's wallets are open, so web_contacts tells them
- operation: complete wallet notice
  reply: wallet notice
  from: web_mail_client
  outcome: notice sent
  inputs:
    - input: contact
      about: true
  when:
    in:
      - wallet notice pending
    otherwise:
      - in:
          - forgotten
        answer: it no longer matters
        reason: the person is forgotten, so nobody is left to become a wallet holder
  reason: the person knows their wallets are open once the notice reaches them
- operation: vouch for shopper
  request: shopper
  from: web_shop
  inputs:
    - input: current email
      field: name
  reason: a person signs in once, and web_shop sees them only under its own reference
- operation: ask web_wallet to forget
  event: contact forgotten
  inputs:
    - input: contact
      carried: contact
  reason: web_wallet keeps a record under web_contacts' reference for the person, so it must forget them too
- operation: ask web_wallet to forget
  reply: enroll
  from: web_wallet
  outcome: user enrolled
  inputs:
    - input: contact
      about: true
  when:
    in:
      - forgotten
  reason: web_wallet enrolled a person web_contacts had already forgotten, so it must forget them again
- operation: settle forget request
  reply: forget
  from: web_wallet
  outcome: settled
  inputs:
    - input: forget request
      about: true
  when:
    in:
      - asked
      - overdue
    otherwise:
      - in:
          - settled
        answer: it no longer matters
        reason: the administrator already settled the request by hand
  reason: web_wallet holds nothing that names the person any more, and a late answer still counts
- operation: ask web_shop to forget
  event: contact forgotten
  inputs:
    - input: contact
      carried: contact
  reason: web_shop keeps a record under web_contacts' reference for the person, so it must forget them too
- operation: settle forget request
  reply: forget
  from: web_shop
  outcome: settled
  inputs:
    - input: forget request
      about: true
  when:
    in:
      - asked
      - overdue
    otherwise:
      - in:
          - settled
        answer: it no longer matters
        reason: the administrator already settled the request by hand
  reason: web_shop holds nothing that names the person any more, and a late answer still counts
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBWF` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the owner's grant. The machine writes it as a start path of the operation's workflow, and its reason as a row of the domain constitution
```yaml
- operation: fail notice
  record: contact
  state: awaiting notice
  after: 900
  reason: a person should not wait without end for their registration to complete
- operation: mark forget request overdue
  record: forget request
  state: asked
  after: 86400
  reason: a missing answer must show, so the contacts administrator follows it up
```

## C. Capabilities

### C-1 · state · What does the domain remember?
`many` · seeds `DPRT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `held_in`, the lifecycle states in which a record holds its unique value, when a state such as cancelled frees it, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, `normalize`, `lower case trimmed` for a value the platform stores and compares in that form, `names_principal`, `true` for a field that holds the name or the reference the domain knows a person by, `awaits_proof`, `true` for a field that holds a name a person asked for and has not proved yet, which a B-5 `guard` may compare with the caller and which decides nothing else, and `protected`, the classes that protect the field, in the domain's own words, for a value that reaches a person or a member only by a disclosure B-10 states; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: contact
  lifecycle:
    states:
      - awaiting notice
      - registered
      - notice failed
      - notice uncertain
      - KYC accepted
      - KYC rejected
      - wallet notice pending
      - wallet holder
      - forgotten
    initial:
      - awaiting notice
    final:
      - forgotten
    transitions:
      - to: awaiting notice
        by: register contact
      - from: awaiting notice
        to: registered
        by: complete registration
      - from: awaiting notice
        to: notice failed
        by: fail notice
      - from: awaiting notice
        to: notice uncertain
        by: mark notice uncertain
      - from: notice failed
        to: awaiting notice
        by: retry notice
      - from: notice uncertain
        to: notice failed
        by: confirm non-delivery
      - from: registered
        to: registered
        by: change contact email
      - from: registered
        to: registered
        by: confirm contact email
      - from: registered
        to: KYC accepted
        by: accept KYC
      - from: registered
        to: KYC rejected
        by: reject KYC
      - from: KYC accepted
        to: wallet notice pending
        by: request wallet notice
      - from: wallet notice pending
        to: wallet holder
        by: complete wallet notice
      - from: registered
        to: forgotten
        by: forget contact
      - from: awaiting notice
        to: forgotten
        by: forget contact
      - from: notice failed
        to: forgotten
        by: forget contact
      - from: notice uncertain
        to: forgotten
        by: forget contact
      - from: KYC accepted
        to: forgotten
        by: forget contact
      - from: KYC rejected
        to: forgotten
        by: forget contact
      - from: wallet notice pending
        to: forgotten
        by: forget contact
      - from: wallet holder
        to: forgotten
        by: forget contact
  subdomain: contacts
  identity: an identifier the service assigns at registration; it never changes
  key: registration email
  reserves:
    - current email
    - registration email
  fields:
    first name:
      type: text
      role: attribute
      required: false
      protected:
        - names
    middle name:
      type: text
      role: attribute
      required: false
      protected:
        - names
    last name:
      type: text
      role: attribute
      required: false
      protected:
        - names
    current email:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: This email address is already registered.
      normalize: lower case trimmed
      names_principal: true
      protected:
        - contact details
    waiting email:
      type: text
      role: attribute
      required: false
      normalize: lower case trimmed
      awaits_proof: true
      protected:
        - contact details
    registration email:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: This email address is already registered.
      normalize: lower case trimmed
      names_principal: true
      protected:
        - contact details
    web wallet:
      type: yes_no
      role: attribute
      required: true
    KYC grounds:
      type: text
      role: attribute
      required: false
      protected:
        - identity check
    wallet address:
      type: text
      role: attribute
      required: false
      protected:
        - wallet link
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - register contact
    - change contact email
    - confirm contact email
    - forget contact
- state: forget request
  lifecycle:
    states:
      - asked
      - overdue
      - settled
    initial:
      - asked
    final:
      - settled
    transitions:
      - to: asked
        by: ask web_wallet to forget
      - to: asked
        by: ask web_shop to forget
      - from: asked
        to: settled
        by: settle forget request
      - from: overdue
        to: settled
        by: settle forget request
      - from: asked
        to: overdue
        by: mark forget request overdue
  subdomain: contacts
  identity: an identifier the service assigns when web_contacts asks; it never changes
  fields:
    contact:
      type: reference
      of: contact
      role: attribute
      required: true
    member:
      type: text
      role: attribute
      required: true
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - ask web_wallet to forget
    - ask web_shop to forget
    - settle forget request
    - mark forget request overdue
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`; `when_it_fails` and `when_unknown`, each with the `outcome` the operation then ends with and what it `shows`: the first when nothing was written, the second when nobody can say whether it was
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPRL` · traces `6c` §5 (its stores), `3a` §6.2
fields: `link`; `from` and `to`, each a state C-1 declares; `cardinality`, one of one to one, one to many or many to many; `when_from_goes` and `when_to_goes`, each one of ends the link, removes the other or refuses; `subdomain`, the B-7 subdomain that owns it
```yaml
[]
```

### C-5 · request_record · What does the domain record about every request, answered or refused?
`many` · seeds `DBCS`, and requests to the platform lanes · traces `3e`, `6c` §5 (its stores), SM-7a
fields: `record`, `holds`, `leaves_out`, `reviewed_by`, `removed_by`; `atomic_with`, the operations whose entry commits with their change; `platform_records`, the requests the platform refuses before the domain runs
```yaml
- record: the activity trail
  holds: every request, admitted or refused. Each entry holds who asked, the operation, its position and time, the request identity, the contact id when there is one, and the outcome.
  leaves_out: every personal detail of profile.privacy. A person appears only by their contact id.
  reviewed_by: the contacts administrator
  removed_by: nobody; the trail keeps every entry
  atomic_with:
    - register contact
    - view contact
    - list contacts
    - change contact email
    - confirm contact email
    - forget contact
    - verify person
    - complete registration
    - fail notice
    - mark notice uncertain
    - retry notice
    - confirm non-delivery
    - give address
    - accept KYC
    - reject KYC
    - give pseudonym
    - request wallet notice
    - complete wallet notice
    - vouch for shopper
    - ask web_wallet to forget
    - ask web_shop to forget
    - settle forget request
    - mark forget request overdue
    - list forget requests
  platform_records: the requests that the platform refuses before web_contacts runs. The platform keeps them under its own evidence rules.
```

### C-6 · outside · Which outside system does an operation reach, and what does it ask there?
`many` · seeds `DBCS`, `DBCC` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `operation`; `reaches`, an outside system the platform offers, such as a mail server; `asks`, what the operation asks of it, one of list, open, mark or send; `answers`, each answer the system gives and the operation outcome it ends with; `gives`, each output of the answer, with its `type` and what it `means`
```yaml
[]
```

## M. Asked by the machine

### C-7 · serves · Which requests does the domain serve for other members?
`many` · seeds `DBSC`, `DPCN` · traces `2g` §7.3
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
- service: address
  takes:
    reference:
      type: text
  replies:
    address given:
      gives:
        current email:
          type: text
    refused, notice not pending:
      gives: {}
    refused:
      gives: {}
  delivery: interactive
  reply_within: 30
  rule: web_contacts gives a pending contact's current email to the run that asked, and nothing keeps it
  reason: web_mail_client sends the notice, and needs the address only while it sends
- service: registration
  takes:
    current email:
      type: text
  replies:
    person verified:
      gives:
        registered:
          type: yes_no
    refused:
      gives: {}
  delivery: interactive
  reply_within: 30
  rule: web_contacts says only whether a registered contact has this current email
  reason: every other member serves only a registered person, and learns nothing more about them
- service: pseudonym
  takes:
    name:
      type: text
  replies:
    pseudonym given:
      gives:
        reference:
          type: text
    refused:
      gives: {}
  delivery: interactive
  reply_within: 30
  rule: web_contacts gives web_wallet only web_wallet's own reference for a person at KYC accepted, and nothing else
  reason: web_wallet serves a signed-in person only under its own reference for them
- service: shopper
  takes:
    name:
      type: text
  replies:
    shopper vouched for:
      gives:
        reference:
          type: text
    refused:
      gives: {}
  delivery: interactive
  reply_within: 30
  rule: web_contacts gives web_shop only web_shop's own reference for a wallet holder, and nothing else
  reason: a person needs a wallet to shop, and web_shop never learns who they are
```

### M-1 · binding · Where does a capability run, or keep its state?
`many` · seeds `DERB` · traces `3d`
fields: `capability`, `place`. Answer only when the machine asks. `[]` means it has not asked.
```yaml
[]
```

## T. Terms

### T-1 · terms · What does each term the domain uses mean?
`many` · seeds the names in every kind · traces `industry`
fields: `term`, `means`. The worker adds a term when the designer first uses it, and the designer confirms its meaning.
```yaml
- term: contact
  means: The record of one registered person. As an input, its contact id
- term: first name
  means: The person's first name, as typed
- term: middle name
  means: The person's middle name, as typed, or nothing
- term: last name
  means: The person's last name, as typed, or nothing
- term: current email
  means: Where the service writes to the person, in lower case. It may change
- term: waiting email
  means: A new email address that a person asked for and has not proved yet, in lower case
- term: registration email
  means: The email address the person registered with, in lower case: the contact's key. It never changes
- term: web wallet
  means: Yes when the person wants a wallet, otherwise No. The service keeps it as a yes or no value
- term: stage
  means: Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or forgotten
- term: forget
  means: Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them
- term: KYC
  means: The check of a person's identity before a wallet opens
- term: wallet address
  means: The pseudonymous account web_wallet knows a person by. Not the contact id
- term: verify
  means: Answer another member whether a caller is registered. Not to be confused with view
- term: notice
  means: The email web_mail_client sends a person who registers. Not the wallet email
- term: reference
  means: web_contacts' own reference for a contact, which it gives one member alone. Not the contact id
- term: KYC grounds
  means: A short note of what the KYC review checked. Not the KYC evidence, which stays outside the service
- term: pseudonym
  means: The reference web_contacts gives one member for a signed-in person. Not a sign-in name
- term: wallet holder
  means: A contact whose wallets web_wallet opened, and whom the wallet notice reached. Not a User_ID
- term: forget request
  means: web_contacts' record of asking one member to forget one person
- term: member
  means: a domain of the web federation; a forget request names the one it asks
```

## X. Open and parked

### X-1 · open · Which questions wait on someone?
`many` · seeds nothing, and refuses what it blocks · traces `industry`
fields: `asks`, `waits_on`, `blocks`, `undecided`. `undecided` lists the options still undecided when a `many` answer chooses only some of them
```yaml
[]
```

### X-2 · parked · What did the designer say that belongs to a later question?
`many` · seeds nothing · traces `industry`
fields: `said`, the designer's own words; `for`, the question it waits for. The worker tells the designer when it parks an item, and brings it back when that question comes up.
```yaml
[]
```

### X-3 · unplaced · What did the designer say that no question can hold?
`many` · seeds nothing, and keeps the ledger incomplete · traces `industry`
fields: `said`, the designer's own words; `nearest`, the closest question; `why`, why it fits none. The template steward resolves each item: it moves to an existing question, the template changes to ask it, or the designer closes it with a reason.
```yaml
[]
```
