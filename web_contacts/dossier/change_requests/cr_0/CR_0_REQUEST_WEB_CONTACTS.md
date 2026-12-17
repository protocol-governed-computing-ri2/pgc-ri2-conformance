# CR_0 Problem Statement · `web_contacts`

> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_0`: the domain, its contact record, registration, the contact's upkeep, and the check every other member makes | `DBWF_REGISTER_CONTACT`, `DBWF_VIEW_CONTACT`, `DBWF_LIST_CONTACTS`, `DBWF_CHANGE_CONTACT_EMAIL`, `DBWF_FORGET_CONTACT`, `DBWF_VERIFY_PERSON` | The worker, as the owner's proxy | Owner |

---

## Q1 · What is the domain name?

`Q1.1` `web_contacts`

```yaml
DN-1:
  kind: domain
  title: "What is the domain, and is it new?"
  from: [Q1.1]
  feeds: [P-1]
  label: decision
  since: CR_0
  value:
    change: new
    name: web_contacts

DN-3:
  kind: owner
  title: "Who decides this domain?"
  from: [header]
  feeds: [B-1]
  label: decision
  since: CR_0
  value:
    owner: the web_contacts domain owner
```

## Q2 · What is the domain for?

`Q2.1` The requirements, in summary.

1. `Q2.2` A new person registers with these entries:
   - `Q2.3` first name: required. Letters, digits and other characters are fine;
   - `Q2.4` middle name: optional, empty when left out;
   - `Q2.5` last name: optional, empty when left out;
   - `Q2.6` current email: required, the address the person writes from;
   - `Q2.7` web wallet: optional, Yes or No, No when left out.
2. `Q2.8` The service adds the registration email: a copy of the current email that never changes.
3. `Q2.9` Registration ends in one of three ways:
   - `Q2.10` The person is already in the contacts database. The service refuses the registration,
     and sends a link to log in.
   - `Q2.11` The person is new and wants no wallet. The person needs no identity check (KYC). The
     service saves them, and web_mail sends "Thank you for registering."
   - `Q2.12` The person is new and wants a wallet. The person must pass KYC before the wallet opens.
4. `Q2.13` CR_0 records each later step as an event now, and slice 2's members act on it later.
5. `Q2.14` CR_0 holds registration and the upkeep of a contact, so its workflows use every record
   state workflow.
6. `Q2.15` The owner defines every field the domain needs up front, to keep later CRs small.
7. `Q2.16` The service keeps every contact in one database that people can read. Its key, the
   registration email, is unique and never changes. Mail providers give each address to one
   mailbox, and the service relies on that.
8. `Q2.17` No other web_* domain serves a person who is not in the contacts database. web_contacts
   is its own domain: the single source of people, and the way into every other service. For
   example, a person plays no web_fun game until they register.
9. `Q2.18` The conformance suite draws its people from one reusable cast: Bachi Peachy, Bhash Ganti,
   Bachi, Gomer Adams, Isha Adams and Liam Adams.

`Q2.19` **In short.** web_contacts keeps one contact for each person who registers. A person gives
their names, their current email address and whether they want a wallet. The service refuses a
person already registered. It saves a new contact and announces it. web_mail then thanks the person,
and KYC review starts for a person who wants a wallet. Every other member asks web_contacts whether a
caller is registered before it serves them.

`Q2.20` In CR_0 the platform's domain authority governs web_contacts. web_contacts reads no other
domain, and no federation includes it yet. Slice 2 brings the conformance federation.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q2.11, Q2.12, Q2.13, Q2.14, Q2.15, Q2.16, Q2.17, Q2.18, Q2.19, Q9.1, Q11.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      A new person registers with a required first name, an optional middle and last name, a
      required current email, and a web wallet choice: Yes or No, No when left out. The service
      adds the registration email: a copy of the current email that never changes. The service
      refuses a person already in the contacts database, and sends a link to log in. A new person who wants no wallet needs no identity check (KYC): the service saves
      them, and web_mail sends “Thank you for registering.” A new person who wants a wallet must
      pass KYC before the wallet opens. The service keeps every contact in one database that people
      can read, keyed by the registration email. No other web_* domain serves a person who is not
      in it.
    leaves_out:
      - Sending the thank-you, which slice 2's web_mail does.
      - KYC review, which slice 2 adds.
      - Login and its link, which slice 2 adds.
      - Opening a wallet, which slice 2's web_wallet does.
      - The other members' check of each caller, which slice 2 adds to each member.
      - Real sign-in security.
    clarified:
      - {asked: "May the worker add a one-paragraph summary of the requirements?", answered_in: [Q2.19]}
      - {asked: "What may a person do, and never do? Who else takes part?", answered_in: [Q3.1, Q3.2, Q3.3]}
      - {asked: "How does the service know who asks?", answered_in: [Q3.4]}
      - {asked: "Do web_mail or the KYC reviewer call web_contacts?", answered_in: [Q3.5]}
      - {asked: "Which fields does registration take, and when is each valid? What may a name hold?", answered_in: [Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8]}
      - {asked: "Which statuses can registration end in, and which comes first?", answered_in: [Q4.11, Q4.12, Q4.13, Q4.14, Q4.15, Q4.16, Q4.28]}
      - {asked: "A refusal announces no event. How does a duplicate get its login link?", answered_in: [Q4.17]}
      - {asked: "Which upkeep operations exist, and may any other field change?", answered_in: [Q4.18, Q4.19, Q4.20, Q4.21, Q4.22, Q4.24, Q4.25]}
      - {asked: "How does another member check that a caller is registered, and what does it learn?", answered_in: [Q4.23]}
      - {asked: "When are two registrations the same person, and what of the same request twice or after forgetting?", answered_in: [Q5.1, Q5.2, Q5.3, Q5.4, Q5.5]}
      - {asked: "Which fields does the contact hold, now and for every later slice?", answered_in: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11]}
      - {asked: "Where do people inspect the contacts database, and is it the store?", answered_in: [Q6.12]}
      - {asked: "How does web_wallet know a person without knowing who they are?", answered_in: [Q6.11, Q6.14]}
      - {asked: "What stays private, and what does the activity trail hold?", answered_in: [Q6.14, Q6.15, Q6.16]}
      - {asked: "Which events does the domain announce, and who picks them up?", answered_in: [Q7.1, Q7.2, Q7.3, Q7.4, Q7.5, Q7.6, Q7.7]}
      - {asked: "Which cast do the examples use, and how does an example show a mistake?", answered_in: [Q10.1, Q10.2]}

DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.20]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    concern:
      of: platform::PPAU_DOMAINS

DN-5:
  kind: depends_on
  title: "Which other domains does it read?"
  from: [Q2.20]
  feeds: [B-3]
  label: decision
  since: CR_0
  value: []

DN-6:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.20]
  feeds: [B-8]
  label: decision
  since: CR_0
  value: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.19 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` A person | Registers; views their own contact; changes their current email; asks to be forgotten | See another person's contact; change their registration email |
| `Q3.2` The contacts administrator, one of the support staff. In the cast, Bhash Ganti | Lists contacts; views any contact; forgets any contact | Register a person; change a person's names or email addresses |
| `Q3.3` Another member domain, such as web_fun | Asks whether a caller is registered, before it serves them | See a contact's names or email addresses |

`Q3.4` The person types their current email at registration. In slice 1 the service trusts it, and
slice 2's login proves that the person owns it. After registration the service knows a person by the
name the platform gives the caller: their current email.

`Q3.5` web_mail and the KYC reviewer join in slice 2, and hear web_contacts' events. Each member,
web_mail included, asks web_contacts whether a caller is registered (Q4.23).

```yaml
AC-1:
  kind: actor
  title: "A person"
  from: [Q3.1, Q3.4, Q8.13]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: person
    sample_name: fakepeachy@gmail.com
    identified_by: >-
      the name the platform gives the caller, which names their current email address. In slice 1
      a test identity names it, and the service takes it on trust.

AC-2:
  kind: actor
  title: "The contacts administrator"
  from: [Q3.2, Q8.14]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: contacts administrator
    sample_name: contacts administrator
    identified_by: >-
      the name contacts administrator, which the service takes on trust. The service reads that
      authorization and never grants it.

AC-3:
  kind: actor
  title: "Another member domain"
  from: [Q3.3, Q8.15]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: member domain
    sample_name: member domain
    identified_by: >-
      the name member domain, which the platform gives a call from another member of the
      federation, such as web_fun. Slice 2's federation names its members.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | What may a person do, and never do? Who else takes part? | Q3.1, Q3.2, Q3.3 |
| C3.2 | How does the service know who asks? | Q3.4 |
| C3.3 | Do web_mail or the KYC reviewer call web_contacts? | Q3.5 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Register.** A person who is not yet registered chooses Register.
2. `Q4.2` The service asks for the fields below, and checks each one.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.3` First name | Yes | Refused, with status S1 | It is not empty once the spaces at either end go. It has at most the longest name (Q4.27). It holds any letters, digits and punctuation except `<`, `>` and `@`. "Mary Ann", "O'Brien", "José" and "李" are valid |
   | `Q4.4` Middle name | No | The service keeps "" | As for the first name |
   | `Q4.5` Last name | No | The service keeps "" | As for the first name |
   | `Q4.6` Current email | Yes | Refused, with status S1 | It has one `@` with text before it, and after it a domain that holds a dot with text on both sides. It has no space inside it |
   | `Q4.7` Web wallet | No | The service keeps No | It is Yes or No. The service refuses any other entry before it checks anything else |

3. `Q4.8` The service keeps each name as typed, and writes each email address in lower case. It
   ignores the spaces at either end, and letter case, when it compares entries. An entry of spaces
   only counts as left out.
4. `Q4.9` The service checks whether the email address is already registered (Q5.1). If it is, the
   service refuses with status S3.
5. `Q4.10` Otherwise the service saves the contact at the stage registered. It copies the current
   email into the registration email, the contact's key. It announces `DBEV_CONTACT_REGISTERED`
   with the web wallet choice. Slice 2's KYC review starts from it for a person who wants a wallet.
6. `Q4.11` The service shows one status. When more than one applies, it shows the first in the order
   S0 to S5.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.12` S0 | The service cannot tell who is asking, or a staff or member role asks | "Registration is not available." |
   | `Q4.13` S1 | The first name or the current email is missing | "Please enter your first name and current email." |
   | `Q4.14` S2 | A field is not valid | "Please check your name." or "Please check your current email." |
   | `Q4.15` S3 | The email address is already registered | "This email address is already registered. Please log in." |
   | `Q4.16` S4 | Registration succeeds, and the person wants no wallet | "Thank you for registering." |
   | `Q4.28` S5 | Registration succeeds, and the person wants a wallet | "Thank you for registering. We will send another email after a wallet is set up." |

7. `Q4.17` The refusal S3 sends nothing. The person then starts login, which slice 2 adds, and login
   sends the link that Q2.10 asks for.
8. `Q4.18` **Upkeep.** Each upkeep operation names a contact by its contact id.

   | Operation | Who | What happens | Refused when, and what the caller is told |
   | --- | --- | --- | --- |
   | `Q4.19` View | A person, for their own contact; the administrator, for any | The service shows the contact's names, email addresses, web wallet choice and stage. It never shows the KYC grounds or the wallet address. It announces `DBEV_CONTACT_VIEWED` | See Q4.24 |
   | `Q4.20` List | The administrator | The service shows the contacts at the stage the administrator gives, or every contact when they give none: at most 100, in the order they registered, each with the fields a view shows. It announces `DBEV_CONTACTS_LISTED` | See Q4.24 |
   | `Q4.21` Change email | A person, for their own contact | The service replaces the current email with the new one, and keeps the registration email and the stage. It announces `DBEV_CONTACT_EMAIL_CHANGED`. The person is then known by the new address | The new address is not valid: "Please check your current email." It is already registered (Q5.1): "This email address is already registered." |
   | `Q4.22` Forget | A person, for their own contact; the administrator, for any | The service deletes the contact, so its registration email is free again. It announces `DBEV_CONTACT_FORGOTTEN` | See Q4.24 |
   | `Q4.23` Verify | Another member domain | The service answers yes or no, and nothing else: yes when a registered contact has this current email. A missing, blank or unknown address, or a forgotten contact's, answers no. It announces `DBEV_PERSON_VERIFIED` | See Q4.24 |

9. `Q4.24` The service refuses an upkeep caller who may not perform the operation, or who names a
   contact that does not exist or is not theirs, with "Not authorized." The caller cannot tell these
   apart.
10. `Q4.25` CR_0 lets no other field change. A later change may let the names or the web wallet
    choice change.

`Q4.26` **Values.** The business may change these values without changing the rules above.

| Value | Current setting |
| --- | --- |
| `Q4.27` Longest name | 100 characters, for each of the first, middle and last names |

```yaml
WF-1:
  kind: workflow
  title: "Register a contact"
  from: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q4.28, Q8.1, Q8.7, Q8.16]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: register contact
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
    outcomes: [contact registered, "refused, email already registered", refused]
    refuses:
      refused, email already registered: current email
    affects:
      contact: {change: created, to: registered, copies: {registration email: current email}}
    authorization:
      actors: [person]
      when: "actor.name != '' && actor.name != 'contacts administrator' && actor.name != 'member domain'"
      refuses_with: Registration is not available.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: any person may register. A request with no name, or from a staff or member role, gets status S0 (Q3.2, Q3.3)
    public:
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
          when: "web_wallet == true"
          words: We will send another email after a wallet is set up.
    interface:
      through: a web page
      enters:
        contact: a first name, a middle name, a last name, a current email, and the web wallet choice
      sees: one status
      updates: registers a contact
    type: simple
    trigger: {intent: register contact}
    announces: [EV-1]
    statuses:
      S0: the authorization
      S1: RU-1
      S2: [RU-2, RU-3]
      S3: refused, email already registered
      S4: contact registered
      S5: contact registered, with web wallet Yes
    saved_together: [contact, the activity trail entry]
    sisters: []

RU-1:
  kind: rule
  title: "The first name and the current email are required"
  from: [Q4.3, Q4.6, Q4.8, Q4.13]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: register contact
    holds: "first_name.matches('[^ ]') && current_email.matches('[^ ]')"
    refuses_with: Please enter your first name and current email.
    reason: a contact needs a name and an address that reaches the person (status S1)

RU-2:
  kind: rule
  title: "The names are valid"
  from: [Q4.3, Q4.4, Q4.5, Q4.14, Q4.27]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: register contact
    holds: "size(first_name) <= 100 && size(middle_name) <= 100 && size(last_name) <= 100 && !first_name.matches('[<>@]') && !middle_name.matches('[<>@]') && !last_name.matches('[<>@]')"
    refuses_with: Please check your name.
    reason: a name has at most 100 characters, and holds no <, > or @ (status S2, VL-1)

RU-3:
  kind: rule
  title: "The current email is valid"
  from: [Q4.6, Q4.14]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: register contact
    holds: "current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$')"
    refuses_with: Please check your current email.
    reason: one @, some text before it, and a domain with a dot after it (status S2)


WF-2:
  kind: workflow
  title: "View a contact"
  from: [Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.17]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: view contact
    subdomain: contacts
    does: read
    thing: contact
    inputs:
      contact:
        type: text
        required: true
        means: the contact id
    outcomes: [contact viewed, refused]
    finds:
      contact: {missing: refused}
    visible: [first name, middle name, last name, current email, registration email, web wallet, stage]
    authorization:
      actors: [person, contacts administrator]
      when: "actor.name != ''"
      guard: "actor.name == 'contacts administrator' || contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads the contact
      reason: a person sees only their own contact; the administrator sees any
    public:
      public_name: contacts.view
      result_classes:
        contact viewed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: the contact's names, email addresses, web wallet choice and stage
      updates: nothing
    type: simple
    trigger: {intent: view contact}
    announces: [EV-2]
    saved_together: [the activity trail entry]
    sisters: []

WF-3:
  kind: workflow
  title: "List the contacts"
  from: [Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.18]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: list contacts
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      stage:
        type: text
        required: false
        when_empty: ""
        means: the stage to list, or nothing for every contact
    outcomes: [contacts listed, refused]
    filters:
      match: {stage: stage}
      same_when: exactly
      states: [registered]
      when_none_given: lists every record
    visible: [first name, middle name, last name, current email, registration email, web wallet, stage]
    at_most: 100
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: only the administrator sees every contact
    public:
      public_name: contacts.list
      result_classes:
        contacts listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        stage: a stage, or nothing for every contact
      sees: the contacts, each with its id, names, email addresses, web wallet choice and stage
      updates: nothing
    type: simple
    trigger: {intent: list contacts}
    announces: [EV-3]
    saved_together: [the activity trail entry]
    sisters: []

WF-4:
  kind: workflow
  title: "Change a contact's current email"
  from: [Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.19]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: change contact email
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
    outcomes: [contact email changed, "refused, email already registered", refused]
    refuses:
      refused, email already registered: current email
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: current email, from: registered, to: registered}
    authorization:
      actors: [person]
      when: "actor.name != '' && actor.name != 'contacts administrator' && actor.name != 'member domain'"
      guard: "contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the person changes their own current email; staff and member roles never do (Q3.2, Q3.3)
    public:
      public_name: contacts.change_email
      result_classes:
        contact email changed: accepted
        refused, email already registered: refused
        refused: refused
      says:
        refused, email already registered: This email address is already registered.
    interface:
      through: a web page
      enters:
        current email: the new current email address
      sees: one status
      updates: the current email
    type: simple
    trigger: {intent: change contact email}
    announces: [EV-4]
    saved_together: [contact, the activity trail entry]
    sisters: []

RU-5:
  kind: rule
  title: "The new current email is valid"
  from: [Q4.21]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: change contact email
    holds: "current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$')"
    refuses_with: Please check your current email.
    reason: one @, some text before it, and a domain with a dot after it

WF-5:
  kind: workflow
  title: "Forget a contact"
  from: [Q4.18, Q4.22, Q4.24, Q6.16, Q8.5, Q8.11, Q8.20]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: forget contact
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
    outcomes: [contact forgotten, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact:
        change: deleted
        from: registered
        to: deleted
        erases: [middle name, last name, current email, registration email, KYC grounds, wallet address]
    authorization:
      actors: [person, contacts administrator]
      when: "actor.name != ''"
      guard: "actor.name == 'contacts administrator' || contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: a person asks to be forgotten; the administrator may forget any contact
    public:
      public_name: contacts.forget
      result_classes:
        contact forgotten: accepted
        refused: refused
      says:
        contact forgotten: The contact is deleted.
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: deletes the contact
    type: simple
    trigger: {intent: forget contact}
    announces: [EV-5]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Verify a person for another member"
  from: [Q2.17, Q3.3, Q4.23, Q4.24, Q8.6, Q8.12, Q8.21]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: verify person
    subdomain: contacts
    does: query
    thing: contact
    inputs:
      current email:
        type: text
        required: true
        means: the caller's email address, as the other member's platform names it
    outcomes: [person verified, refused]
    filters:
      match: {current email: current email}
      same_when: ignoring case and repeated spaces
      states: [registered]
      when_none_given: lists nothing
    returns: whether a registered contact has this current email, and nothing else
    visible: []
    at_most: 1
    answers: registered
    authorization:
      actors: [member domain]
      when: "actor.name == 'member domain'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads any contact
      reason: web_contacts is the single source of people. Every other member serves only a registered person
    public:
      public_name: contacts.verify
      result_classes:
        person verified: accepted
        refused: refused
    interface:
      through: a call from another member domain
      enters:
        current email: the caller's email address
      sees: registered, or not registered
      updates: nothing
    type: simple
    trigger: {intent: verify person}
    announces: [EV-6]
    saved_together: [the activity trail entry]
    sisters: []

VL-1:
  kind: values
  title: "Settings"
  from: [Q4.26, Q4.27]
  feeds: []
  label: decision
  since: CR_0
  value:
    longest name: 100 characters, for each of the first, middle and last names
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | Which fields does registration take, and when is each valid? What may a name hold? | Q4.2 to Q4.8 |
| C4.2 | Which statuses can registration end in, and which comes first? | Q4.11 to Q4.16, Q4.28 |
| C4.3 | A refusal announces no event. How does a duplicate get its login link? | Q4.17 |
| C4.4 | Which upkeep operations exist, and may any other field change? | Q4.18 to Q4.22, Q4.24, Q4.25 |
| C4.5 | How does another member check that a caller is registered, and what does it learn? | Q4.23 |
| C4.6 | Which settings may the business change? | Q4.26, Q4.27 |

## Q5 · When are two the same?

`Q5.1` Two registrations are the same person when their email addresses match, ignoring letter case
and the spaces at either end. The service refuses an address that matches any contact's
registration email or current email.

`Q5.2` The registration email is the contact's key. It is unique, and it never changes.

`Q5.3` Forgetting deletes a contact, so its addresses are free again.

`Q5.4` The service compares email addresses as written. `fakepeachy+new@gmail.com` and
`fake.peachy@gmail.com` differ from `fakepeachy@gmail.com`, even where the mail provider delivers
them to one mailbox.

`Q5.5` A request may carry a request identity. When a request arrives again under the same identity,
the platform repeats the first outcome and message, and changes nothing. The repeat gives back the
contact id a registration gave, and never a personal field, even after the contact is forgotten.
The platform refuses the same identity with other input.

```yaml
RU-6:
  kind: rule
  title: "No two contacts share an email address"
  from: [Q5.1, Q5.2, Q5.3]
  feeds: []
  label: platform constraint
  since: CR_0
  value:
    kind: record
    holds: a new email address matches no contact's registration email and no contact's current email, ignoring letter case and the spaces at either end
    at: registration, and every change of a current email
    enforced_by: the contact's registration email and current email, each unique within the service (RC-1); the record state workflows refuse a second contact with either
    refuses_with: This email address is already registered.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | When are two registrations the same person? Which field is the key? | Q5.1, Q5.2, Q5.3 |
| C5.2 | Do plus tags and dots make a different address? | Q5.4 |
| C5.3 | What happens when the same request arrives twice, or after the contact is forgotten? | Q5.5 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **What it keeps.** The service keeps one record type, the contact, in one subdomain,
`contacts`. It starts with no contacts. Each contact holds:

| Item | Changes? |
| --- | --- |
| `Q6.2` Contact id. The platform assigns it at registration. It holds no personal detail, and events and the activity trail use it in place of an email address | Never. Nobody reuses it |
| `Q6.3` First name. Every contact has one | Forget deletes it, with the contact |
| `Q6.4` Middle name | Forget deletes it |
| `Q6.5` Last name | Forget deletes it |
| `Q6.6` Current email, in lower case. No two contacts share one (Q5.1) | Change email replaces it. Forget deletes it |
| `Q6.7` Registration email, in lower case: the contact's key (Q5.2) | Never. Forget deletes it |
| `Q6.8` Web wallet: Yes or No | Never in CR_0 |
| `Q6.9` Stage: registered or deleted. Slice 2 adds the KYC stages, KYC accepted and KYC rejected, with the workflows that reach them | Forget moves registered to deleted |
| `Q6.10` KYC grounds: why the reviewer accepted or rejected | Set once, by slice 2's KYC review. Forget deletes it |
| `Q6.11` Wallet address: the person's pseudonymous account, as on Ethereum. web_wallet knows the person only by it | Set once, by slice 2, when KYC accepts the person. Forget deletes it, so the wallet points to nobody |

`Q6.12` **The contacts database for people to read.** After each commit, the platform writes
`data/web_contacts/contacts.json`: every registered contact, keyed by registration email. People
read it. Nobody edits it. The record store stays the truth, and the state workflows alone change it.

`Q6.13` The contact holds no date of its own: the platform's record envelope keeps when the contact
was created and last changed. The contact holds no handle. The KYC member keeps a person's KYC
evidence, such as a date of birth or an identity document, in its own records.

`Q6.14` **What stays private.** Names and email addresses never appear in an event or the activity
trail. An event carries the contact id, and the web wallet choice when it has one. Slice 2's
web_mail reads the email address through web_contacts' declared read. Only web_contacts holds the
link between a contact and its wallet address. web_wallet never reads web_contacts.

`Q6.15` **Activity trail.** Each request, answered or refused, adds one entry: who asked, the
operation, the time, the request identity, the contact id when there is one, and the outcome.

`Q6.16` **How a record ends.** Forget deletes the contact. Its registration email and current email
are free again, and its contact id is never given again.

```yaml
SD-1:
  kind: subdomain
  title: "Contacts"
  from: [Q6.1]
  feeds: [B-7]
  label: decision
  since: CR_0
  value:
    subdomain: contacts
    purpose: who the registered people are, and how to reach them

RC-1:
  kind: record
  title: "The contact"
  from: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1, Q5.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    subdomain: contacts
    identity: an identifier the service assigns at registration; it never changes
    key: registration email
    reserves: [current email, registration email]
    fields:
      first name: {type: text, role: attribute, required: true}
      middle name: {type: text, role: attribute, required: false}
      last name: {type: text, role: attribute, required: false}
      current email: {type: text, role: attribute, required: false, unique_within: the service, refuses_with: This email address is already registered., normalize: lower case trimmed}
      registration email: {type: text, role: attribute, required: false, unique_within: the service, refuses_with: This email address is already registered., normalize: lower case trimmed}
      web wallet: {type: yes_no, role: attribute, required: true}
      KYC grounds: {type: text, role: attribute, required: false}
      wallet address: {type: text, role: attribute, required: false}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [register contact, change contact email, forget contact]

LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.9, Q4.22]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [registered, deleted]
      initial: [registered]
      final: [deleted]
      transitions:
        - {to: registered, by: register contact}
        - {from: registered, to: registered, by: change contact email}
        - {from: registered, to: deleted, by: forget contact}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.15]
  feeds: [C-5]
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: >-
        every request, admitted or refused. Each entry holds who asked, the operation, its position
        and time, the request identity, the contact id when there is one, and the outcome.
      leaves_out: every personal detail of DN-8. A person appears only by their contact id.
      reviewed_by: the contacts administrator
      removed_by: nobody; the trail keeps every entry
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.

DN-8:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q6.11, Q6.14, Q6.16]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: [first name, middle name, last name, current email, registration email]
    never_in: [the contact id, the wallet address, an announcement, the activity trail, a log]
    other_people_see: none of them
    other_members_see: whether a caller is registered, and nothing else
    staff_see: the contacts administrator sees every contact
    wallet_address: only web_contacts links a contact to its wallet address; web_wallet never reads web_contacts
    forgetting_a_person: deletes the contact; its addresses are free again, and its contact id is never given again

DN-9:
  kind: platform_support
  title: "What do support staff need from the platform?"
  from: [Q6.15]
  feeds: [P-4]
  label: accepted default
  since: CR_0
  value:
    - need: >-
        the platform's debug log: a line with a timestamp when each run starts, naming the public
        operation, and one when it ends, with its outcome and result class. The log holds no inputs,
        results or personal details, and web_contacts writes nothing of its own to it
      for: troubleshooting
      kept: as long as the platform's debug log keeps it

DN-10:
  kind: application_support
  title: "What does the domain keep for support staff?"
  from: [Q2.16, Q6.12, Q6.15]
  feeds: [P-5]
  label: decision
  since: CR_0
  value:
    - need: the contacts database for people to read
      keeps: >-
        data/web_contacts/contacts.json, every registered contact keyed by registration email, which
        the platform writes after each commit as a view of the record store
      reviewed_by: the contacts administrator
      removed_by: the platform rewrites it after each commit; forget drops the contact from it
    - need: the activity trail
      keeps: every request, answered or refused, with no personal details
      reviewed_by: the contacts administrator
      removed_by: nobody; the trail keeps every entry
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.17` Contact | The record of one registered person | A person's account in another domain |
| `Q6.18` Current email | Where the service writes to the person. It may change | Registration email |
| `Q6.19` Registration email | The email address the person registered with: the contact's key. It never changes | Current email |
| `Q6.20` Forget | Delete a contact for good, which frees its addresses | Erase some fields |
| `Q6.21` KYC | The check of a person's identity before a wallet opens | Registration |
| `Q6.22` Wallet address | The pseudonymous account web_wallet knows a person by | The contact id |
| `Q6.23` Verify | Answer another member whether a caller is registered | View |

```yaml
TM-1:
  kind: term
  title: "Contact"
  from: [Q6.17]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: contact, means: "The record of one registered person. As an input, its contact id"}

TM-2:
  kind: term
  title: "First name"
  from: [Q4.3]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: first name, means: "The person's first name, as typed"}

TM-3:
  kind: term
  title: "Middle name"
  from: [Q4.4]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: middle name, means: "The person's middle name, as typed, or nothing"}

TM-4:
  kind: term
  title: "Last name"
  from: [Q4.5]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: last name, means: "The person's last name, as typed, or nothing"}

TM-5:
  kind: term
  title: "Current email"
  from: [Q6.18]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: current email, means: "Where the service writes to the person, in lower case. It may change"}

TM-6:
  kind: term
  title: "Registration email"
  from: [Q6.19]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: registration email, means: "The email address the person registered with, in lower case: the contact's key. It never changes"}

TM-7:
  kind: term
  title: "Web wallet"
  from: [Q4.7]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: web wallet, means: "Yes when the person wants a wallet, otherwise No. The service keeps it as a yes or no value"}

TM-8:
  kind: term
  title: "Stage"
  from: [Q6.9]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: registered or deleted"}

TM-9:
  kind: term
  title: "Forget"
  from: [Q6.20]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: forget, means: "Delete a contact for good, which frees its addresses"}

TM-10:
  kind: term
  title: "KYC"
  from: [Q6.21]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: KYC, means: "The check of a person's identity before a wallet opens"}

TM-11:
  kind: term
  title: "Wallet address"
  from: [Q6.22]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: wallet address, means: "The pseudonymous account web_wallet knows a person by. Not the contact id"}

TM-12:
  kind: term
  title: "Verify"
  from: [Q6.23]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: verify, means: "Answer another member whether a caller is registered. Not to be confused with view"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which fields does the contact hold, now and for every later slice? | Q6.1 to Q6.11 |
| C6.2 | Where do people inspect the contacts database, and is it the store? | Q6.12 |
| C6.3 | How does web_wallet know a person without knowing who they are? | Q6.11, Q6.14 |
| C6.4 | Does the contact keep dates, a handle or KYC evidence? | Q6.13 |
| C6.5 | What stays private, and what does the activity trail hold? | Q6.14, Q6.15 |
| C6.6 | How does a record end? | Q6.16 |
| C6.7 | Which words could a reader take two ways? | Q6.17 to Q6.23 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each successful run announces one event (Q8.7 to Q8.12). The events carry what Q6.14 allows.

| Change | Workflow | Plan |
| --- | --- | --- |
| `Q7.2` `CR_0` | The six workflows of Q8.1 to Q8.6 | This change |
| `Q7.3` Slice 2 | web_mail hears `DBEV_CONTACT_REGISTERED` | Sends "thank you for registering" (Q2.11). The registration waits at a pending stage until the notice goes out |
| `Q7.4` Slice 2 | The KYC reviewer hears `DBEV_CONTACT_REGISTERED` when the web wallet choice is Yes | Accepts or rejects. web_contacts hears the decision, moves the stage, and sets the KYC grounds and, on acceptance, the wallet address (Q2.12) |
| `Q7.5` Slice 2 | Login | Sends the login link (Q2.10) |
| `Q7.6` Slice 2 | web_wallet hears the wallet address of an accepted person, and nothing else | Opens the wallet. web_mail then sends the person the second email that S5 promises |
| `Q7.7` Slice 2 | Every other member calls `contacts.verify` before it serves a caller | Refuses a caller who is not registered (Q2.17) |

```yaml
EV-1:
  kind: event
  title: "A contact registered"
  from: [Q7.1, Q4.10, Q8.7]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: register contact
    event: contact registered
    carries: [contact]
    fields: {contact: [web wallet]}
    heard_by: []

EV-2:
  kind: event
  title: "A contact is viewed"
  from: [Q7.1, Q8.8]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: view contact
    event: contact viewed
    carries: []
    heard_by: []

EV-3:
  kind: event
  title: "The contacts are listed"
  from: [Q7.1, Q8.9]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: list contacts
    event: contacts listed
    carries: []
    heard_by: []

EV-4:
  kind: event
  title: "A contact's email changed"
  from: [Q7.1, Q8.10]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: change contact email
    event: contact email changed
    carries: [contact]
    heard_by: []

EV-5:
  kind: event
  title: "A contact is forgotten"
  from: [Q7.1, Q8.11]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: forget contact
    event: contact forgotten
    carries: [contact]
    heard_by: []

EV-6:
  kind: event
  title: "A person is verified"
  from: [Q7.1, Q8.12]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: verify person
    event: person verified
    carries: []
    heard_by: []

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.2, Q7.3, Q7.4, Q7.5, Q7.6, Q7.7]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [register contact, view contact, list contacts, change contact email, forget contact, verify person]
      plan: this change
    - change: slice 2
      workflow: [thank the person, KYC review, record the KYC decision, log in, open a wallet, verify every caller]
      plan: the conformance federation
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the domain announce, and who picks them up? | Q7.1 to Q7.7 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_REGISTER_CONTACT` |
| `Q8.2` Workflow | `DBWF_VIEW_CONTACT` |
| `Q8.3` Workflow | `DBWF_LIST_CONTACTS` |
| `Q8.4` Workflow | `DBWF_CHANGE_CONTACT_EMAIL` |
| `Q8.5` Workflow | `DBWF_FORGET_CONTACT` |
| `Q8.6` Workflow | `DBWF_VERIFY_PERSON` |
| `Q8.7` Event | `DBEV_CONTACT_REGISTERED` |
| `Q8.8` Event | `DBEV_CONTACT_VIEWED` |
| `Q8.9` Event | `DBEV_CONTACTS_LISTED` |
| `Q8.10` Event | `DBEV_CONTACT_EMAIL_CHANGED` |
| `Q8.11` Event | `DBEV_CONTACT_FORGOTTEN` |
| `Q8.12` Event | `DBEV_PERSON_VERIFIED` |
| `Q8.13` Actor | `DBAC_PERSON` |
| `Q8.14` Actor | `DBAC_CONTACTS_ADMINISTRATOR` |
| `Q8.15` Actor | `DBAC_MEMBER_DOMAIN` |
| `Q8.16` Public name | `contacts.register` |
| `Q8.17` Public name | `contacts.view` |
| `Q8.18` Public name | `contacts.list` |
| `Q8.19` Public name | `contacts.change_email` |
| `Q8.20` Public name | `contacts.forget` |
| `Q8.21` Public name | `contacts.verify` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, actors and public names? | Q8.1 to Q8.21 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_0`:**

- `Q9.2` Sending the thank-you: slice 2, web_mail.
- `Q9.3` KYC review, its stages, and setting the KYC grounds and the wallet address: slice 2.
- `Q9.4` Login and its link: slice 2.
- `Q9.5` Opening a wallet: slice 2, web_wallet.
- `Q9.6` Each other member's call to `contacts.verify`: slice 2.
- `Q9.7` Real sign-in security.

`Q9.8` Nothing waits on a decision.

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_0 leave to later slices? | Q9.1 to Q9.7 |

## Q10 · Can you give examples?

`Q10.1` Every example draws its people from the cast in `pgc-ri2-conformance/cast/CAST.json`: Bachi
Peachy (`fakepeachy@gmail.com`, wallet Yes), Bhash Ganti (`bachipeachy@gmail.com`, wallet Yes, the contacts administrator),
Bachi (`centristuprising@gmail.com`, wallet Yes), Gomer Adams (`gomer.adams@omnibachi.org`, wallet
No), Isha Adams (`isha.adams@omnibachi.org`, wallet No) and Liam Adams
(`liam.adams@omnibachi.org`, wallet No). The scenario registers all six.

`Q10.2` A mistake in an example is one a cast member makes while typing. No example makes up a
person.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.3` No contacts | Bachi Peachy registers: Bachi, Peachy, `fakepeachy@gmail.com`, web wallet Yes | Saved at registered; S5. The event carries web wallet Yes | This change |
| `Q10.4` No contacts | Gomer registers: Gomer, Adams, `gomer.adams@omnibachi.org` | Saved at registered, with web wallet No; S4 | This change |
| `Q10.5` No contacts | Bachi registers with one name: Bachi, `centristuprising@gmail.com`, web wallet Yes | Saved at registered; S5 | This change |
| `Q10.6` Bachi Peachy registered | Bachi Peachy registers again: Bachi, ` FakePeachy@Gmail.com ` | Refused; S3 | This change |
| `Q10.7` No contacts | Isha registers: a first name of spaces only, `isha.adams@omnibachi.org` | Refused; S1 | This change |
| `Q10.8` No contacts | Isha registers: Isha, Adams, `isha.adams@omnibachi` | Refused; S2, "Please check your current email." | This change |
| `Q10.9` No contacts | Liam registers: `L<iam>`, Adams, `liam.adams@omnibachi.org` | Refused; S2, "Please check your name." | This change |
| `Q10.10` No contacts | Liam registers: Liam, Adams, `liam.adams@omnibachi.org`, web wallet No | Saved at registered; S4 | This change |
| `Q10.11` No contacts | A caller the platform cannot name registers Liam | Refused; S0 | This change |
| `Q10.12` Bachi Peachy registered | Bachi Peachy views her contact | Shown | This change |
| `Q10.13` Bachi Peachy and Gomer registered | Bachi Peachy views Gomer's contact | Refused: "Not authorized." | This change |
| `Q10.14` Bachi Peachy registered | A caller the platform cannot name views Bachi Peachy's contact | Refused: "Not authorized." | This change |
| `Q10.15` Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | Both contacts | This change |
| `Q10.16` Bachi Peachy registered | Bachi Peachy lists contacts | Refused: "Not authorized." | This change |
| `Q10.17` Bachi Peachy registered | Bachi Peachy changes her email to `fakepeachy+new@gmail.com` | Changed; the registration email stays `fakepeachy@gmail.com` | This change |
| `Q10.18` Bachi Peachy and Gomer registered | Bachi Peachy changes her email to `gomer.adams@omnibachi.org` | Refused: "This email address is already registered." | This change |
| `Q10.19` Bachi Peachy registered | Bachi Peachy changes her email to `fakepeachy@gmail` | Refused: "Please check your current email." | This change |
| `Q10.20` Bachi Peachy registered | A caller the platform cannot name changes Bachi Peachy's email | Refused: "Not authorized." | This change |
| `Q10.21` Bachi Peachy registered, then changed her email to `fakepeachy+new@gmail.com` | Isha registers with Bachi Peachy's registration email by mistake: Isha, Adams, `fakepeachy@gmail.com` | Refused; S3. The registration email stays taken | This change |
| `Q10.22` Bachi Peachy registered | Bachi Peachy asks to be forgotten | Deleted | This change |
| `Q10.23` Bachi Peachy registered | A caller the platform cannot name asks to forget Bachi Peachy | Refused: "Not authorized." | This change |
| `Q10.24` Bachi Peachy forgotten | Bachi Peachy registers again as `fakepeachy@gmail.com`, web wallet Yes | Registered, with a new contact id; S5 | This change |
| `Q10.25` Gomer registered | Bhash, as the administrator, forgets Gomer's contact | Deleted | This change |
| `Q10.26` Bachi Peachy registered | web_fun verifies `fakepeachy@gmail.com` | Registered | This change |
| `Q10.27` No contacts | web_fun verifies `liam.adams@omnibachi.org` | Not registered | This change |
| `Q10.28` Bachi Peachy registered | Bachi Peachy verifies `fakepeachy@gmail.com` | Refused: "Not authorized." Only a member domain verifies | This change |
| `Q10.29` Bachi Peachy registered | web_fun verifies an address of spaces only | Not registered | This change |

```yaml
RN-1:
  kind: case
  title: "A person who wants a wallet registers"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Bachi, last name: Peachy, current email: fakepeachy@gmail.com, web wallet: true}
    then: contact registered
    shows: {message: Thank you for registering. We will send another email after a wallet is set up.}
    keeps: a contact at registered, with web wallet Yes and registration email fakepeachy@gmail.com, and a trail entry
    because: no contact uses the address; the event carries web wallet Yes, which slice 2's KYC review hears

RN-2:
  kind: case
  title: "A person registers, with web wallet left out"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Gomer, last name: Adams, current email: gomer.adams@omnibachi.org}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a contact at registered, with web wallet No, and a trail entry
    because: web wallet left out means No

RN-3:
  kind: case
  title: "A person with one name registers"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Bachi, current email: centristuprising@gmail.com, web wallet: true}
    then: contact registered
    shows: {message: Thank you for registering. We will send another email after a wallet is set up.}
    keeps: a contact at registered, with no middle or last name, and a trail entry
    because: only the first name is required

RN-4:
  kind: case
  title: "An address is registered once, ignoring case and spaces"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {first name: Bachi, current email: " FakePeachy@Gmail.com "}
    then: refused, email already registered
    shows: {message: This email address is already registered. Please log in.}
    keeps: only a trail entry
    because: the address matches Bachi Peachy's, ignoring case and spaces

RN-5:
  kind: case
  title: "The first name is required"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: isha.adams@omnibachi.org
    given: no contacts
    request: {first name: "   ", current email: isha.adams@omnibachi.org}
    then: refused
    shows: {message: Please enter your first name and current email.}
    keeps: only a trail entry
    because: spaces only count as left out

RN-6:
  kind: case
  title: "The current email must be valid"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: isha.adams@omnibachi.org
    given: no contacts
    request: {first name: Isha, last name: Adams, current email: isha.adams@omnibachi}
    then: refused
    shows: {message: Please check your current email.}
    keeps: only a trail entry
    because: the domain holds no dot

RN-7:
  kind: case
  title: "A name holds no < > or @"
  from: [Q10.9]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: liam.adams@omnibachi.org
    given: no contacts
    request: {first name: L<iam>, last name: Adams, current email: liam.adams@omnibachi.org}
    then: refused
    shows: {message: Please check your name.}
    keeps: only a trail entry
    because: the first name holds < and >

RN-8:
  kind: case
  title: "A person who wants no wallet registers"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org, web wallet: false}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a contact at registered, with web wallet No, and a trail entry
    because: a person who chooses No gets one sentence

RN-9:
  kind: case
  title: "A caller the platform cannot name may not register"
  from: [Q10.11]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: ""
    given: no contacts
    request: {first name: Liam, last name: Adams, current email: liam.adams@omnibachi.org}
    then: refused
    shows: {message: Registration is not available.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name (S0)

RN-10:
  kind: case
  title: "A person views their own contact"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view contact
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1"}
    then: contact viewed
    keeps: a trail entry
    because: the contact's current email is the caller's

RN-11:
  kind: case
  title: "A person may not view another's contact"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view contact
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-2]
    given: the contacts of RN-1 and RN-2
    request: {contact: "@RN-2"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the guard refuses a contact whose current email is not the caller's

RN-12:
  kind: case
  title: "A caller the platform cannot name may not view"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view contact
    caller: ""
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name

RN-13:
  kind: case
  title: "The administrator lists contacts"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list contacts
    caller: contacts administrator
    after: [RN-1, RN-2]
    given: the contacts of RN-1 and RN-2
    request: {}
    then: contacts listed
    keeps: a trail entry
    because: with no stage given, the list holds every contact

RN-14:
  kind: case
  title: "A person may not list contacts"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list contacts
    caller: fakepeachy@gmail.com
    after: [RN-1]
    given: the contact of RN-1
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator lists contacts

RN-15:
  kind: case
  title: "A person changes their current email"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: fakepeachy+new@gmail.com}
    then: contact email changed
    keeps: the contact with current email fakepeachy+new@gmail.com and registration email fakepeachy@gmail.com, and a trail entry
    because: no contact uses the new address

RN-16:
  kind: case
  title: "A new current email must be free"
  from: [Q10.18]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1, RN-2]
    given: the contacts of RN-1 and RN-2
    request: {contact: "@RN-1", current email: gomer.adams@omnibachi.org}
    then: refused, email already registered
    shows: {message: This email address is already registered.}
    keeps: only a trail entry
    because: Gomer's contact uses the address

RN-17:
  kind: case
  title: "A new current email must be valid"
  from: [Q10.19]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: fakepeachy@gmail.com
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: fakepeachy@gmail}
    then: refused
    shows: {message: Please check your current email.}
    keeps: only a trail entry
    because: the domain holds no dot

RN-18:
  kind: case
  title: "A caller the platform cannot name may not change an email"
  from: [Q10.20]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: ""
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: fakepeachy+new@gmail.com}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name

RN-19:
  kind: case
  title: "A registration email stays taken after the current email changes"
  from: [Q10.21]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-15]
    given: the contact of RN-1, whose current email changed as in RN-15
    request: {first name: Isha, last name: Adams, current email: fakepeachy@gmail.com}
    then: refused, email already registered
    shows: {message: This email address is already registered. Please log in.}
    keeps: only a trail entry
    because: the address is Bachi Peachy's registration email, the contact's key

RN-20:
  kind: case
  title: "A person asks to be forgotten"
  from: [Q10.22]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget contact
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a person may ask to be forgotten

RN-21:
  kind: case
  title: "A caller the platform cannot name may not forget a contact"
  from: [Q10.23]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget contact
    caller: ""
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name

RN-22:
  kind: case
  title: "A forgotten person's address is free again"
  from: [Q10.24]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-20]
    given: the contact of RN-1, forgotten as in RN-20
    request: {first name: Bachi, last name: Peachy, current email: fakepeachy@gmail.com, web wallet: true}
    then: contact registered
    shows: {message: Thank you for registering. We will send another email after a wallet is set up.}
    keeps: a new contact at registered, with a new contact id
    because: forgetting deleted the old contact, so its addresses are free

RN-23:
  kind: case
  title: "The administrator forgets a contact"
  from: [Q10.25]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget contact
    caller: contacts administrator
    after: [RN-2]
    given: the contact of RN-2
    request: {contact: "@RN-2"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: the administrator may forget any contact

RN-24:
  kind: case
  title: "A member verifies a registered person"
  from: [Q10.26]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: verify person
    caller: member domain
    after: [RN-1]
    given: the contact of RN-1
    request: {current email: fakepeachy@gmail.com}
    then: person verified
    keeps: a trail entry
    because: a registered contact has the address

RN-25:
  kind: case
  title: "A member verifies a person who is not registered"
  from: [Q10.27]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: verify person
    caller: member domain
    given: no contacts
    request: {current email: liam.adams@omnibachi.org}
    then: person verified
    keeps: a trail entry
    because: the answer is not registered, and the member refuses Liam

RN-26:
  kind: case
  title: "Only a member domain verifies"
  from: [Q10.28]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: verify person
    caller: fakepeachy@gmail.com
    after: [RN-1]
    given: the contact of RN-1
    request: {current email: fakepeachy@gmail.com}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only a member domain verifies a person

RN-27:
  kind: case
  title: "A member verifies an address of spaces only"
  from: [Q10.29, Q4.23]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: verify person
    caller: member domain
    after: [RN-1]
    given: the contact of RN-1
    request: {current email: "   "}
    then: person verified
    keeps: a trail entry
    because: the answer is not registered; an empty address matches nobody
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which cast do the examples use, and how does an example show a mistake? | Q10.1, Q10.2 |
| C10.2 | Which successes and refusals show the rules, with real values? | Q10.3 to Q10.29 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` None.
