# CR_5_DIFF_WEB_CONTACTS

identity: `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 5
predecessor: `5d3e6a0915fac4f6476090a84cd13f67ac0473e5955d760b618985db1616d320` · baseline `96fa4bcb0d3014fa2df83534e329700d7de3858d1da009ea270c095e518eb2bf`

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: person
  kind: person
  identified_by: the name the platform gives the caller, which names their current email address. In slice 1 a test identity names it, and the service takes it on trust.
- actor: contacts administrator
  kind: role
  identified_by: the email address of a person who holds the role contacts administrator, which the domain owner assigns and revokes. The person proves the address by opening the sign-in link the platform mails to it.
- actor: member domain
  kind: member
  identified_by: the name member domain, which the platform gives a call from another member of the federation, such as web_fun. Slice 2's federation names its members.
- actor: web_mail_client
  kind: member
  identified_by: the name web_mail_client, which the platform gives a reply or a request it relays from that member. The service reads that name and never grants it.
- actor: web_wallet
  kind: member
  identified_by: the name web_wallet, which the platform gives a request it relays from that member. The service reads that name and never grants it.
- actor: web_shop
  kind: member
  identified_by: the name web_shop, which the platform gives a request it relays from that member. The service reads that name and never grants it.
```

### O-1 · operation · What does the domain do when asked?
`many` · seeds `DBWF`, `DBCC` · traces `6c` §5 (its workflows), `3a`
fields: `operation`, `does`, one of create, change, read, query or compute; `thing` it acts on, which in a domain that remembers state is one C-1 state, one C-4 link or the C-5 record; `subdomain`, the B-7 subdomain it belongs to; `creates`; `may_change`; `keeps`; `inputs` as name and type, and for an optional input `when_empty`, the value it takes when left empty, and for an input named after a C-1 state `by`, a field of that state unique within the service, whose value the input gives in place of the record's identifier; `outcomes`; `refuses`, each outcome that reports a value already used, and what it names: a C-1 field of `thing`; a C-1 state the operation affects, whose identity the value already holds; or a one to one C-4 link the operation adds, which the found record already has; `finds`, each input that names a record by its identifier, with `missing`, the outcome when no record has it, and `out_of_state`, the outcome when the record is in none of the `from` states of `affects`, or, for a record the operation does not change, in none of the states `in` lists; `works_out`, the C-2 computation the operation runs before it changes anything; `filters`, for a query: `match`, each input and the field it matches; `same_when`; `states`, the lifecycle states it lists; and `when_none_given`, either lists nothing or lists every record; `shows`, for a read, each C-4 link whose records it shows beside the record; `visible`, for a read or a query, the C-1 fields of `thing` it shows, and no other; `at_most`, for a query, the most records it shows, in the order they were created; `answers`, for a query, the name under which it answers only whether a record matches, and nothing else; `ends`, each capability outcome and the operation outcome it ends with, or `goes on` for an outcome of `works_out` after which the operation continues; `routes`, each with `when` in CEL and `to`; `affects`, each state or link the operation changes, with its `change`, and for a state the `from` and `to` lifecycle states, where `from` lists every state a change leaves when it leaves several, `sets`, the fixed values a created record takes, `copies`, each field a created record takes from one of the operation's inputs, and `erases`, the fields of the changed record it erases, each an optional attribute that no O-4 event carries, and `every`, for a change to all the records of one owner, the C-1 reference field that holds the owner, whose record the operation takes as an input; and for a link `link`: adds or ends, and the whole set commits as one atomic change; `requests`, each queued service request the operation makes when it ends in `on`, one of its outcomes: `from`, the member that serves it; `service`, the C-7 service there; `about`, the C-1 state the operation affects that the request is about; and `takes`, each field the service takes and where it comes from: one of the operation's inputs, where an input that names a record crosses as the member's own reference for it, or `reference`, the member's own reference for the record; `asks`, the interactive request the operation makes before it acts: `from`, the member that serves it; `service`, the C-7 service there; `takes`, each field the service takes and the operation input it comes from; `gives`, each reply field the operation uses, with its `type`, and `as`, the input of the action it fills; and `ends`, each reply outcome and `no reply`, with `goes on` or the operation outcome it ends with. A queued request commits with the run. An interactive request waits for its reply inside the run, and the run keeps none of the reply's fields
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
  may_change: the current email
  keeps: the contact id, the names, the registration email, the web wallet choice and the stage
  inputs:
    contact:
      type: text
      required: true
      means: the contact's current email address
      by: current email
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
      change: deleted
      from:
        - registered
        - awaiting notice
        - notice failed
        - notice uncertain
        - KYC accepted
        - KYC rejected
        - wallet notice pending
        - wallet holder
      to: deleted
      erases:
        - middle name
        - last name
        - current email
        - registration email
        - KYC grounds
        - wallet address
  requests:
    - from: web_wallet
      service: forget
      on: contact forgotten
      about: contact
      takes:
        reference: reference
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
    contact: fakepeachy@gmail.com
  then: contact viewed
  keeps: a trail entry
  because: the contact's current email is the caller's
- when: view contact
  caller: fakepeachy@gmail.com
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out
  request:
    contact: gomer.adams@omnibachi.org
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the guard refuses a contact whose current email is not the caller's
- when: view contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: fakepeachy@gmail.com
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
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    current email: fakepeachy+new@gmail.com
  then: contact email changed
  keeps: the contact with current email fakepeachy+new@gmail.com and registration email fakepeachy@gmail.com, and a trail entry
  because: no contact uses the new address
- when: change contact email
  caller: person
  given: the contacts of register_contact/case.wants_wallet and register_contact/case.wallet_left_out, with register_contact/case.wants_wallet registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    current email: gomer.adams@omnibachi.org
  then: refused, email already registered
  shows:
    message: This email address is already registered.
  keeps: only a trail entry
  because: Gomer's contact uses the address
- when: change contact email
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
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
    contact: fakepeachy@gmail.com
    current email: fakepeachy+new@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, whose current email changed as in change_contact_email/case.changes_email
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
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may ask to be forgotten
- when: forget contact
  caller: ""
  given: the contact of register_contact/case.wants_wallet
  request:
    contact: fakepeachy@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: the authorization refuses a request with no name
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent and forgotten as in forget_contact/case.person_forgets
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
  given: the contact of register_contact/case.wallet_left_out, registered as in complete_registration/case.gomer_notice_sent
  request:
    contact: gomer.adams@omnibachi.org
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: the administrator may forget any contact
- when: verify person
  caller: member domain
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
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
  caller: fakepeachy@gmail.com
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
    contact: fakepeachy@gmail.com
  then: notice retried
  shows:
    message: The notice is on its way again.
  keeps: the contact at awaiting notice, a new notice request, and a trail entry
  because: a failed notice may be sent again
- when: retry notice
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, whose notice failed as in fail_notice/case.notice_not_sent
  request:
    contact: fakepeachy@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator retries a notice
- when: retry notice
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    contact: fakepeachy@gmail.com
  then: refused, notice not failed
  shows:
    message: Only a failed notice is retried.
  keeps: only a trail entry
  because: only a failed notice is retried
- when: confirm non-delivery
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, whose notice is uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: fakepeachy@gmail.com
  then: non-delivery confirmed
  keeps: the contact at notice failed, and a trail entry
  because: the administrator checked with the person
- when: confirm non-delivery
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, whose notice is uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: fakepeachy@gmail.com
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
  caller: member domain
  given: the contact of register_contact/case.wants_wallet, awaiting notice
  request:
    current email: fakepeachy@gmail.com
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
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may be forgotten at every stage
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, at notice failed as in fail_notice/case.notice_not_sent
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a failed notice holds no person back from being forgotten
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, at notice uncertain as in mark_notice_uncertain/case.answer_lost
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: an uncertain notice holds no person back from being forgotten
- when: give address
  caller: web_mail_client
  given: the contact of register_contact/case.wants_wallet, forgotten as in forget_contact/case.notice_waits while the notice waited
  request:
    contact: @register_contact/case.wants_wallet
  then: refused, notice not pending
  keeps: only a trail entry
  because: the contact is deleted, so no notice is pending for it
- when: forget contact
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent, with current email fakepeachy+new@gmail.com as in change_contact_email/case.changes_email
  request:
    contact: fakepeachy+new@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: the administrator may forget any contact
- when: register contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, which changed its email as in change_contact_email/case.changes_email and was forgotten as in forget_contact/case.changed_email
  request:
    first name: Liam
    current email: fakepeachy@gmail.com
  then: contact registered
  shows:
    message: Thank you for registering.
  keeps: a new contact at awaiting notice, with a new contact id and registration email fakepeachy@gmail.com
  because: forgetting erased the old contact's registration email, so the address is free and the new contact starts empty
- when: accept KYC
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    KYC grounds: passport checked
  then: KYC accepted
  shows:
    message: KYC is accepted. web_wallet opens the person's wallets.
  keeps: the contact at KYC accepted with its KYC grounds, an enrollment request to web_wallet, and a trail entry
  because: the person is registered, and the administrator runs KYC
- when: accept KYC
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    KYC grounds: passport checked
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator runs KYC
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may be forgotten at every stage
- when: verify person
  caller: member domain
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: fakepeachy@gmail.com
  then: person verified
  keeps: a trail entry
  because: KYC accepted counts as registered
- when: reject KYC
  caller: contacts administrator
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    KYC grounds: document expired
  then: KYC rejected
  shows:
    message: KYC is rejected. The person gets no wallet.
  keeps: the contact at KYC rejected with its KYC grounds, and a trail entry
  because: the person is registered, and the administrator runs KYC
- when: reject KYC
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, registered as in complete_registration/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
    KYC grounds: document expired
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only the administrator runs KYC
- when: verify person
  caller: member domain
  given: the contact of register_contact/case.wants_wallet, at KYC rejected as in reject_kyc/case.administrator_rejects
  request:
    current email: fakepeachy@gmail.com
  then: person verified
  keeps: a trail entry
  because: KYC rejected counts as registered
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, at KYC rejected as in reject_kyc/case.administrator_rejects
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, and a trail entry
  because: a person may be forgotten at every stage
- when: give pseudonym
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: fakepeachy@gmail.com
  then: pseudonym given
  keeps: a trail entry
  because: a contact at KYC accepted has the address
- when: give pseudonym
  caller: fakepeachy@gmail.com
  given: the contact of register_contact/case.wants_wallet, at KYC accepted as in accept_kyc/case.administrator_accepts
  request:
    current email: fakepeachy@gmail.com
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
  caller: fakepeachy@gmail.com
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
  caller: fakepeachy@gmail.com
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
    current email: fakepeachy@gmail.com
  then: pseudonym given
  keeps: a trail entry
  because: a wallet holder has the address
- when: forget contact
  caller: person
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    contact: fakepeachy@gmail.com
  then: contact forgotten
  shows:
    message: The contact is deleted.
  keeps: no contact, a forget request to web_wallet, and a trail entry
  because: a person may be forgotten at every stage
- when: vouch for shopper
  caller: web_shop
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    current email: fakepeachy@gmail.com
  then: shopper vouched for
  keeps: a trail entry
  because: a wallet holder has the address
- when: vouch for shopper
  caller: web_wallet
  given: the contact of register_contact/case.wants_wallet, a wallet holder as in complete_wallet_notice/case.notice_sent
  request:
    current email: fakepeachy@gmail.com
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: each member asks only for its own reference
```
