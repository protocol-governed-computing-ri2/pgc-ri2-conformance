# CR_0_FULL_DOMAIN_LEDGER_WEB_CONTACTS

identity: `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 0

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
statement: A new person registers with a required first name, an optional middle and last name, a required current email, and a web wallet choice: Yes or No, No when left out. The service adds the registration email: a copy of the current email that never changes. The service refuses a person already in the contacts database, and sends a link to log in. A new person who wants no wallet needs no identity check (KYC): the service saves them, and web_mail sends “Thank you for registering.” A new person who wants a wallet must pass KYC before the wallet opens. The service keeps every contact in one database that people can read, keyed by the registration email. No other web_* domain serves a person who is not in it.
leaves_out:
  - Sending the thank-you, which slice 2's web_mail does.
  - KYC review, which slice 2 adds.
  - Login and its link, which slice 2 adds.
  - Opening a wallet, which slice 2's web_wallet does.
  - The other members' check of each caller, which slice 2 adds to each member.
  - Real sign-in security.
clarified:
  - asked: May the worker add a one-paragraph summary of the requirements?
    answered_in:
      - purpose.summary
  - asked: What may a person do, and never do? Who else takes part?
    answered_in:
      - actor.person
      - actor.contacts_administrator
      - actor.member_domain
  - asked: How does the service know who asks?
    answered_in:
      - actor.person
  - asked: Do web_mail or the KYC reviewer call web_contacts?
    answered_in:
      - scope.later
  - asked: Which fields does registration take, and when is each valid? What may a name hold?
    answered_in:
      - register_contact/input.start
      - register_contact/first_name
      - register_contact/middle_name
      - register_contact/last_name
      - register_contact/current_email
      - register_contact/web_wallet
      - register_contact/input.prepare
      - policy.email_prepared
  - asked: Which statuses can registration end in, and which comes first?
    answered_in:
      - policy.check_order
      - register_contact/rule.permission
      - register_contact/rule.required_entries
      - register_contact/rule.valid_names
      - register_contact/rule.valid_email
      - register_contact/rule.already_registered
      - register_contact/end.registered
      - register_contact/end.registered_with_wallet
  - asked: A refusal announces no event. How does a duplicate get its login link?
    answered_in:
      - register_contact/rule.already_registered
  - asked: Which upkeep operations exist, and may any other field change?
    answered_in:
      - policy.upkeep_refusal
      - view_contact/step.show
      - list_contacts/step.list
      - change_contact_email/step.replace
      - forget_contact/step.delete
      - policy.no_other_change
  - asked: How does another member check that a caller is registered, and what does it learn?
    answered_in:
      - verify_person/step.answer
  - asked: When are two registrations the same person, and what of the same request twice or after forgetting?
    answered_in:
      - policy.email_taken
      - policy.email_key
      - policy.forget_frees
      - policy.email_as_written
      - policy.retries
  - asked: Which fields does the contact hold, now and for every later slice?
    answered_in:
      - policy.one_record
      - record.contact.contact_id
      - record.contact.first_name
      - record.contact.middle_name
      - record.contact.last_name
      - record.contact.current_email
      - record.contact.registration_email
      - record.contact.web_wallet
      - record.contact.stage
      - record.contact.kyc_grounds
      - record.contact.wallet_address
  - asked: Where do people inspect the contacts database, and is it the store?
    answered_in:
      - privacy.contacts_file
  - asked: How does web_wallet know a person without knowing who they are?
    answered_in:
      - record.contact.wallet_address
      - privacy.no_personal_details
  - asked: What stays private, and what does the activity trail hold?
    answered_in:
      - privacy.no_personal_details
      - privacy.activity_trail
      - policy.forget_frees
  - asked: Which events does the domain announce, and who picks them up?
    answered_in:
      - scope.later
      - scope.thank_you_notice
      - scope.kyc_review
      - scope.login
      - scope.open_wallet
      - scope.verify_callers
  - asked: Which cast do the examples use, and how does an example show a mistake?
    answered_in:
      - testing.cast
```

### P-3 · interface · How does the end user interact with the domain?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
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
    - Registration is not available.
    - Thank you for registering.
    - This email address is already registered. Please log in.
- through: a web page
  enters:
    contact: the contact id
  sees: the contact's names, email addresses, web wallet choice and stage
  updates: nothing
  messages:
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
    current email: the new current email address
  sees: one status
  updates: the current email
  messages:
    - Please check your current email.
    - Not authorized.
    - This email address is already registered.
- through: a web page
  enters:
    contact: the contact id
  sees: one status
  updates: deletes the contact
  messages:
    - Not authorized.
    - The contact is deleted.
- through: a call from another member domain
  enters:
    current email: the caller's email address
  sees: registered, or not registered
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
concern:
  of: platform::PPAU_DOMAINS
```

### B-3 · depends_on · Which other domains does it read, through what they declare?
`many` · seeds the domain profile · traces `6c` §7, DP-8
fields: `domain`, `surface`
```yaml
[]
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: person
  identified_by: the name the platform gives the caller, which names their current email address. In slice 1 a test identity names it, and the service takes it on trust.
- actor: contacts administrator
  identified_by: the name contacts administrator, which the service takes on trust. The service reads that authorization and never grants it.
- actor: member domain
  identified_by: the name member domain, which the platform gives a call from another member of the federation, such as web_fun. Slice 2's federation names its members.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: register contact
  actors:
    - person
  when: actor.name != '' && actor.name != 'contacts administrator' && actor.name != 'member domain'
  refuses_with: Registration is not available.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: any person may register. A request with no name, or from a staff or member role, gets status S0 (actor.contacts_administrator, actor.member_domain)
- operation: view contact
  actors:
    - person
    - contacts administrator
  when: actor.name != ''
  guard: actor.name == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads the contact
  reason: a person sees only their own contact; the administrator sees any
- operation: list contacts
  actors:
    - contacts administrator
  when: actor.name == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: only the administrator sees every contact
- operation: change contact email
  actors:
    - person
  when: actor.name != '' && actor.name != 'contacts administrator' && actor.name != 'member domain'
  guard: contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the person changes their own current email; staff and member roles never do (actor.contacts_administrator, actor.member_domain)
- operation: forget contact
  actors:
    - person
    - contacts administrator
  when: actor.name != ''
  guard: actor.name == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: a person asks to be forgotten; the administrator may forget any contact
- operation: verify person
  actors:
    - member domain
  when: actor.name == 'member domain'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_contacts is the single source of people. Every other member serves only a registered person
```

### B-6 · public_operation · Which operations are offered from outside?
`many` · seeds `DBTI`, `DBTE` · traces `6c` §5 (its boundary exposure), `5a`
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
    refused, email already registered: This email address is already registered. Please log in.
  adds:
    contact registered:
      when: web_wallet == true
      words: We will send another email after a wallet is set up.
- operation: view contact
  public_name: contacts.view
  result_classes:
    contact viewed: accepted
    refused: refused
- operation: list contacts
  public_name: contacts.list
  result_classes:
    contacts listed: accepted
    refused: refused
- operation: change contact email
  public_name: contacts.change_email
  result_classes:
    contact email changed: accepted
    refused, email already registered: refused
    refused: refused
  says:
    refused, email already registered: This email address is already registered.
- operation: forget contact
  public_name: contacts.forget
  result_classes:
    contact forgotten: accepted
    refused: refused
  says:
    contact forgotten: The contact is deleted.
- operation: verify person
  public_name: contacts.verify
  result_classes:
    person verified: accepted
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
`many` · seeds the domain profile · traces `2b` §10, `6c` §7, design 2a §7.2
fields: `federation`, the federation's name; `reason`, why the domain's authority lets it compose the domain. A federation's manifest may list the domain only when its sealed profile names that federation. `[]` means none may
```yaml
[]
```

## O. Operations

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
```yaml
- operation: register contact
  subdomain: contacts
  does: create
  thing: contact
  creates: a contact at registered, with the contact id the platform assigns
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
      to: registered
      copies:
        registration email: current email
  type: simple
- operation: view contact
  subdomain: contacts
  does: read
  thing: contact
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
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
      - registered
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
  may_change: the current email
  keeps: the contact id, the names, the registration email, the web wallet choice and the stage
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
    current email:
      type: text
      required: true
      means: the new current email address
  outcomes:
    - contact email changed
    - refused, email already registered
    - refused
  refuses:
    refused, email already registered: current email
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: current email
      from: registered
      to: registered
  type: simple
- operation: forget contact
  subdomain: contacts
  does: change
  thing: contact
  may_change: everything; forget deletes the contact
  keeps: nothing; the contact id is never given again
  inputs:
    contact:
      type: text
      required: true
      means: the contact id
  outcomes:
    - contact forgotten
    - refused
  finds:
    contact:
      missing: refused
      out_of_state: refused
  affects:
    contact:
      change: deleted
      from: registered
      to: deleted
      erases:
        - middle name
        - last name
        - current email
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
      means: the caller's email address, as the other member's platform names it
  outcomes:
    - person verified
    - refused
  filters:
    match:
      current email: current email
    same_when: ignoring case and repeated spaces
    states:
      - registered
    when_none_given: lists nothing
  visible: []
  at_most: 1
  answers: registered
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
  holds: current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$')
  refuses_with: Please check your current email.
  reason: one @, some text before it, and a domain with a dot after it (status S2)
- applies_to: change contact email
  holds: current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$')
  refuses_with: Please check your current email.
  reason: one @, some text before it, and a domain with a dot after it
```

### O-3 · table · Which named tables do the rules look up?
`many` · seeds `DPCN` · traces `6c` §5 (its governance)
fields: `table`, `columns`, `rows`
```yaml
[]
```

### O-4 · announces · Which events does each operation announce?
`many` · seeds `DBEV` · traces `3a` §8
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
  event: contact email changed
  carries:
    - contact
- operation: forget contact
  event: contact forgotten
  carries:
    - contact
- operation: verify person
  event: person verified
  carries: []
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: register contact
  caller: person
  given: no contacts
  request:
    first name: Bachi
    last name: Peachy
    current email: fakepeachy@gmail.com
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a contact at registered, with web wallet Yes and registration email fakepeachy@gmail.com, and a trail entry
  because: no contact uses the address; the event carries web wallet Yes, which slice 2's KYC review hears
- when: register contact
  caller: person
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
  given: no contacts
  request:
    first name: Bachi
    current email: centristuprising@gmail.com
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
    current email: " FakePeachy@Gmail.com "
  then: refused, email already registered
  shows:
    message: This email address is already registered. Please log in.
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
    message: Registration is not available.
  keeps: only a trail entry
  because: the authorization refuses a request with no name (S0)
- when: view contact
  caller: person
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
  then: contact viewed
  keeps: a trail entry
  because: the contact's current email is the caller's
- when: view contact
  caller: fakepeachy@gmail.com
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request:
    contact: @register_contact/case.wallet_left_out
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the guard refuses a contact whose current email is not the caller's
- when: view contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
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
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator lists contacts
- when: change contact email
  caller: person
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
    current email: fakepeachy+new@gmail.com
  then: contact email changed
  keeps: the contact with current email fakepeachy+new@gmail.com and registration email fakepeachy@gmail.com, and a trail entry
  because: no contact uses the new address
- when: change contact email
  caller: person
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request:
    contact: @register_contact/case.wants_wallet
    current email: gomer.adams@omnibachi.org
  then: refused, email already registered
  shows:
    message: This email address is already registered.
  keeps: only a trail entry
  because: Gomer's contact uses the address
- when: change contact email
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
    current email: fakepeachy@gmail
  then: refused
  shows:
    message: Please check your current email.
  keeps: only a trail entry
  because: the domain holds no dot
- when: change contact email
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
    current email: fakepeachy+new@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, whose current email changed as in change_contact_email/case.changes_email
  request:
    first name: Isha
    last name: Adams
    current email: fakepeachy@gmail.com
  then: refused, email already registered
  shows:
    message: This email address is already registered. Please log in.
  keeps: only a trail entry
  because: the address is Bachi Peachy's registration email, the contact's key
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may ask to be forgotten
- when: forget contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: @register_contact/case.wants_wallet
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.person_forgets
  request:
    first name: Bachi
    last name: Peachy
    current email: fakepeachy@gmail.com
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a new contact at registered, with a new contact id
  because: forgetting deleted the old contact, so its addresses are free
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wallet_left_out
  request:
    contact: @register_contact/case.wallet_left_out
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: the administrator may forget any contact
- when: verify person
  caller: member domain
  given: the contact of register_contact/case.wants_wallet
  request:
    current email: fakepeachy@gmail.com
  then: person verified
  keeps: a trail entry
  because: a registered contact has the address
- when: verify person
  caller: member domain
  given: no contacts
  request:
    current email: liam.adams@omnibachi.org
  then: person verified
  keeps: a trail entry
  because: the answer is not registered, and the member refuses Liam
- when: verify person
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet
  request:
    current email: fakepeachy@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a member domain verifies a person
- when: verify person
  caller: member domain
  given: the contact of register_contact/case.wants_wallet
  request:
    current email: "   "
  then: person verified
  keeps: a trail entry
  because: the answer is not registered; an empty address matches nobody
```

### O-6 · listens · Which operation does an event start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation the answer starts; one of `event`, `request` or `reply`, what starts it; `from`, the member whose event, request or reply it is; `outcome`, for a reply, the reply's outcome; `inputs`, one for each input of the operation the answer fills, each with `input` and one of `carried`, `field`, `value` or `about`; `when`, for a join, the `carried` state or the record a reply is about, and the lifecycle states it must stand `in`; `holds` in CEL over `event`, the values the event carries, when the domain acts only on some of them; `refuses_with`, with `holds`; `reason`, why the domain lets the answer start the operation. An `event` is an O-4 event another operation announces, or with `from` an event another member of a federation publishes: each input then names `carried`, one of the C-1 states the event carries, and `field`, one of the fields O-4 says the event carries with that state, or none for the state's identifier, or `value`, a fixed text in place of `carried`. A `request` names a C-7 service the domain serves, with `from`, the member whose requests start the operation: each input then names `field`, one of the fields the service takes, or `value`, a fixed text. A `reply` names the C-7 service of the member `from` that the domain asked, with `outcome`, the reply's outcome: each input then names `about`, which takes the record the request was about, or `field`, one of the fields the reply gives; and `when` names only `in`, the lifecycle states that record must stand in. The event, request or reply grants no authority: the answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
```yaml
[]
```

### O-7 · waits · Which operation does time start?
`many` · seeds `DPCN`, `DBTI` · traces `3a` §8
fields: `operation`, the O-1 operation time starts, which changes an existing record of the C-1 state `record`; `record`; `state`, a lifecycle state of the record that is not final; `after`, a whole number of seconds the record may stand in the state; `reason`, why the domain lets time start the operation. The run takes only the record that waited. The answer is the domain's standing policy, and the machine writes it as a row of the domain constitution
```yaml
[]
```

## C. Capabilities

### C-1 · state · What does the domain remember?
`many` · seeds `DPOT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `held_in`, the lifecycle states in which a record holds its unique value, when a state such as cancelled frees it, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, and `normalize`, `lower case trimmed` for a value the platform stores and compares in that form; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: contact
  lifecycle:
    states:
      - registered
      - deleted
    initial:
      - registered
    final:
      - deleted
    transitions:
      - to: registered
        by: register contact
      - from: registered
        to: registered
        by: change contact email
      - from: registered
        to: deleted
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
      required: true
    middle name:
      type: text
      role: attribute
      required: false
    last name:
      type: text
      role: attribute
      required: false
    current email:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: This email address is already registered.
      normalize: lower case trimmed
    registration email:
      type: text
      role: attribute
      required: false
      unique_within: the service
      refuses_with: This email address is already registered.
      normalize: lower case trimmed
    web wallet:
      type: yes_no
      role: attribute
      required: true
    KYC grounds:
      type: text
      role: attribute
      required: false
    wallet address:
      type: text
      role: attribute
      required: false
    stage:
      type: text
      role: lifecycle
      required: true
  written_by:
    - register contact
    - change contact email
    - forget contact
```

### C-2 · computation · Which values does the domain work out?
`many` · seeds `DBCT` · traces `6c` §5 (its capabilities), `3d`
fields: `value`, `types`, each value's type; `by`, `from`, `reads_only`, `budget`, `outcomes`
```yaml
[]
```

### C-3 · effect · What does the domain write out that it never reads back?
`many` · seeds `DBCS` · traces `6c` §6 (its effects are enumerable), CP-8
fields: `effect`, `by`, `after`, `writes`, each field with its `type` and what it `means`; `reads`, `mode`, `removed_by`, `when_it_fails`
```yaml
[]
```

### C-4 · link · How does one thing the domain remembers link to another?
`many` · seeds `DPLT` · traces `6c` §5 (its stores), `3a` §6.2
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
    - forget contact
    - verify person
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
`many` · seeds `DBSC`, `DPCN` · traces `2a` §7.4
fields: `service`, a word, named once in the domain; `takes`, each field a request holds, with its `type`; a field named `reference` holds the caller's own reference for the record its request is about; `replies`, each reply outcome, with the fields it `gives`, each with its `type`; `delivery`, `queued`, delivered at least once, retried and then parked, or `interactive`, which keeps its caller waiting; `reply_within`, a whole number of seconds a caller waits for a reply; `rule`, one sentence for the delivery class's rule, which the machine writes as a row of the domain constitution; `reason`, why the domain serves the request. An O-6 answer names which operation each request starts
```yaml
[]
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
- term: registration email
  means: The email address the person registered with, in lower case: the contact's key. It never changes
- term: web wallet
  means: Yes when the person wants a wallet, otherwise No. The service keeps it as a yes or no value
- term: stage
  means: Where a contact stands: registered or deleted
- term: forget
  means: Delete a contact for good, which frees its addresses
- term: KYC
  means: The check of a person's identity before a wallet opens
- term: wallet address
  means: The pseudonymous account web_wallet knows a person by. Not the contact id
- term: verify
  means: Answer another member whether a caller is registered. Not to be confused with view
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
