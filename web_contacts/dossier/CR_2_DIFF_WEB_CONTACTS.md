# CR_2_DIFF_WEB_CONTACTS

identity: `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 2
predecessor: `23cb9917d4198d7c844f09bc5010cb9679a4f79d6915dc2b5cfcda01ed10762e` · baseline `3a6265bfd2bae4ab6ba067af49e3047ce60f953b5c82ed422c76aaed242c8aa2`

### P-2 · problem · What functional problem does the domain solve, in the designer's own words?
`value` · seeds the domain profile and the reading views · traces `6c` §5 (its subjects)
fields: `statement`, `leaves_out`, `clarified`, each question the worker asked, with the lines that answer it. A worker may copyedit the statement only with the designer's confirmation, and asks every later question from it.
```yaml
statement: A new person registers with a required first name, an optional middle and last name, a required current email, and a web wallet choice: Yes or No, No when left out. The service adds the registration email: a copy of the current email that never changes. The service refuses a person already in the contacts database. A new person waits for their notice: web_contacts asks web_mail_client to send it, under web_contacts' own reference for the person, and gives web_mail_client the address only while it sends. The notice's reply completes the registration, or leaves it failed or uncertain for the administrator. A person may be forgotten at every stage. A new person who wants a wallet must pass KYC before the wallet opens. The service keeps every contact in one database that people can read, keyed by the registration email. No other web_* domain serves a person who is not registered.
leaves_out:
  - KYC review, which CR_3 adds.
  - Login and its link, which a later slice adds.
  - Opening a wallet, which web_wallet does after KYC.
  - The other members' check of each caller, which each member adds.
  - A forget request to another member, which CR_3 adds with web_wallet's enrollment.
  - A person's view of their own contact, which comes with login.
  - Real sign-in security.
```

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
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
      - awaiting notice
      - registered
      - notice failed
      - notice uncertain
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
      from:
        - registered
        - awaiting notice
        - notice failed
        - notice uncertain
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
      means: the contact id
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
      means: the contact id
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
  visible:
    - current email
  type: simple
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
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
  given: the contact of RN-1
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
  given: the contact of RN-1
  request:
    contact: @RN-1
  then: contact viewed
  keeps: a trail entry
  because: the contact's current email is the caller's
- when: view contact
  caller: fakepeachy@gmail.com
  given: the contacts of RN-1 and RN-2
  request:
    contact: @RN-2
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the guard refuses a contact whose current email is not the caller's
- when: view contact
  caller: ""
  given: the contact of RN-1
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: list contacts
  caller: contacts administrator
  given: the contacts of RN-1 and RN-2
  request: {}
  then: contacts listed
  keeps: a trail entry
  because: with no stage given, the list holds every contact
- when: list contacts
  caller: fakepeachy@gmail.com
  given: the contact of RN-1
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator lists contacts
- when: change contact email
  caller: person
  given: the contact of RN-1, registered as in RN-28
  request:
    contact: @RN-1
    current email: fakepeachy+new@gmail.com
  then: contact email changed
  keeps: the contact with current email fakepeachy+new@gmail.com and registration email fakepeachy@gmail.com, and a trail entry
  because: no contact uses the new address
- when: change contact email
  caller: person
  given: the contacts of RN-1 and RN-2, with RN-1 registered as in RN-28
  request:
    contact: @RN-1
    current email: gomer.adams@omnibachi.org
  then: refused, email already registered
  shows:
    message: This email address is already registered.
  keeps: only a trail entry
  because: Gomer's contact uses the address
- when: change contact email
  caller: fakepeachy@gmail.com
  given: the contact of RN-1, registered as in RN-28
  request:
    contact: @RN-1
    current email: fakepeachy@gmail
  then: refused
  shows:
    message: Please check your current email.
  keeps: only a trail entry
  because: the domain holds no dot
- when: change contact email
  caller: ""
  given: the contact of RN-1
  request:
    contact: @RN-1
    current email: fakepeachy+new@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of RN-1, registered as in RN-28, whose current email changed as in RN-15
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
  given: the contact of RN-1, registered as in RN-28
  request:
    contact: @RN-1
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may ask to be forgotten
- when: forget contact
  caller: ""
  given: the contact of RN-1
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of RN-1, registered as in RN-28 and forgotten as in RN-20
  request:
    first name: Bachi
    last name: Peachy
    current email: fakepeachy@gmail.com
    web wallet: true
  then: contact registered
  shows:
    message: Thank you for registering. We will send another email after a wallet is set up.
  keeps: a new contact at awaiting notice, with a new contact id
  because: forgetting deleted the old contact, so its addresses are free
- when: forget contact
  caller: contacts administrator
  given: the contact of RN-2, registered as in RN-29
  request:
    contact: @RN-2
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: the administrator may forget any contact
- when: verify person
  caller: member domain
  given: the contact of RN-1, registered as in RN-28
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
  given: the contact of RN-1
  request:
    current email: fakepeachy@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a member domain verifies a person
- when: verify person
  caller: member domain
  given: the contact of RN-1
  request:
    current email: "   "
  then: person verified
  keeps: a trail entry
  because: the answer is not registered; an empty address matches nobody
- when: complete registration
  caller: web_mail_client
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: registration completed
  keeps: the contact at registered, and a trail entry
  because: the notice reached the person
- when: complete registration
  caller: web_mail_client
  given: the contact of RN-2, awaiting notice
  request:
    contact: @RN-2
  then: registration completed
  keeps: the contact at registered, and a trail entry
  because: the notice reached the person
- when: complete registration
  caller: fakepeachy@gmail.com
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_mail_client's reply completes a registration
- when: fail notice
  caller: web_mail_client
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: notice failed
  keeps: the contact at notice failed, and a trail entry
  because: the mail server refused the notice
- when: fail notice
  caller: contacts administrator
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the administrator never fails a notice by hand
- when: mark notice uncertain
  caller: web_mail_client
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: notice uncertain
  keeps: the contact at notice uncertain, and a trail entry
  because: the person may have the email
- when: retry notice
  caller: contacts administrator
  given: the contact of RN-1, whose notice failed as in RN-31
  request:
    contact: @RN-1
  then: notice retried
  shows:
    message: The notice is on its way again.
  keeps: the contact at awaiting notice, a new notice request, and a trail entry
  because: a failed notice may be sent again
- when: retry notice
  caller: fakepeachy@gmail.com
  given: the contact of RN-1, whose notice failed as in RN-31
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator retries a notice
- when: retry notice
  caller: contacts administrator
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: refused, notice not failed
  shows:
    message: Only a failed notice is retried.
  keeps: only a trail entry
  because: only a failed notice is retried
- when: confirm non-delivery
  caller: contacts administrator
  given: the contact of RN-1, whose notice is uncertain as in RN-33
  request:
    contact: @RN-1
  then: non-delivery confirmed
  keeps: the contact at notice failed, and a trail entry
  because: the administrator checked with the person
- when: confirm non-delivery
  caller: fakepeachy@gmail.com
  given: the contact of RN-1, whose notice is uncertain as in RN-33
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator confirms non-delivery
- when: give address
  caller: web_mail_client
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: address given
  keeps: a trail entry that holds no address
  because: the contact awaits its notice
- when: give address
  caller: web_mail_client
  given: the contact of RN-1, registered as in RN-28
  request:
    contact: @RN-1
  then: refused, notice not pending
  keeps: only a trail entry
  because: web_contacts gives the address only for a pending notice
- when: give address
  caller: contacts administrator
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_mail_client asks for an address
- when: verify person
  caller: member domain
  given: the contact of RN-1, awaiting notice
  request:
    current email: fakepeachy@gmail.com
  then: person verified
  keeps: a trail entry
  because: the answer is not registered while the notice waits
- when: mark notice uncertain
  caller: contacts administrator
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the administrator never marks a notice uncertain by hand
- when: forget contact
  caller: person
  given: the contact of RN-1, awaiting notice
  request:
    contact: @RN-1
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may be forgotten at every stage
- when: forget contact
  caller: contacts administrator
  given: the contact of RN-1, at notice failed as in RN-31
  request:
    contact: @RN-1
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a failed notice holds no person back from being forgotten
- when: forget contact
  caller: contacts administrator
  given: the contact of RN-1, at notice uncertain as in RN-33
  request:
    contact: @RN-1
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: an uncertain notice holds no person back from being forgotten
- when: give address
  caller: web_mail_client
  given: the contact of RN-1, forgotten as in RN-44 while the notice waited
  request:
    contact: @RN-1
  then: refused, notice not pending
  keeps: only a trail entry
  because: the contact is deleted, so no notice is pending for it
- when: forget contact
  caller: contacts administrator
  given: the contact of RN-1, registered as in RN-28, with current email fakepeachy+new@gmail.com as in RN-15
  request:
    contact: @RN-1
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: the administrator may forget any contact
- when: register contact
  caller: person
  given: the contact of RN-1, which changed its email as in RN-15 and was forgotten as in RN-48
  request:
    first name: Liam
    current email: fakepeachy@gmail.com
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a new contact at awaiting notice, with a new contact id and registration email fakepeachy@gmail.com
  because: forgetting erased the old contact's registration email, so the address is free and the new contact starts empty
```

### C-1 · state · What does the domain remember?
`many` · seeds `DPOT`, `DBCS` · traces `6c` §5 (its stores), DP-7, `3a` §6.2
fields: `state`; `identity`, a field, several fields, or an identifier the service assigns, from a counter or as a keyed address; `subdomain`, the B-7 subdomain that owns it; `fields`, each with its `type`, `role` (identity, attribute or lifecycle), `required`, `unique_within`, `refuses_with`, `numbered_within`, the other fields within whose values the store numbers it, and `normalize`, `lower case trimmed` for a value the platform stores and compares in that form; `same_when`, how two identities compare, either exactly or ignoring case and repeated spaces; `key`, the field unique within the service that keys the view people read; `reserves`, the fields that share one reservation, so a value held in any of them is unavailable to every other record in any of them; `object_owner`, the field that names the owning account; `lifecycle`, with its `states`, `initial`, `final` and `transitions`, each `from`, `to` and `by`; `written_by`
```yaml
- state: contact
  lifecycle:
    states:
      - awaiting notice
      - registered
      - notice failed
      - notice uncertain
      - deleted
    initial:
      - awaiting notice
    final:
      - deleted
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
        to: deleted
        by: forget contact
      - from: awaiting notice
        to: deleted
        by: forget contact
      - from: notice failed
        to: deleted
        by: forget contact
      - from: notice uncertain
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
