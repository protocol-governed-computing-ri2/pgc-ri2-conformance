# CR_1 Problem Statement · `web_contacts`

> This CR holds only what it changes. The tools compose it with `CR_0` into the full package (D57).
> Each `Clarify` table names a question the worker asked about the lines above it, and the lines
> that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_contacts` | `CR_1`: registration waits for its notice. web_mail_client sends it, under web_contacts' reference for the person, and asks web_contacts for the address at send time. web_contacts becomes an authority, and accepts the conformance federation | `DBWF_COMPLETE_REGISTRATION`, `DBWF_FAIL_NOTICE`, `DBWF_MARK_NOTICE_UNCERTAIN`, `DBWF_RETRY_NOTICE`, `DBWF_CONFIRM_NON_DELIVERY`, `DBWF_GIVE_ADDRESS` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` This amends `CR_0`'s Q2.20: web_contacts claims authority of its own. It holds people's names
and email addresses, so its owner, not the platform's domains authority, decides every change to its
rules.

`Q2.2` The conformance federation may compose web_contacts. Its manifest lets web_contacts ask
web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send
time. No other federation may compose web_contacts.

```yaml
DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.1]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    authority:
      basis: "web_contacts holds people's names and email addresses, so its owner decides every change to its rules."

DN-6:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.2]
  feeds: [B-8]
  label: decision
  since: CR_0
  value:
    - federation: conformance
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice, and lets web_mail_client ask for the address at send time."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Who decides web_contacts' rules, and which federation may compose it? | Q2.1, Q2.2 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_mail_client, the mail service | Sends the notice web_contacts asks for, and replies with the outcome. Asks web_contacts for the person's address at send time | Learn a person's names, keep their address, or ask for the address of a person whose notice is not pending |

`Q3.2` web_mail_client reaches web_contacts through a reply to its notice request and through an
interactive request for the address. The platform relays each and names its sender.

`Q3.3` This amends `CR_0`'s Q3.5: web_mail_client no longer hears an event to send the notice.
web_contacts asks for the notice itself, under its own service authority, so sending it needs no
registered person.

```yaml
AC-4:
  kind: actor
  title: "web_mail_client, the mail service"
  from: [Q3.1, Q3.2, Q8.13]
  feeds: [B-4]
  label: decision
  since: CR_1
  value:
    actor: web_mail_client
    sample_name: web_mail_client
    identified_by: >-
      the name web_mail_client, which the platform gives a reply or a request it relays from that
      member. The service reads that name and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who sends the notice, and how does it learn where to send it? | Q3.1 to Q3.3 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Register.** Registration saves the contact at the stage awaiting notice, and asks
   web_mail_client for the notice in the same commit. The request holds web_contacts' own reference
   for the person, and nothing else. The person sees the same status as before (`CR_0` Q4.11).
2. `Q4.2` **Give the address.** web_mail_client asks for the address under that reference.
   web_contacts finds the contact the reference names, and gives its current email only while the
   contact awaits its notice. web_mail_client keeps the address nowhere.
3. `Q4.3` **Complete.** When web_mail_client replies that the notice was sent, the contact moves to
   registered, and web_contacts announces `DBEV_REGISTRATION_COMPLETED`.
4. `Q4.4` **Fail.** When web_mail_client replies not sent, no address or refused, or no reply comes
   within the notice deadline (Q4.13), the contact moves to notice failed.
5. `Q4.5` **Uncertain.** When web_mail_client replies that the mail server's answer was lost, the
   contact moves to notice uncertain. Nobody sends that notice again on their own.
6. `Q4.6` **Retry.** The contacts administrator retries a failed notice. The contact moves back to
   awaiting notice, and web_contacts asks for a new notice.
7. `Q4.7` **Confirm non-delivery.** For an uncertain notice, the contacts administrator confirms
   that the person got no email. The contact moves to notice failed, and may then be retried.
8. `Q4.8` A reply or a deadline settles a contact only while it awaits its notice. A late reply
   changes nothing.
9. `Q4.9` **Verify** answers yes only for a registered contact. It answers no while the notice
   waits, after it fails, and while it is uncertain. This amends `CR_0`'s Q4.23.
10. `Q4.10` **List** shows contacts at every stage but deleted.
11. `Q4.11` Each upkeep operation of `CR_0` stays as it was. Changing a current email and forgetting
    still start from registered.
12. `Q4.12` web_contacts refuses a caller who may not perform an operation with "Not authorized."

`Q4.14` **Values.**

| Value | Current setting |
| --- | --- |
| `Q4.13` Notice deadline | 900 seconds after registration or a retry |
| `Q4.15` The address service's wait | 30 seconds |

```yaml
WF-1:
  kind: workflow
  title: "Register a contact"
  from: [Q4.1, Q9.7]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: register contact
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
    outcomes: [contact registered, "refused, email already registered", refused]
    refuses:
      refused, email already registered: current email
    affects:
      contact: {change: created, to: awaiting notice, copies: {registration email: current email}}
    requests:
      - from: web_mail_client
        service: notice
        on: contact registered
        about: contact
        takes: {reference: reference}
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
    saved_together: [contact, the notice request, the activity trail entry]
    sisters: []

WF-3:
  kind: workflow
  title: "List the contacts"
  from: [Q4.10]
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
      states: [awaiting notice, registered, notice failed, notice uncertain]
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

WF-7:
  kind: workflow
  title: "Complete a registration"
  from: [Q4.3, Q4.8, Q4.12, Q8.1, Q8.7, Q8.15]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: complete registration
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
    outcomes: [registration completed, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: registered, from: awaiting notice, to: registered}
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the notice's reply completes a registration (Q4.3)
    public:
      public_name: contacts.complete_registration
      result_classes:
        registration completed: accepted
        refused: refused
    interface:
      through: a reply from web_mail_client
      enters:
        contact: the contact the notice request was about
      sees: the outcome
      updates: moves the contact to registered
    type: simple
    trigger: {intent: complete registration}
    announces: [EV-7]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-8:
  kind: workflow
  title: "Record a failed notice"
  from: [Q4.4, Q4.8, Q4.12, Q4.13, Q8.2, Q8.8, Q8.16]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: fail notice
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
    outcomes: [notice failed, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: notice failed, from: awaiting notice, to: notice failed}
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the notice's reply or its deadline fails a notice (Q4.4)
    public:
      public_name: contacts.fail_notice
      result_classes:
        notice failed: accepted
        refused: refused
    interface:
      through: a reply from web_mail_client, or the notice deadline
      enters:
        contact: the contact the notice request was about
      sees: the outcome
      updates: moves the contact to notice failed
    type: simple
    trigger: {intent: fail notice}
    announces: [EV-8]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-9:
  kind: workflow
  title: "Record an uncertain notice"
  from: [Q4.5, Q4.8, Q4.12, Q8.3, Q8.9, Q8.17]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: mark notice uncertain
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
    outcomes: [notice uncertain, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: notice uncertain, from: awaiting notice, to: notice uncertain}
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the notice's reply says the mail server's answer was lost (Q4.5)
    public:
      public_name: contacts.mark_notice_uncertain
      result_classes:
        notice uncertain: accepted
        refused: refused
    interface:
      through: a reply from web_mail_client
      enters:
        contact: the contact the notice request was about
      sees: the outcome
      updates: moves the contact to notice uncertain
    type: simple
    trigger: {intent: mark notice uncertain}
    announces: [EV-9]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-10:
  kind: workflow
  title: "Retry a failed notice"
  from: [Q4.6, Q4.12, Q8.4, Q8.10, Q8.18]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: retry notice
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
    outcomes: [notice retried, "refused, notice not failed", refused]
    finds:
      contact: {missing: refused, out_of_state: "refused, notice not failed"}
    affects:
      contact: {change: awaiting notice, from: notice failed, to: awaiting notice}
    requests:
      - from: web_mail_client
        service: notice
        on: notice retried
        about: contact
        takes: {reference: reference}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: the administrator retries only a notice that failed for certain (Q4.6)
    public:
      public_name: contacts.retry_notice
      result_classes:
        notice retried: accepted
        refused, notice not failed: refused
        refused: refused
      says:
        notice retried: The notice is on its way again.
        refused, notice not failed: Only a failed notice is retried.
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: moves the contact back to awaiting notice, and asks for a new notice
    type: simple
    trigger: {intent: retry notice}
    announces: [EV-10]
    saved_together: [contact, the notice request, the activity trail entry]
    sisters: []

WF-11:
  kind: workflow
  title: "Confirm that an uncertain notice never arrived"
  from: [Q4.7, Q4.12, Q8.5, Q8.11, Q8.19]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: confirm non-delivery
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
    outcomes: [non-delivery confirmed, refused]
    finds:
      contact: {missing: refused, out_of_state: refused}
    affects:
      contact: {change: notice failed, from: notice uncertain, to: notice failed}
    authorization:
      actors: [contacts administrator]
      when: "actor.name == 'contacts administrator'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts changes anything
      reason: only the administrator, who checked with the person, confirms that no email arrived (Q4.7)
    public:
      public_name: contacts.confirm_non_delivery
      result_classes:
        non-delivery confirmed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        contact: the contact id
      sees: one status
      updates: moves the contact to notice failed
    type: simple
    trigger: {intent: confirm non-delivery}
    announces: [EV-11]
    saved_together: [contact, the activity trail entry]
    sisters: []

WF-12:
  kind: workflow
  title: "Give the address for a pending notice"
  from: [Q4.2, Q4.12, Q8.6, Q8.12, Q8.20]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: give address
    subdomain: contacts
    does: read
    thing: contact
    inputs:
      contact:
        type: text
        required: true
        means: the contact web_mail_client names by web_contacts' reference
    outcomes: [address given, "refused, notice not pending", refused]
    finds:
      contact: {missing: "refused, notice not pending", out_of_state: "refused, notice not pending", in: [awaiting notice]}
    visible: [current email]
    authorization:
      actors: [web_mail_client]
      when: "actor.name == 'web_mail_client'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_contacts reads the contact
      reason: web_mail_client needs the address only to send a pending notice (Q4.2)
    public:
      public_name: contacts.give_address
      result_classes:
        address given: accepted
        refused, notice not pending: refused
        refused: refused
    interface:
      through: an interactive request from web_mail_client
      enters:
        contact: web_contacts' reference for the person
      sees: the current email, which it keeps nowhere
      updates: nothing
    type: simple
    trigger: {intent: give address}
    announces: [EV-12]
    saved_together: [the activity trail entry]
    sisters: []

SV-1:
  kind: service
  title: "web_mail_client asks web_contacts for an address"
  from: [Q4.2, Q4.15, Q3.2, Q9.8]
  feeds: [C-7]
  label: decision
  since: CR_1
  value:
    service: address
    takes:
      reference: {type: text}
    replies:
      address given: {gives: {current email: {type: text}}}
      refused, notice not pending: {gives: {}}
      refused: {gives: {}}
    delivery: interactive
    reply_within: 30
    rule: web_contacts gives a pending contact's current email to the run that asked, and nothing keeps it
    reason: web_mail_client sends the notice, and needs the address only while it sends

LS-1:
  kind: listener
  title: "web_mail_client asks for the address"
  from: [Q4.2]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: give address
    request: address
    from: web_mail_client
    inputs:
      - {input: contact, field: reference}
    reason: web_mail_client sends the notice web_contacts asked for, to the address web_contacts holds

LS-2:
  kind: listener
  title: "A sent notice completes the registration"
  from: [Q4.3, Q4.8]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: complete registration
    reply: notice
    from: web_mail_client
    outcome: notice sent
    inputs:
      - {input: contact, about: true}
    when: {in: [awaiting notice]}
    reason: a person is registered once the notice reaches them

LS-3:
  kind: listener
  title: "A notice not sent fails"
  from: [Q4.4, Q4.8]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: fail notice
    reply: notice
    from: web_mail_client
    outcome: notice not sent
    inputs:
      - {input: contact, about: true}
    when: {in: [awaiting notice]}
    reason: the mail server refused the notice, so the administrator may retry it

LS-4:
  kind: listener
  title: "A notice with no address fails"
  from: [Q4.4, Q4.8]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: fail notice
    reply: notice
    from: web_mail_client
    outcome: no address
    inputs:
      - {input: contact, about: true}
    when: {in: [awaiting notice]}
    reason: web_mail_client sent nothing, so the administrator may retry it

LS-5:
  kind: listener
  title: "A refused notice fails"
  from: [Q4.4, Q4.8]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: fail notice
    reply: notice
    from: web_mail_client
    outcome: refused
    inputs:
      - {input: contact, about: true}
    when: {in: [awaiting notice]}
    reason: web_mail_client refused the request, so nothing was sent

LS-6:
  kind: listener
  title: "A notice whose answer was lost is uncertain"
  from: [Q4.5, Q4.8]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: mark notice uncertain
    reply: notice
    from: web_mail_client
    outcome: notice uncertain
    inputs:
      - {input: contact, about: true}
    when: {in: [awaiting notice]}
    reason: the person may have the email, so nobody sends it again on their own

DL-1:
  kind: deadline
  title: "A notice that waits too long fails"
  from: [Q4.4, Q4.13]
  feeds: [O-7]
  label: decision
  since: CR_1
  value:
    operation: fail notice
    record: contact
    state: awaiting notice
    after: 900
    reason: a person should not wait without end for their registration to complete

VL-2:
  kind: values
  title: "The notice's times"
  from: [Q4.14, Q4.13, Q4.15]
  feeds: []
  label: decision
  since: CR_1
  value:
    notice deadline: 900 seconds after registration or a retry
    wait of the address service: 30 seconds
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does registration wait for its notice, and how does it settle? | Q4.1 to Q4.8 |
| C4.2 | What does verify answer while the notice waits, and what does list show? | Q4.9, Q4.10 |
| C4.3 | Which settings may the business change? | Q4.13 to Q4.15 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` The contact's stage gains three values: awaiting notice, notice failed and notice uncertain.
No field changes.

`Q6.2` Every contact registered before this change stays registered when the release takes effect.
Nothing asks for a notice for it.

`Q6.3` Each member knows a contact only by web_contacts' reference for it: a keyed hash of the contact
id and the member's name, under web_contacts' secret. Each member gets its own, and only
web_contacts can tell which contact a reference names.

`Q6.4` web_contacts gives the address only to web_mail_client's run that sends the notice. No trail
entry, reply, event or evidence record holds it.

```yaml
LC-1:
  kind: lifecycle
  title: "The contact's stages"
  from: [Q6.1, Q6.2, Q4.1, Q4.3, Q4.4, Q4.5, Q4.6, Q4.7]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: contact
    lifecycle:
      states: [awaiting notice, registered, notice failed, notice uncertain, deleted]
      initial: [awaiting notice]
      final: [deleted]
      transitions:
        - {to: awaiting notice, by: register contact}
        - {from: awaiting notice, to: registered, by: complete registration}
        - {from: awaiting notice, to: notice failed, by: fail notice}
        - {from: awaiting notice, to: notice uncertain, by: mark notice uncertain}
        - {from: notice failed, to: awaiting notice, by: retry notice}
        - {from: notice uncertain, to: notice failed, by: confirm non-delivery}
        - {from: registered, to: registered, by: change contact email}
        - {from: registered, to: deleted, by: forget contact}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.4]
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
      atomic_with: [register contact, view contact, list contacts, change contact email, forget contact, verify person, complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address]
      platform_records: >-
        the requests that the platform refuses before web_contacts runs. The platform keeps them
        under its own evidence rules.
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.5` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted | A KYC decision |
| `Q6.6` Notice | The email web_mail_client sends a person who registers | The wallet email |
| `Q6.7` Reference | web_contacts' own reference for a contact, which it gives one member alone | The contact id |

```yaml
TM-8:
  kind: term
  title: "Stage"
  from: [Q6.5]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: {term: stage, means: "Where a contact stands: awaiting notice, registered, notice failed, notice uncertain or deleted"}

TM-13:
  kind: term
  title: "Notice"
  from: [Q6.6]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: {term: notice, means: "The email web_mail_client sends a person who registers. Not the wallet email"}

TM-14:
  kind: term
  title: "Reference"
  from: [Q6.7]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: {term: reference, means: "web_contacts' own reference for a contact, which it gives one member alone. Not the contact id"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which stages are new, and what happens to the contacts already registered? | Q6.1, Q6.2 |
| C6.2 | How does a member know a person, and where may the address appear? | Q6.3, Q6.4 |
| C6.3 | Which words could a reader take two ways? | Q6.5 to Q6.7 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each successful run announces one event (Q8.7 to Q8.12). A completed registration announces
`DBEV_REGISTRATION_COMPLETED`, which carries the contact and its web wallet choice. KYC hears it in
`CR_2` for a person who wants a wallet.

`Q7.2` This amends `CR_0`'s Q7.3: web_contacts asks web_mail_client for the notice itself.

```yaml
EV-7:
  kind: event
  title: "A registration completed"
  from: [Q7.1, Q8.7]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: complete registration
    event: registration completed
    meaning: "A person's notice reached them, and they are registered."
    carries: [contact]
    fields: {contact: [web wallet]}
    heard_by: []

EV-8:
  kind: event
  title: "A notice failed"
  from: [Q7.1, Q8.8]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: fail notice
    event: notice failed
    meaning: "A person's notice did not go out, or no reply came in time."
    carries: [contact]
    heard_by: []

EV-9:
  kind: event
  title: "A notice is uncertain"
  from: [Q7.1, Q8.9]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: mark notice uncertain
    event: notice uncertain
    meaning: "The mail server's answer about a person's notice was lost."
    carries: [contact]
    heard_by: []

EV-10:
  kind: event
  title: "A notice was retried"
  from: [Q7.1, Q8.10]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: retry notice
    event: notice retried
    meaning: "The administrator asked for a failed notice again."
    carries: [contact]
    heard_by: []

EV-11:
  kind: event
  title: "Non-delivery was confirmed"
  from: [Q7.1, Q8.11]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: confirm non-delivery
    event: non-delivery confirmed
    meaning: "The administrator confirmed that an uncertain notice never arrived."
    carries: [contact]
    heard_by: []

EV-12:
  kind: event
  title: "An address was given"
  from: [Q7.1, Q8.12]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: give address
    event: address given
    meaning: "web_contacts gave web_mail_client an address for a pending notice, and kept no copy."
    carries: []
    heard_by: []

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.1, Q7.2]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [register contact, view contact, list contacts, change contact email, forget contact, verify person]
      plan: the contacts database
    - change: CR_1
      workflow: [complete registration, fail notice, mark notice uncertain, retry notice, confirm non-delivery, give address]
      plan: registration waits for its notice
    - change: CR_2
      workflow: [KYC review, record the KYC decision, enroll in web_wallet]
      plan: KYC, and the wallet enrollment
    - change: later
      workflow: [log in, show my contact, forget a pending contact]
      plan: login, and a person's own view
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Which events does the change announce, and who hears them? | Q7.1, Q7.2 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_COMPLETE_REGISTRATION` |
| `Q8.2` Workflow | `DBWF_FAIL_NOTICE` |
| `Q8.3` Workflow | `DBWF_MARK_NOTICE_UNCERTAIN` |
| `Q8.4` Workflow | `DBWF_RETRY_NOTICE` |
| `Q8.5` Workflow | `DBWF_CONFIRM_NON_DELIVERY` |
| `Q8.6` Workflow | `DBWF_GIVE_ADDRESS` |
| `Q8.7` Event | `DBEV_REGISTRATION_COMPLETED` |
| `Q8.8` Event | `DBEV_NOTICE_FAILED` |
| `Q8.9` Event | `DBEV_NOTICE_UNCERTAIN` |
| `Q8.10` Event | `DBEV_NOTICE_RETRIED` |
| `Q8.11` Event | `DBEV_NON_DELIVERY_CONFIRMED` |
| `Q8.12` Event | `DBEV_ADDRESS_GIVEN` |
| `Q8.13` Actor | `DBAC_WEB_MAIL_CLIENT` |
| `Q8.14` Service | `address`, which web_contacts serves |
| `Q8.15` Public name | `contacts.complete_registration` |
| `Q8.16` Public name | `contacts.fail_notice` |
| `Q8.17` Public name | `contacts.mark_notice_uncertain` |
| `Q8.18` Public name | `contacts.retry_notice` |
| `Q8.19` Public name | `contacts.confirm_non_delivery` |
| `Q8.20` Public name | `contacts.give_address` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflows, events, actor, service and public names? | Q8.1 to Q8.20 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_1`:**

- `Q9.2` KYC, its stages and the wallet enrollment: `CR_2`.
- `Q9.3` Login and its link: a later slice. This amends `CR_0`'s Q4.17 and Q7.5.
- `Q9.4` The conformance federation's manifest, which its steward writes. Q2.2 accepts the federation.
- `Q9.5` Forgetting a person whose notice waits, failed or is uncertain. An operation's change
  leaves one stage, so forget leaves only registered. The platform must let one change leave several
  stages first, before stage 5's case SF-17.
- `Q9.6` "My contact", a person's view of their own contact, found by their name. It comes with
  login, and needs a query the caller's name binds.

`Q9.7` The first response keeps `CR_0`'s words, "Thank you for registering." A later change may say
that the registration waits for its email.

`Q9.8` The address service answers `address given`, with the field `current email`;
`refused, notice not pending`; or `refused`. web_mail_client's `CR_1` asks for it with the same
answers.

`Q9.9` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5, Q9.6, Q9.9, Q11.1, Q4.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      A new person registers with a required first name, an optional middle and last name, a
      required current email, and a web wallet choice: Yes or No, No when left out. The service
      adds the registration email: a copy of the current email that never changes. The service
      refuses a person already in the contacts database. A new person waits for their notice:
      web_contacts asks web_mail_client to send it, under web_contacts' own reference for the
      person, and gives web_mail_client the address only while it sends. The notice's reply
      completes the registration, or leaves it failed or uncertain for the administrator. A new
      person who wants a wallet must pass KYC before the wallet opens. The service keeps every
      contact in one database that people can read, keyed by the registration email. No other web_*
      domain serves a person who is not registered.
    leaves_out:
      - KYC review, which CR_2 adds.
      - Login and its link, which a later slice adds.
      - Opening a wallet, which web_wallet does after KYC.
      - The other members' check of each caller, which each member adds.
      - Forgetting a person whose notice is not settled (Q9.5).
      - A person's view of their own contact (Q9.6).
      - Real sign-in security.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_1 leave out, and what did the owner decide? | Q9.1 to Q9.9 |

## Q10 · Can you give examples?

`Q10.1` The examples use the cast of `CR_0`. A case that changes, forgets or verifies a contact now
starts after the contact's notice completes, as Q10.2 and Q10.3 show. Each such case of `CR_0`
gives the same outcome.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was sent | Registered | This change |
| `Q10.3` Gomer registered, awaiting notice | web_mail_client replies that the notice was sent | Registered | This change |
| `Q10.4` Bachi Peachy registered, awaiting notice | Bachi Peachy completes her own registration | Refused: "Not authorized." | This change |
| `Q10.5` Bachi Peachy registered, awaiting notice | web_mail_client replies that the notice was not sent | Notice failed | This change |
| `Q10.6` Bachi Peachy registered, awaiting notice | The administrator fails the notice | Refused: "Not authorized." | This change |
| `Q10.7` Bachi Peachy registered, awaiting notice | web_mail_client replies that the server's answer was lost | Notice uncertain | This change |
| `Q10.8` Bachi Peachy's notice failed | The administrator retries it | Awaiting notice again; a new notice request | This change |
| `Q10.9` Bachi Peachy's notice failed | Bachi Peachy retries it | Refused: "Not authorized." | This change |
| `Q10.10` Bachi Peachy registered, awaiting notice | The administrator retries the notice | Refused: "Only a failed notice is retried." | This change |
| `Q10.11` Bachi Peachy's notice uncertain | The administrator confirms non-delivery | Notice failed | This change |
| `Q10.12` Bachi Peachy's notice uncertain | Bachi Peachy confirms non-delivery | Refused: "Not authorized." | This change |
| `Q10.13` Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email | This change |
| `Q10.14` Bachi Peachy registered | web_mail_client asks for her address | Refused, notice not pending | This change |
| `Q10.15` Bachi Peachy registered, awaiting notice | The administrator asks for her address | Refused: "Not authorized." | This change |
| `Q10.16` Bachi Peachy registered, awaiting notice | A member verifies `fakepeachy@gmail.com` | Not registered | This change |
| `Q10.17` Bachi Peachy registered, awaiting notice | The administrator marks her notice uncertain | Refused: "Not authorized." | This change |

```yaml
RN-28:
  kind: case
  title: "A sent notice completes the registration"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: complete registration
    caller: web_mail_client
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: registration completed
    keeps: the contact at registered, and a trail entry
    because: the notice reached the person

RN-29:
  kind: case
  title: "Gomer's notice completes his registration"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: complete registration
    caller: web_mail_client
    after: [RN-2]
    given: the contact of RN-2, awaiting notice
    request: {contact: "@RN-2"}
    then: registration completed
    keeps: the contact at registered, and a trail entry
    because: the notice reached the person

RN-30:
  kind: case
  title: "Only the notice's reply completes a registration"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: complete registration
    caller: fakepeachy@gmail.com
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_mail_client's reply completes a registration

RN-31:
  kind: case
  title: "A notice not sent fails"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: fail notice
    caller: web_mail_client
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: notice failed
    keeps: the contact at notice failed, and a trail entry
    because: the mail server refused the notice

RN-32:
  kind: case
  title: "Only the reply or the deadline fails a notice"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: fail notice
    caller: contacts administrator
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the administrator never fails a notice by hand

RN-33:
  kind: case
  title: "A lost answer leaves the notice uncertain"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: mark notice uncertain
    caller: web_mail_client
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: notice uncertain
    keeps: the contact at notice uncertain, and a trail entry
    because: the person may have the email

RN-34:
  kind: case
  title: "The administrator retries a failed notice"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: retry notice
    caller: contacts administrator
    after: [RN-1, RN-31]
    given: the contact of RN-1, whose notice failed as in RN-31
    request: {contact: "@RN-1"}
    then: notice retried
    shows: {message: The notice is on its way again.}
    keeps: the contact at awaiting notice, a new notice request, and a trail entry
    because: a failed notice may be sent again

RN-35:
  kind: case
  title: "Only the administrator retries a notice"
  from: [Q10.9]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: retry notice
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-31]
    given: the contact of RN-1, whose notice failed as in RN-31
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator retries a notice

RN-36:
  kind: case
  title: "A pending notice is not retried"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: retry notice
    caller: contacts administrator
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: refused, notice not failed
    shows: {message: Only a failed notice is retried.}
    keeps: only a trail entry
    because: only a failed notice is retried

RN-37:
  kind: case
  title: "The administrator confirms an uncertain notice never arrived"
  from: [Q10.11]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: confirm non-delivery
    caller: contacts administrator
    after: [RN-1, RN-33]
    given: the contact of RN-1, whose notice is uncertain as in RN-33
    request: {contact: "@RN-1"}
    then: non-delivery confirmed
    keeps: the contact at notice failed, and a trail entry
    because: the administrator checked with the person

RN-38:
  kind: case
  title: "Only the administrator confirms non-delivery"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: confirm non-delivery
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-33]
    given: the contact of RN-1, whose notice is uncertain as in RN-33
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only the administrator confirms non-delivery

RN-39:
  kind: case
  title: "web_mail_client gets the address of a pending notice"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: give address
    caller: web_mail_client
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: address given
    keeps: a trail entry that holds no address
    because: the contact awaits its notice

RN-40:
  kind: case
  title: "No address once the notice settled"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: give address
    caller: web_mail_client
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1"}
    then: refused, notice not pending
    keeps: only a trail entry
    because: web_contacts gives the address only for a pending notice

RN-41:
  kind: case
  title: "Only web_mail_client gets an address"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: give address
    caller: contacts administrator
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_mail_client asks for an address

RN-42:
  kind: case
  title: "Verify answers no while the notice waits"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: verify person
    caller: member domain
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {current email: fakepeachy@gmail.com}
    then: person verified
    keeps: a trail entry
    because: the answer is not registered while the notice waits

RN-43:
  kind: case
  title: "Only the notice's reply marks a notice uncertain"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: mark notice uncertain
    caller: contacts administrator
    after: [RN-1]
    given: the contact of RN-1, awaiting notice
    request: {contact: "@RN-1"}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: the administrator never marks a notice uncertain by hand

RN-15:
  kind: case
  title: "A person changes their current email"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", current email: fakepeachy+new@gmail.com}
    then: contact email changed
    keeps: the contact with current email fakepeachy+new@gmail.com and registration email fakepeachy@gmail.com, and a trail entry
    because: no contact uses the new address

RN-16:
  kind: case
  title: "A new current email must be free"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: person
    after: [RN-1, RN-2, RN-28]
    given: the contacts of RN-1 and RN-2, with RN-1 registered as in RN-28
    request: {contact: "@RN-1", current email: gomer.adams@omnibachi.org}
    then: refused, email already registered
    shows: {message: This email address is already registered.}
    keeps: only a trail entry
    because: Gomer's contact uses the address

RN-17:
  kind: case
  title: "A new current email must be valid"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: change contact email
    caller: fakepeachy@gmail.com
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1", current email: fakepeachy@gmail}
    then: refused
    shows: {message: Please check your current email.}
    keeps: only a trail entry
    because: the domain holds no dot

RN-19:
  kind: case
  title: "A registration email stays taken after the current email changes"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-28, RN-15]
    given: the contact of RN-1, registered as in RN-28, whose current email changed as in RN-15
    request: {first name: Isha, last name: Adams, current email: fakepeachy@gmail.com}
    then: refused, email already registered
    shows: {message: This email address is already registered. Please log in.}
    keeps: only a trail entry
    because: the address is Bachi Peachy's registration email, the contact's key

RN-20:
  kind: case
  title: "A person asks to be forgotten"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget contact
    caller: person
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {contact: "@RN-1"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: a person may ask to be forgotten

RN-22:
  kind: case
  title: "A forgotten person's address is free again"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: register contact
    caller: person
    after: [RN-1, RN-28, RN-20]
    given: the contact of RN-1, registered as in RN-28 and forgotten as in RN-20
    request: {first name: Bachi, last name: Peachy, current email: fakepeachy@gmail.com, web wallet: true}
    then: contact registered
    shows: {message: Thank you for registering. We will send another email after a wallet is set up.}
    keeps: a new contact at awaiting notice, with a new contact id
    because: forgetting deleted the old contact, so its addresses are free

RN-23:
  kind: case
  title: "The administrator forgets a contact"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: forget contact
    caller: contacts administrator
    after: [RN-2, RN-29]
    given: the contact of RN-2, registered as in RN-29
    request: {contact: "@RN-2"}
    then: contact forgotten
    shows: {message: The contact is deleted.}
    keeps: no contact, and a trail entry
    because: the administrator may forget any contact

RN-24:
  kind: case
  title: "A member verifies a registered person"
  from: [Q10.1]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: verify person
    caller: member domain
    after: [RN-1, RN-28]
    given: the contact of RN-1, registered as in RN-28
    request: {current email: fakepeachy@gmail.com}
    then: person verified
    keeps: a trail entry
    because: a registered contact has the address
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which cases show each new operation, and how do `CR_0`'s cases still hold? | Q10.1 to Q10.17 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` Every request, status and record of `CR_0` stays as it states it, apart from the stages Q6.1
adds. Every run case of `CR_0` gives the same outcome.
