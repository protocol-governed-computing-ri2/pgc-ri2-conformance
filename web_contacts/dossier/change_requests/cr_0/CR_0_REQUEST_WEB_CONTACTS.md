# CR_0 Problem Statement · `web_contacts`

> The forward-deployed business analyst answers these questions, in consultation with the business
> staff as required. Each `Clarify` table records a question the worker asked about the lines above
> it, and the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_0`: the domain, its contact record, registration and the contact's upkeep | `DBWF_REGISTER_CONTACT`, `DBWF_VIEW_CONTACT`, `DBWF_LIST_CONTACTS`, `DBWF_CHANGE_CONTACT_EMAIL`, `DBWF_FORGET_CONTACT`, `DBWF_REMOVE_CONTACT` | The worker, as the owner's proxy | Owner |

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

`Q2.1` Following is summary level requirements.

1. `Q2.2` As a first time (new) user registration, the following information is provided by the user:
   - `Q2.3` first_name: mandatory text string, alpha-numeric OK;
   - `Q2.4` middle_name: optional text string, default "";
   - `Q2.5` last_name: optional text string, default "";
   - `Q2.6` current_email: mandatory, the email from which the user is making the request;
   - `Q2.7` web_wallet: optional, Yes/No, default No.
2. `Q2.8` The system adds one additional field: registration_email, the same as the current email,
   and then it becomes immutable.
3. `Q2.9` The system takes the following actions. There are three scenarios:
   - `Q2.10` Check if the current user is already in the contact database. If the contact exists, then
     reject the duplicate registration and send a link to log in as a registered user.
   - `Q2.11` If the user is new and did not want a web_wallet, then there is no need to verify the
     user (i.e. the KYC process). Simply save their data and send a web_mail notification "thank
     you for registering".
   - `Q2.12` If the user requested a web_wallet, then the user needs to be KYC accepted to create a
     web_wallet.
4. `Q2.13` CR_0 records each later step as an event now, and slice 2's members act on it later.
5. `Q2.14` CR_0 holds registration and the upkeep of a contact, so its workflows use every record
   state workflow.
6. `Q2.15` The owner defines every field the domain needs up front, to keep later CRs small.

`Q2.16` **In short.** web_contacts keeps one contact for each person who registers. A person
registers with their names, their current email address and whether they want a wallet. The
service refuses a person already registered. It saves a new contact, and announces the registration
so that web_mail can thank the person, and so that KYC review can start for a person who wants a
wallet.

`Q2.17` **Why it matters.** Every other member of the conformance federation knows a person through
their web_contacts contact. web_mail writes to their email address. web_wallet knows them only by
their wallet address, and never sees who they are (Q6.11).

`Q2.18` web_contacts claims no authority of its own in CR_0: the platform's domain authority governs
it. It reads no other domain, and no federation composes it yet. Slice 2 brings the conformance
federation.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q2.1, Q2.2, Q2.3, Q2.4, Q2.5, Q2.6, Q2.7, Q2.8, Q2.9, Q2.10, Q2.11, Q2.12, Q2.13, Q2.14, Q2.15, Q2.16, Q2.17, Q9.1, Q11.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      Following is summary level requirements. As a first time (new) user registration, the
      following information is provided by the user: first_name, mandatory text string,
      alpha-numeric OK; middle_name, optional text string, default ""; last_name, optional text
      string, default ""; current_email, mandatory, the email from which the user is making the
      request; web_wallet, optional, Yes/No, default No. The system adds one additional field:
      registration_email, the same as the current email, and then it becomes immutable. The system
      takes the following actions. There are three scenarios. Check if the current user is already
      in the contact database. If the contact exists, then reject the duplicate registration and
      send a link to log in as a registered user. If the user is new and did not want a web_wallet,
      then there is no need to verify the user (i.e. the KYC process). Simply save their data and
      send a web_mail notification "thank you for registering". If the user requested a web_wallet,
      then the user needs to be KYC accepted to create a web_wallet.
    leaves_out:
      - Sending the thank-you, which slice 2's web_mail does.
      - KYC review, which slice 2 adds.
      - Login and its link, which slice 2 adds.
      - Opening a wallet, which slice 2's web_wallet does.
      - Real sign-in security.
    clarified:
      - {asked: "May the worker add a one-paragraph summary of the requirements?", answered_in: [Q2.16]}
      - {asked: "Who does the domain serve, and why does it matter?", answered_in: [Q2.17]}
      - {asked: "What may a person do, and never do? Does anyone else take part?", answered_in: [Q3.1, Q3.2]}
      - {asked: "How does the service know who asks?", answered_in: [Q3.3]}
      - {asked: "Do web_mail or the KYC reviewer call web_contacts?", answered_in: [Q3.4]}
      - {asked: "Which fields does registration take, and when is each valid? What does alpha-numeric OK allow?", answered_in: [Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.8]}
      - {asked: "Which statuses can registration end in, and which comes first?", answered_in: [Q4.11, Q4.12, Q4.13, Q4.14, Q4.15, Q4.16]}
      - {asked: "A refusal announces no event. How does a duplicate get its login link?", answered_in: [Q4.17]}
      - {asked: "Which upkeep operations exist, and may any other field change?", answered_in: [Q4.18, Q4.19, Q4.20, Q4.21, Q4.22, Q4.23, Q4.24, Q4.25]}
      - {asked: "When are two registrations the same person, and what of the same request twice?", answered_in: [Q5.1, Q5.2, Q5.3, Q5.4]}
      - {asked: "Which fields does the contact hold, now and for every later slice?", answered_in: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10]}
      - {asked: "How does web_wallet know a person without knowing who they are?", answered_in: [Q6.11]}
      - {asked: "What stays private, and what does the activity trail hold?", answered_in: [Q6.12, Q6.13, Q6.14, Q6.15]}
      - {asked: "Which events does the domain announce, and who picks them up?", answered_in: [Q7.1, Q7.2, Q7.3, Q7.4, Q7.5, Q7.6]}

DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.18]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    concern:
      of: platform::PPAU_DOMAINS

DN-5:
  kind: depends_on
  title: "Which other domains does it read?"
  from: [Q2.18]
  feeds: [B-3]
  label: decision
  since: CR_0
  value: []

DN-6:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.18]
  feeds: [B-8]
  label: decision
  since: CR_0
  value: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.16 |
| C2.2 | Who does the domain serve, and why does it matter? | Q2.17 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` A person | Registers; views their own contact; changes their current email; asks to be forgotten | See another person's contact; change their registration email |
| `Q3.2` The contacts administrator, one of the support staff | Lists contacts; views any contact; removes a forgotten contact | Register a person; change a person's names or email addresses |

`Q3.3` The person types their current email at registration, and the service takes it on trust in
slice 1. Slice 2's login proves that the person owns it. After registration the service knows a
person by their identity, which names their current email. In slice 1 a test identity names it.

`Q3.4` web_mail and the KYC reviewer join in slice 2, and hear web_contacts' events. Neither calls
web_contacts in CR_0.

```yaml
AC-1:
  kind: actor
  title: "A person"
  from: [Q3.1, Q3.3, Q8.13]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: person
    sample_name: ada@example.com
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
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | What may a person do, and never do? Does anyone else take part? | Q3.1, Q3.2 |
| C3.2 | How does the service know who asks? | Q3.3 |
| C3.3 | Do web_mail or the KYC reviewer call web_contacts? | Q3.4 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Register.** A person who is not yet registered chooses Register.
2. `Q4.2` The service asks for the fields below, and checks each one.

   | Field | Required? | When left out | Valid when |
   | --- | --- | --- | --- |
   | `Q4.3` First name | Yes | Refused, with status S1 | It is not empty once the spaces at either end go. It has at most the longest name (Q4.27). It holds any letters, digits and punctuation except `<`, `>` and `@`. "Mary Ann", "O'Brien", "José" and "李" are valid |
   | `Q4.4` Middle name | No | The service keeps "" | As for the first name |
   | `Q4.5` Last name | No | The service keeps "" | As for the first name |
   | `Q4.6` Current email | Yes | Refused, with status S1 | It has one `@` with text before it, and after it a domain that holds a dot with text on both sides. It has no space inside it |
   | `Q4.7` Web wallet | No | The service keeps No | Yes or No |

3. `Q4.8` The service keeps each entry as typed. It ignores the spaces at either end, and letter
   case, only when it compares entries. An entry of spaces only counts as left out.
4. `Q4.9` The service checks whether the current email is already registered (Q5.1). If it is, the
   service refuses with status S3.
5. `Q4.10` Otherwise the service saves the contact at the stage registered. It copies the current
   email into the registration email. It announces `DBEV_CONTACT_REGISTERED`, which carries the web
   wallet choice, so that slice 2's KYC review starts for a person who wants a wallet.
6. `Q4.11` The service shows one status. When more than one applies, it shows the first in the order
   S0 to S4.

   | Status | When | The sender is told |
   | --- | --- | --- |
   | `Q4.12` S0 | The service cannot tell who is asking | "Registration is not available." |
   | `Q4.13` S1 | The first name or the current email is missing | "Please enter your first name and current email." |
   | `Q4.14` S2 | A field is not valid | "Please check your name.", "Please check your current email." or "Please check your web wallet choice." |
   | `Q4.15` S3 | The current email is already registered | "This email address is already registered. Please log in." |
   | `Q4.16` S4 | Registration succeeds | "Thank you for registering." |

7. `Q4.17` The refusal S3 sends nothing. The person then starts login, which slice 2 adds, and login
   sends the link that Q2.10 asks for.
8. `Q4.18` **Upkeep.** Each upkeep operation names a contact by its contact id.

   | Operation | Who | What happens | Refused when, and what the caller is told |
   | --- | --- | --- | --- |
   | `Q4.19` View | A person, for their own contact; the administrator, for any | The service shows the contact's fields and stage, and announces `DBEV_CONTACT_VIEWED` | See Q4.24 |
   | `Q4.20` List | The administrator | The service shows every contact at the stage the administrator gives, or every contact when they give none, and announces `DBEV_CONTACTS_LISTED` | See Q4.24 |
   | `Q4.21` Change email | A person, for their own contact | The service replaces the current email with the new one, and keeps the registration email and the stage. It announces `DBEV_CONTACT_EMAIL_CHANGED`. The person is then known by the new address | The new address is not valid: "Please check your current email." It is already registered (Q5.1): "This email address is already registered." |
   | `Q4.22` Forget | A person, for their own contact | The service erases the names and both email addresses, and sets the stage to forgotten. It keeps the contact id, the web wallet choice, the KYC grounds and the wallet address. It announces `DBEV_CONTACT_FORGOTTEN` | See Q4.24 |
   | `Q4.23` Remove | The administrator | The service removes the contact for good, and announces `DBEV_CONTACT_REMOVED` | The contact is not forgotten: "Forget the contact before removing it." |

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
  from: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7, Q4.9, Q4.10, Q4.11, Q4.12, Q4.15, Q4.16, Q8.1, Q8.7, Q8.15]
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
        type: text
        required: false
        when_empty: "No"
        means: Yes when the person wants a wallet
    outcomes: [contact registered, "refused, email already registered", refused]
    refuses:
      refused, email already registered: current email
    affects:
      contact: {change: created, to: registered, copies: {registration email: current email}}
    authorization:
      actors: [person]
      when: "actor.name != ''"
      refuses_with: Registration is not available.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: anyone may register. The platform names every caller, so the condition refuses only a request that comes with no name (status S0)
    public:
      public_name: contacts.register
      result_classes:
        contact registered: accepted
        refused, email already registered: refused
        refused: refused
      says:
        contact registered: Thank you for registering.
        refused, email already registered: This email address is already registered. Please log in.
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
      S2: [RU-2, RU-3, RU-4]
      S3: refused, email already registered
      S4: contact registered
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

RU-4:
  kind: rule
  title: "The web wallet choice is Yes or No"
  from: [Q4.7, Q4.14]
  feeds: [O-2]
  label: decision
  since: CR_0
  value:
    applies_to: register contact
    holds: "web_wallet == 'Yes' || web_wallet == 'No'"
    refuses_with: Please check your web wallet choice.
    reason: the choice is Yes or No (status S2)

WF-2:
  kind: workflow
  title: "View a contact"
  from: [Q4.18, Q4.19, Q4.24, Q8.2, Q8.8, Q8.16]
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
  from: [Q4.18, Q4.20, Q4.24, Q8.3, Q8.9, Q8.17]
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
      states: [registered, forgotten]
      when_none_given: lists every record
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
  from: [Q4.18, Q4.21, Q4.24, Q5.1, Q8.4, Q8.10, Q8.18]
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
      when: "actor.name != ''"
      guard: "contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the person changes their own current email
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
  from: [Q4.18, Q4.22, Q4.24, Q6.13, Q8.5, Q8.11, Q8.19]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: forget contact
    subdomain: contacts
    does: change
    thing: contact
    may_change: the stage, and it erases the names and both email addresses
    keeps: the contact id, the web wallet choice, the KYC grounds and the wallet address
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
        change: forgotten
        from: registered
        to: forgotten
        erases: [first name, middle name, last name, current email, registration email]
    authorization:
      actors: [person]
      when: "actor.name != ''"
      guard: "contact.current_email == actor.name"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the person asks to be forgotten
    public:
      public_name: contacts.forget
      result_classes:
        contact forgotten: accepted
        refused: refused
      says:
        contact forgotten: Your details are erased.
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: erases the person's details
    type: simple
    trigger: {intent: forget contact}
    announces: [EV-5]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Remove a forgotten contact"
  from: [Q4.18, Q4.23, Q4.24, Q8.6, Q8.12, Q8.20]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: remove contact
    subdomain: contacts
    does: change
    thing: contact
    may_change: the stage
    keeps: nothing; the contact goes for good
    inputs:
      contact:
        type: text
        required: true
        means: the contact id
    outcomes: [contact removed, "refused, contact not forgotten", refused]
    finds:
      contact: {missing: refused, out_of_state: "refused, contact not forgotten"}
    affects:
      contact: {change: removed, from: forgotten, to: removed}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the administrator removes a contact, and only once the person is forgotten
    public:
      public_name: contacts.remove
      result_classes:
        contact removed: accepted
        refused, contact not forgotten: refused
        refused: refused
      says:
        refused, contact not forgotten: Forget the contact before removing it.
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: removes the contact
    type: simple
    trigger: {intent: remove contact}
    announces: [EV-6]
    saved_together: [contact, the activity trail entry]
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
| C4.1 | Which fields does registration take, and when is each valid? What does alpha-numeric OK allow? | Q4.2 to Q4.8 |
| C4.2 | Which statuses can registration end in, and which comes first? | Q4.11 to Q4.16 |
| C4.3 | A refusal announces no event. How does a duplicate get its login link? | Q4.17 |
| C4.4 | Which upkeep operations exist, and may any other field change? | Q4.18 to Q4.25 |
| C4.5 | Which settings may the business change? | Q4.26, Q4.27 |

## Q5 · When are two the same?

`Q5.1` Two registrations are the same person when their current emails match, ignoring letter case
and the spaces at either end. No two contacts share a current email.

`Q5.2` A forgotten contact holds no email address, so its address is free again.

`Q5.3` The service compares email addresses as written. `ada+x@example.com` and `a.da@example.com`
differ from `ada@example.com`.

`Q5.4` When the same request arrives twice, the platform answers the repeat with its first answer
and changes nothing.

```yaml
RU-6:
  kind: rule
  title: "No two contacts share a current email"
  from: [Q5.1, Q5.2]
  feeds: []
  label: platform constraint
  since: CR_0
  value:
    kind: record
    holds: a current email matches no other contact's current email, ignoring letter case and the spaces at either end
    at: registration, and every change of a current email
    enforced_by: the contact's current email, unique within the service (RC-1); the record state workflows refuse a second contact with it
    refuses_with: This email address is already registered.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C5.1 | When are two registrations the same person? | Q5.1, Q5.2 |
| C5.2 | Do plus tags and dots make a different address? | Q5.3 |
| C5.3 | What happens when the same request arrives twice? | Q5.4 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` **What it keeps.** The service keeps one record type, the contact, in one subdomain,
`contacts`. It starts with no contacts. Each contact holds:

| Item | Changes? |
| --- | --- |
| `Q6.2` Contact id. The platform assigns it at registration. It holds no personal detail | Never. Nobody reuses it, even after the contact is removed |
| `Q6.3` First name | Forget erases it |
| `Q6.4` Middle name | Forget erases it |
| `Q6.5` Last name | Forget erases it |
| `Q6.6` Current email. No two contacts share one (Q5.1) | Change email replaces it. Forget erases it |
| `Q6.7` Registration email | Never. Forget erases it |
| `Q6.8` Web wallet: Yes or No | Never in CR_0 |
| `Q6.9` Stage: registered, forgotten or removed. Slice 2 adds the KYC stages, KYC accepted and KYC rejected, with the workflows that reach them | Forget moves registered to forgotten. Remove moves forgotten to removed |
| `Q6.10` KYC grounds: why the reviewer accepted or rejected | Set once, by slice 2's KYC review |
| `Q6.11` Wallet address: the person's pseudonymous account, as on Ethereum. web_wallet knows the person only by it | Set once, by slice 2, when KYC accepts the person. Never changes, and forget keeps it |

`Q6.12` The contact holds no date of its own: the platform's record envelope keeps when the contact
was created and last changed. The contact holds no handle: the contact id identifies it. The KYC
member keeps a person's KYC evidence, such as a date of birth or an identity document, in its own
records.

`Q6.13` **What stays private.** Names and email addresses never appear in an identifier, an event or
the activity trail. An event carries the contact id, and the web wallet choice when it has one.
Slice 2's web_mail reads the email address through web_contacts' declared read. Only web_contacts
holds the link between a contact and its wallet address. web_wallet never reads web_contacts.

`Q6.14` **Activity trail.** Each request, answered or refused, adds one entry: who asked, the
operation, the time, the request identity, the contact id when there is one, and the outcome.

`Q6.15` **How a record ends.** Forget erases a person's details and keeps the contact, so its wallet
address stays but points to nobody. Remove ends a forgotten contact for good.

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
  from: [Q6.1, Q6.2, Q6.3, Q6.4, Q6.5, Q6.6, Q6.7, Q6.8, Q6.9, Q6.10, Q6.11, Q5.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    subdomain: contacts
    identity: an identifier the service assigns at registration; it never changes
    fields:
      first name: {type: text, role: attribute, required: false}
      middle name: {type: text, role: attribute, required: false}
      last name: {type: text, role: attribute, required: false}
      current email: {type: text, role: attribute, required: false, unique_within: the service, refuses_with: This email address is already registered.}
      registration email: {type: text, role: attribute, required: false}
      web wallet: {type: text, role: attribute, required: true}
      KYC grounds: {type: text, role: attribute, required: false}
      wallet address: {type: text, role: attribute, required: false}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [register contact, change contact email, forget contact, remove contact]

LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.9, Q4.22, Q4.23]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [registered, forgotten, removed]
      initial: [registered]
      final: [removed]
      transitions:
        - {to: registered, by: register contact}
        - {from: registered, to: registered, by: change contact email}
        - {from: registered, to: forgotten, by: forget contact}
        - {from: forgotten, to: removed, by: remove contact}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.14]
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
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, remove contact]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.

DN-8:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q6.11, Q6.13, Q6.15]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: [first name, middle name, last name, current email, registration email]
    never_in: [the contact id, the wallet address, an announcement, the activity trail, a log]
    other_people_see: none of them
    staff_see: the contacts administrator sees every contact
    wallet_address: only web_contacts links a contact to its wallet address; web_wallet never reads web_contacts
    forgetting_a_person: erases the names and both email addresses, and keeps the contact id, the web wallet choice, the KYC grounds and the wallet address

DN-9:
  kind: platform_support
  title: "What do support staff need from the platform?"
  from: [Q6.14]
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
  from: [Q6.14]
  feeds: [P-5]
  label: decision
  since: CR_0
  value:
    - need: the activity trail
      keeps: every request, answered or refused, with no personal details
      reviewed_by: the contacts administrator
      removed_by: nobody; the trail keeps every entry
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.16` Contact | The record of one registered person | A person's account in another domain |
| `Q6.17` Current email | Where the service writes to the person. It may change | Registration email |
| `Q6.18` Registration email | The email address the person registered with. It never changes | Current email |
| `Q6.19` Forget | Erase a person's details and keep the contact | Remove |
| `Q6.20` Remove | End a forgotten contact for good | Forget |
| `Q6.21` KYC | The check of a person's identity before a wallet opens | Registration |
| `Q6.22` Wallet address | The pseudonymous account web_wallet knows a person by | The contact id |

```yaml
TM-1:
  kind: term
  title: "Contact"
  from: [Q6.16]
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
  from: [Q6.17]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: current email, means: "Where the service writes to the person. It may change"}

TM-6:
  kind: term
  title: "Registration email"
  from: [Q6.18]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: registration email, means: "The email address the person registered with. It never changes"}

TM-7:
  kind: term
  title: "Web wallet"
  from: [Q4.7]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: web wallet, means: "Yes when the person wants a wallet, otherwise No"}

TM-8:
  kind: term
  title: "Stage"
  from: [Q6.9]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: registered, forgotten or removed"}

TM-9:
  kind: term
  title: "Forget"
  from: [Q6.19]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: forget, means: "Erase a person's details and keep the contact. Not to be confused with remove"}

TM-10:
  kind: term
  title: "Remove"
  from: [Q6.20]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: remove, means: "End a forgotten contact for good. Not to be confused with forget"}

TM-11:
  kind: term
  title: "KYC"
  from: [Q6.21]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: KYC, means: "The check of a person's identity before a wallet opens"}

TM-12:
  kind: term
  title: "Wallet address"
  from: [Q6.22]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: wallet address, means: "The pseudonymous account web_wallet knows a person by. Not the contact id"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which fields does the contact hold, now and for every later slice? | Q6.1 to Q6.11 |
| C6.2 | How does web_wallet know a person without knowing who they are? | Q6.11, Q6.13 |
| C6.3 | Does the contact keep dates, a handle or KYC evidence? | Q6.12 |
| C6.4 | What stays private, and what does the activity trail hold? | Q6.13, Q6.14 |
| C6.5 | How does a record end? | Q6.15 |
| C6.6 | Which words could a reader take two ways? | Q6.16 to Q6.22 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each successful run announces one event (Q8.7 to Q8.12). The events carry what Q6.13 allows.

| Change | Workflow | Plan |
| --- | --- | --- |
| `Q7.2` `CR_0` | The six workflows of Q8.1 to Q8.6 | This change |
| `Q7.3` Slice 2 | web_mail hears `DBEV_CONTACT_REGISTERED` | Sends "thank you for registering" (Q2.11) |
| `Q7.4` Slice 2 | The KYC reviewer hears `DBEV_CONTACT_REGISTERED` when the web wallet choice is Yes | Accepts or rejects. web_contacts hears the decision, moves the stage, and sets the KYC grounds and, on acceptance, the wallet address (Q2.12) |
| `Q7.5` Slice 2 | Login | Sends the login link (Q2.10) |
| `Q7.6` Slice 2 | web_wallet hears the wallet address of an accepted person, and nothing else | Opens the wallet |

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
  title: "A contact is removed"
  from: [Q7.1, Q8.12]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: remove contact
    event: contact removed
    carries: [contact]
    heard_by: []

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.2, Q7.3, Q7.4, Q7.5, Q7.6]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [register contact, view contact, list contacts, change contact email, forget contact, remove contact]
      plan: this change
    - change: slice 2
      workflow: [thank the person, KYC review, record the KYC decision, log in, open a wallet]
      plan: the conformance federation
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the domain announce, and who picks them up? | Q7.1 to Q7.6 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_REGISTER_CONTACT` |
| `Q8.2` Workflow | `DBWF_VIEW_CONTACT` |
| `Q8.3` Workflow | `DBWF_LIST_CONTACTS` |
| `Q8.4` Workflow | `DBWF_CHANGE_CONTACT_EMAIL` |
| `Q8.5` Workflow | `DBWF_FORGET_CONTACT` |
| `Q8.6` Workflow | `DBWF_REMOVE_CONTACT` |
| `Q8.7` Event | `DBEV_CONTACT_REGISTERED` |
| `Q8.8` Event | `DBEV_CONTACT_VIEWED` |
| `Q8.9` Event | `DBEV_CONTACTS_LISTED` |
| `Q8.10` Event | `DBEV_CONTACT_EMAIL_CHANGED` |
| `Q8.11` Event | `DBEV_CONTACT_FORGOTTEN` |
| `Q8.12` Event | `DBEV_CONTACT_REMOVED` |
| `Q8.13` Actor | `DBAC_PERSON` |
| `Q8.14` Actor | `DBAC_CONTACTS_ADMINISTRATOR` |
| `Q8.15` Public name | `contacts.register` |
| `Q8.16` Public name | `contacts.view` |
| `Q8.17` Public name | `contacts.list` |
| `Q8.18` Public name | `contacts.change_email` |
| `Q8.19` Public name | `contacts.forget` |
| `Q8.20` Public name | `contacts.remove` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, actors and public names? | Q8.1 to Q8.20 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_0`:**

- `Q9.2` Sending the thank-you: slice 2, web_mail.
- `Q9.3` KYC review, its stages, and setting the KYC grounds and the wallet address: slice 2.
- `Q9.4` Login and its link: slice 2.
- `Q9.5` Opening a wallet: slice 2, web_wallet.
- `Q9.6` Real sign-in security.

`Q9.7` Nothing waits on a decision.

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_0 leave to later slices? | Q9.1 to Q9.6 |

## Q10 · Can you give examples?

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.1` No contacts | Ada registers: first name Ada, `ada@example.com` | Saved at registered, with web wallet No; S4 | This change |
| `Q10.2` No contacts | Bo registers: Bo, Li, `bo@example.com`, web wallet Yes | Saved at registered; S4. The event carries web wallet Yes | This change |
| `Q10.3` Ada registered | Ada registers again: Ada, ` ADA@Example.com ` | Refused; S3 | This change |
| `Q10.4` No contacts | Cy registers: a first name of spaces only, `cy@example.com` | Refused; S1 | This change |
| `Q10.5` No contacts | Cy registers: Cy, `cy@example` | Refused; S2, "Please check your current email." | This change |
| `Q10.6` No contacts | Cy registers: `C<y>`, `cy@example.com` | Refused; S2, "Please check your name." | This change |
| `Q10.7` No contacts | Cy registers: Cy, `cy@example.com`, web wallet Maybe | Refused; S2, "Please check your web wallet choice." | This change |
| `Q10.8` No contacts | A caller the platform cannot name registers: Cy, `cy@example.com` | Refused; S0 | This change |
| `Q10.9` Ada registered | Ada views her contact | Shown | This change |
| `Q10.10` Ada and Bo registered | Ada views Bo's contact | Refused: "Not authorized." | This change |
| `Q10.11` Ada registered | A caller the platform cannot name views Ada's contact | Refused: "Not authorized." | This change |
| `Q10.12` Ada and Bo registered | The administrator lists contacts | Ada and Bo, in contact id order | This change |
| `Q10.13` Ada registered | Ada lists contacts | Refused: "Not authorized." | This change |
| `Q10.14` Ada registered | Ada changes her email to `ada@new.example` | Changed; the registration email stays `ada@example.com` | This change |
| `Q10.15` Ada and Bo registered | Ada changes her email to `bo@example.com` | Refused: "This email address is already registered." | This change |
| `Q10.16` Ada registered | Ada changes her email to `ada@new` | Refused: "Please check your current email." | This change |
| `Q10.17` Ada registered | A caller the platform cannot name changes Ada's email | Refused: "Not authorized." | This change |
| `Q10.18` Ada registered | Ada asks to be forgotten | Forgotten; names and email addresses erased | This change |
| `Q10.19` Ada registered | A caller the platform cannot name asks to forget Ada | Refused: "Not authorized." | This change |
| `Q10.20` Ada forgotten | Ada registers again as `ada@example.com` | Registered, with a new contact id; S4 | This change |
| `Q10.21` Ada registered | The administrator removes Ada's contact | Refused: "Forget the contact before removing it." | This change |
| `Q10.22` Ada forgotten | The administrator removes Ada's contact | Removed for good | This change |
| `Q10.23` Ada forgotten | Ada removes her own contact | Refused: "Not authorized." | This change |

```yaml
RN-1:
  kind: case
  title: "A person registers"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Ada, current email: ada@example.com}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a contact at registered, with web wallet No and registration email ada@example.com, and a trail entry
    because: no contact uses the current email

RN-2:
  kind: case
  title: "A person who wants a wallet registers"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    given: no contacts
    request: {first name: Bo, last name: Li, current email: bo@example.com, web wallet: "Yes"}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a contact at registered, with web wallet Yes, and a trail entry
    because: the event carries web wallet Yes, which slice 2's KYC review hears

RN-3:
  kind: case
  title: "A current email is registered once, ignoring case and spaces"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {first name: Ada, current email: " ADA@Example.com "}
    then: refused, email already registered
    shows: {message: This email address is already registered. Please log in.}
    keeps: only a trail entry
    because: the current email matches Ada's, ignoring case and spaces

RN-4:
  kind: case
  title: "The first name is required"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: cy@example.com
    given: no contacts
    request: {first name: "   ", current email: cy@example.com}
    then: refused
    shows: {message: Please enter your first name and current email.}
    keeps: only a trail entry
    because: spaces only count as left out

RN-5:
  kind: case
  title: "The current email must be valid"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: cy@example.com
    given: no contacts
    request: {first name: Cy, current email: cy@example}
    then: refused
    shows: {message: Please check your current email.}
    keeps: only a trail entry
    because: the domain holds no dot

RN-6:
  kind: case
  title: "A name holds no < > or @"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: cy@example.com
    given: no contacts
    request: {first name: C<y>, current email: cy@example.com}
    then: refused
    shows: {message: Please check your name.}
    keeps: only a trail entry
    because: the first name holds < and >

RN-7:
  kind: case
  title: "The web wallet choice is Yes or No"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: cy@example.com
    given: no contacts
    request: {first name: Cy, current email: cy@example.com, web wallet: Maybe}
    then: refused
    shows: {message: Please check your web wallet choice.}
    keeps: only a trail entry
    because: Maybe is neither Yes nor No

RN-8:
  kind: case
  title: "A caller the platform cannot name may not register"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: ""
    given: no contacts
    request: {first name: Cy, current email: cy@example.com}
    then: refused
    shows: {message: Registration is not available.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name (S0)

RN-9:
  kind: case
  title: "A person views their own contact"
  from: [Q10.9]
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

RN-10:
  kind: case
  title: "A person may not view another's contact"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view contact
    caller: ada@example.com
    after: [RN-1, RN-2]
    given: the contacts of RN-1 and RN-2
    request: {contact: "@RN-2"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the guard refuses a contact whose current email is not the caller's

RN-11:
  kind: case
  title: "A caller the platform cannot name may not view"
  from: [Q10.11]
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

RN-12:
  kind: case
  title: "The administrator lists contacts"
  from: [Q10.12]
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

RN-13:
  kind: case
  title: "A person may not list contacts"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: list contacts
    caller: ada@example.com
    after: [RN-1]
    given: the contact of RN-1
    request: {}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator lists contacts

RN-14:
  kind: case
  title: "A person changes their current email"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: ada@new.example}
    then: contact email changed
    keeps: the contact with current email ada@new.example and registration email ada@example.com, and a trail entry
    because: no contact uses the new address

RN-15:
  kind: case
  title: "A new current email must be free"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1, RN-2]
    given: the contacts of RN-1 and RN-2
    request: {contact: "@RN-1", current email: bo@example.com}
    then: refused, email already registered
    shows: {message: This email address is already registered.}
    keeps: only a trail entry
    because: Bo's contact uses the address

RN-16:
  kind: case
  title: "A new current email must be valid"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: ada@example.com
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: ada@new}
    then: refused
    shows: {message: Please check your current email.}
    keeps: only a trail entry
    because: the domain holds no dot

RN-17:
  kind: case
  title: "A caller the platform cannot name may not change an email"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: ""
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1", current email: ada@new.example}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the authorization refuses a request with no name

RN-18:
  kind: case
  title: "A person asks to be forgotten"
  from: [Q10.18]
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
    shows: {message: Your details are erased.}
    keeps: the contact at forgotten, with no names and no email addresses, and a trail entry
    because: a person may ask to be forgotten

RN-19:
  kind: case
  title: "A caller the platform cannot name may not forget a contact"
  from: [Q10.19]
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

RN-20:
  kind: case
  title: "A forgotten person's address is free again"
  from: [Q10.20]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-18]
    given: the contact of RN-1, forgotten as in RN-18
    request: {first name: Ada, current email: ada@example.com}
    then: contact registered
    shows: {message: Thank you for registering.}
    keeps: a second contact at registered, with a new contact id
    because: a forgotten contact holds no email address

RN-21:
  kind: case
  title: "Only a forgotten contact is removed"
  from: [Q10.21]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: remove contact
    caller: contacts administrator
    after: [RN-1]
    given: the contact of RN-1
    request: {contact: "@RN-1"}
    then: refused, contact not forgotten
    shows: {message: Forget the contact before removing it.}
    keeps: only a trail entry
    because: the contact stands at registered

RN-22:
  kind: case
  title: "The administrator removes a forgotten contact"
  from: [Q10.22]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: remove contact
    caller: contacts administrator
    after: [RN-1, RN-18]
    given: the contact of RN-1, forgotten as in RN-18
    request: {contact: "@RN-1"}
    then: contact removed
    keeps: the contact at removed, and a trail entry
    because: the contact stands at forgotten

RN-23:
  kind: case
  title: "A person may not remove a contact"
  from: [Q10.23]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: remove contact
    caller: ada@example.com
    after: [RN-1, RN-18]
    given: the contact of RN-1, forgotten as in RN-18
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator removes a contact
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show the rules, with real values? | Q10.1 to Q10.23 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` None.
