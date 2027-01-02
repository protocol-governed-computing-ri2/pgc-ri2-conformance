# CR_1 · web_contacts

## Non-authoritative

> CR_1 adds the wallet and shop paths of the `web` federation. The contacts administrator accepts or
> rejects KYC for a registered person. On acceptance web_contacts asks web_wallet to enroll the person.
> Once web_wallet opens their wallets, web_contacts asks web_mail_client to tell them, and the sent
> notice makes them a wallet holder. web_contacts then vouches for them to web_shop.
>
> Forgetting now reaches every member that knows a person, and proves that it did. web_contacts erases
> the contact, asks web_wallet and web_shop to forget the person, and keeps each request on record until
> the member answers. When an answer is late, the contacts administrator sees it.
>
> This change holds only what it changes: the tools compose it with CR_0 into the full package.
>
> ## Problem statement · `web_contacts`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_contacts` | `CR_1`: the wallet and shop paths. The contacts administrator decides KYC, web_wallet enrolls the person, web_mail_client tells them, and web_contacts vouches for them to web_shop. A forget reaches web_wallet and web_shop | The web_contacts owner | The worker, as the owner's proxy | Owner, at instance 7 |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Accept KYC | The administrator accepts KYC, and web_wallet enrolls the person. | [CR_1_ACCEPT_KYC.md](CR_1_ACCEPT_KYC.md) |
> | Reject KYC | The administrator rejects KYC, and web_wallet hears nothing. | [CR_1_REJECT_KYC.md](CR_1_REJECT_KYC.md) |
> | Give pseudonym | web_wallet learns only its own reference for a signed-in person. | [CR_1_GIVE_PSEUDONYM.md](CR_1_GIVE_PSEUDONYM.md) |
> | Request wallet notice | web_wallet's enrollment starts the wallet notice. | [CR_1_REQUEST_WALLET_NOTICE.md](CR_1_REQUEST_WALLET_NOTICE.md) |
> | Complete wallet notice | A sent wallet notice makes a wallet holder. | [CR_1_COMPLETE_WALLET_NOTICE.md](CR_1_COMPLETE_WALLET_NOTICE.md) |
> | List contacts | The list shows the KYC and wallet stages. | [CR_1_LIST_CONTACTS.md](CR_1_LIST_CONTACTS.md) |
> | Verify person | A KYC decision keeps the person registered for other members. | [CR_1_VERIFY_PERSON.md](CR_1_VERIFY_PERSON.md) |
> | Confirm contact email | CR_0 lets a person confirm a new address while their contact stands at registered. | [CR_1_CONFIRM_CONTACT_EMAIL.md](CR_1_CONFIRM_CONTACT_EMAIL.md) |
> | Forget contact | A forget now reaches every member that keeps a record about the person. | [CR_1_FORGET_CONTACT.md](CR_1_FORGET_CONTACT.md) |
> | Ask web_wallet to forget | web_wallet keeps a record under web_contacts' reference for the person, so it must forget them too. | [CR_1_ASK_WEB_WALLET_TO_FORGET.md](CR_1_ASK_WEB_WALLET_TO_FORGET.md) |
> | Ask web_shop to forget | web_shop keeps a record under web_contacts' reference for the person, so it must forget them too. | [CR_1_ASK_WEB_SHOP_TO_FORGET.md](CR_1_ASK_WEB_SHOP_TO_FORGET.md) |
> | Settle forget request | A member's answer closes the request, early or late. | [CR_1_SETTLE_FORGET_REQUEST.md](CR_1_SETTLE_FORGET_REQUEST.md) |
> | Mark forget request overdue | A missing answer must show, so somebody follows it up. | [CR_1_MARK_FORGET_REQUEST_OVERDUE.md](CR_1_MARK_FORGET_REQUEST_OVERDUE.md) |
> | List forget requests | The administrator sees which members still owe an answer. | [CR_1_LIST_FORGET_REQUESTS.md](CR_1_LIST_FORGET_REQUESTS.md) |
> | Give address | The wallet notice gets its address the same way. | [CR_1_GIVE_ADDRESS.md](CR_1_GIVE_ADDRESS.md) |
> | Vouch for shopper | web_shop learns only its own reference for a wallet holder. | [CR_1_VOUCH_FOR_SHOPPER.md](CR_1_VOUCH_FOR_SHOPPER.md) |
>
> ---
>
> ### Q2 · What is the domain for?
>
> `Q2.1` The `web` federation's manifest now also lets web_contacts ask web_wallet to enroll a
> person.
>
> `Q2.2` The `web` federation's manifest now also lets web_wallet ask web_contacts for its
> reference for a signed-in person.
>
> `Q2.3` The `web` federation's manifest now also lets web_contacts ask web_mail_client for a wallet
> notice, and ask web_wallet and web_shop to forget a person.
>
> `Q2.4` The `web` federation's manifest now also lets web_shop ask web_contacts to vouch for a
> signed-in person.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | Which members may web_contacts ask, under which federation? | Q2.1 |
> | C2.2 | Which members may ask web_contacts, under which federation? | Q2.2 |
> | C2.3 | What may web_contacts now ask of the other members? | Q2.3 |
> | C2.4 | Which member may now ask web_contacts, and for what? | Q2.4 |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.2` web_wallet knows the person only by web_contacts' reference for it, which differs from
>    web_mail_client's. Only web_contacts can tell which contact a reference names.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.4` KYC grounds | A short note of what the KYC review checked. The evidence itself stays outside the service | The KYC evidence |
>
> 1. `Q6.9` The contact's stage gains two values, wallet notice pending and wallet holder. A wallet
>    notice request holds only web_contacts' reference for the person.
> 2. `Q6.10` The request a member gets to forget a person holds only that member's own reference for
>    them.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.11` Stage | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or forgotten | Where a forget request stands |
> | `Q6.12` Wallet holder | A contact whose wallets web_wallet opened, and whom the wallet notice reached | A User_ID |
>
> `Q6.14` A forget request holds the contact id of the forgotten person, the member's name and its
> stage, and no personal detail.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.17` Forget request | web_contacts' record of asking one member to forget one person | A person's own request to be forgotten |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | What does the contact keep from KYC, and does forget reach web_wallet? | Q4.18, Q6.1, Q6.2, Q6.4, Q6.11 |
> | C6.2 | What does the contact keep from a rejection, and what does a pseudonym reveal? | Q6.5, Q6.6, Q6.8, Q6.11 |
> | C6.3 | Which stages are new, and what do the new requests hold? | Q6.9 to Q6.12 |
>
> ### Q3 · Who takes part?
>
> `Q3.5` The contacts administrator lists the forget requests that wait, and answers for each
> missing reply.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.4` KYC accepted counts as registered for other members, which verify the person, and for
>    forget. The list shows the stage. Changing the current email still starts from registered.
> 2. `Q4.8` KYC rejected counts as registered for other members, which verify the person, and for
>    forget. The list shows the stage.
> 3. `Q4.11` Only the contacts administrator rejects KYC, and only web_wallet asks for a pseudonym.
>    web_contacts refuses anyone else with "Not authorized."
> 4. `Q4.16` Only web_wallet's reply requests the wallet notice, and only web_mail_client's reply
>    completes it. web_contacts refuses anyone else with "Not authorized."
> 5. `Q4.17` A person at wallet notice pending or wallet holder still counts as registered for other
>    members, for forget and for the pseudonym web_wallet asks for. The list shows the stage.
> 6. `Q4.18` **Forget reaches web_wallet and web_shop.** When web_contacts forgets a contact, it
>    asks web_wallet and web_shop to forget the person, each under its own reference for them, and
>    each in a run of its own. Each member answers settled, whether or not it knew the person.
>    web_contacts keeps the reply in its trail.
>
> `Q4.24` **Your own KYC.** The contacts administrator never accepts or rejects their own KYC,
> because nobody decides about themselves. They read "You may not decide your own KYC. Ask another
> administrator."
>
> `Q4.26` **A request on record.** web_contacts keeps a forget request for each member it asks:
> asked, settled or overdue. The member's reply "settled" settles it.
>
> `Q4.27` **A late answer.** A request with no answer after one day is overdue. A late answer still
> settles it. A member that refuses has not settled it, so the request keeps waiting.
>
> `Q4.28` **The administrator answers for a missing reply.** They list the requests that wait, at
> most 100, each with its contact id, member and stage. They may ask the member again. They may
> settle a request by hand, once the member's owner confirms that the member forgot the person. They
> may mark one overdue sooner.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | Who accepts KYC, and what does web_wallet hear? | Q4.1 to Q4.3, Q4.6 |
> | C4.2 | What does KYC accepted change for the other operations, and what of a rejected applicant? | Q4.4, Q4.7, Q4.8 |
> | C4.3 | What happens when KYC fails, and what does it change elsewhere? | Q4.7, Q4.8 |
> | C4.4 | How does web_wallet learn who a signed-in person is, and what does it learn? | Q4.9 to Q4.11 |
> | C4.5 | What happens after web_wallet opens a person's wallets? | Q4.12 to Q4.15 |
> | C4.6 | Who starts and completes the wallet notice? | Q4.16 |
> | C4.7 | What do the new stages change elsewhere, and what does forget now ask? | Q4.17, Q4.18 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.2` Reject KYC announces "KYC rejected", which carries the contact. Give pseudonym announces
> "pseudonym given", which carries nothing. Nobody hears either yet.
>
> `Q7.3` Request wallet notice announces "wallet notice requested", and complete wallet notice
> announces "wallet notice sent". Each carries the contact. Nobody hears either yet.
>
> `Q7.5` The event "contact forgotten" starts the requests to web_wallet and web_shop. Nobody hears
> the events of the forget requests.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.2 | Which events does the change announce, and who hears them? | Q7.2 |
> | C7.3 | Which events does the change announce, and who hears them? | Q7.3 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.11` Actor | `DBAC_WEB_WALLET` |
> | `Q8.21` Actor | `DBAC_WEB_SHOP` |
> | `Q8.24` Workflows | `DBWF_ASK_WEB_WALLET_TO_FORGET`, `DBWF_ASK_WEB_SHOP_TO_FORGET`, `DBWF_SETTLE_FORGET_REQUEST`, `DBWF_MARK_FORGET_REQUEST_OVERDUE`, `DBWF_LIST_FORGET_REQUESTS` |
> | `Q8.25` Events | "web_wallet asked", "web_shop asked", "forget request settled", "forget request overdue", "forget requests listed" |
> | `Q8.26` Public names | `contacts.<operation>` of the same words |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.2 | What does the business call the workflows, events, public names, actor and service? | Q8.5 to Q8.12 |
> | C8.3 | What does the business call the workflows, events and public names? | Q8.13 to Q8.18 |
> | C8.4 | What does the business call the workflow, event, actor, public name and service? | Q8.19 to Q8.23 |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.6` **Not decided yet:** nothing.
>
> `Q9.13` **Not decided yet:** nothing.
>
> `Q9.14` **Out of scope, in instance 7's `CR_5`:**
>
> - `Q9.15` Sending the wallet notice again after a reply other than "notice sent": a later change.
>   Until then the contact stays at wallet notice pending, and the administrator sees it in the
>   list.
> - `Q9.16` A check that the person chose a wallet before KYC: a later change, once a guard compares
>   a field with a fixed value. Until then the administrator accepts KYC only for a person whose web
>   wallet choice is Yes, as the list shows.
> - `Q9.17` Changing the current email after a KYC decision: a later change, once one change may keep
>   each stage it leaves.
>
> `Q9.19` **Not decided yet:** nothing.
>
> `Q9.22` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_3 leave out, and what did the owner decide? | Q9.6, Q9.16, Q9.17 |
> | C9.2 | What does CR_4 leave out, and what did the owner decide? | Q9.13, Q9.16, Q9.17 |
> | C9.3 | What does CR_5 leave out, and what did the owner decide? | Q9.14 to Q9.17, Q9.19 |
> | C9.4 | What does CR_6 leave out? | Q9.22 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` The examples use the cast of `CR_0`.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which successes and refusals show KYC acceptance, with real values? | Q10.1 to Q10.5 |
> | C10.2 | Which successes and refusals show the rejection and the pseudonym, with real values? | Q10.6 to Q10.12 |
> | C10.3 | Which successes and refusals show the wallet notice and the forget, with real values? | Q10.13 to Q10.20 |

## Authoritative

### Domain

```yaml
domain: web_contacts
```

### Information model

```yaml
# ---- What we keep, and how it may change ----

# The contacts subdomain keeps each contact and forget request.
# It holds who the registered people are, and how to reach them.
# Moat: every workflow.
Contacts subdomain:
  category: Definition
  subdomain:
    subdomain: contacts
    keeps: [contact, forget request]
    holds: who the registered people are, and how to reach them
  from: [Q6.14]

# To accept KYC for a contact is to bring it to "KYC accepted".
# Moat: 2 of the 24 workflows.
Accept KYC:
  category: Definition
  means:
    verb: accept KYC for
    record: contact
    stage: KYC accepted
  from: [Q4.1, Q6.1]

# To reject KYC for a contact is to bring it to "KYC rejected".
# Moat: 2 of the 24 workflows.
Reject KYC:
  category: Definition
  means:
    verb: reject KYC for
    record: contact
    stage: KYC rejected
  from: [Q4.7, Q6.5]

# We keep each contact under a contact id, which we give and which never changes.
# It is at "awaiting notice", "registered", "notice failed", "notice uncertain", "KYC accepted", "KYC rejected", "wallet notice pending", "wallet holder" or "forgotten", and "forgotten" is final.
# It starts at "awaiting notice", and may move from "awaiting notice" to "registered", "notice failed" or "notice uncertain"; from "notice failed" to "awaiting notice"; from "notice uncertain" to "notice failed"; from "registered" to "KYC accepted" or "KYC rejected"; from "KYC accepted" to "wallet notice pending"; from "wallet notice pending" to "wallet holder"; from any other stage to "forgotten".
# Moat: 21 of the 24 workflows.
Contact:
  category: Definition
  kept:
    record: contact
    under: contact id
    stages: [awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder, forgotten]
    starts at: awaiting notice
    moves:
      awaiting notice: [registered, notice failed, notice uncertain]
      notice failed: [awaiting notice]
      notice uncertain: [notice failed]
      registered: [KYC accepted, KYC rejected]
      KYC accepted: [wallet notice pending]
      wallet notice pending: [wallet holder]
      any other stage: [forgotten]
    fields:
      first name: {is: a name, always there: until it is erased, personal: names}
      middle name: {is: a name, always there: "no", personal: names}
      last name: {is: a name, always there: "no", personal: names}
      current email:
        is: an email address
        always there: until it is erased
        personal: contact details
        names: a person
      registration email:
        is: an email address
        always there: until it is erased
        personal: contact details
        names: a person
      waiting email: {is: an email address, always there: "no", personal: contact details}
      web wallet: {is: yes or no, always there: "yes"}
      KYC grounds: {is: text, always there: "no", personal: identity check}
      wallet address: {is: text, always there: "no", personal: wallet link}
  from: [Q6.4, Q6.9, Q6.11, Q6.12]

# We keep each forget request under a forget request id, which we give and which never changes.
# It is at "asked", "overdue" or "settled", and "settled" is final.
# It starts at "asked", and may move from "asked" to "overdue" or "settled"; from "overdue" to "settled".
# Moat: 5 of the 24 workflows.
Forget request:
  category: Definition
  kept:
    record: forget request
    under: forget request id
    stages: [asked, overdue, settled]
    starts at: asked
    moves:
      asked: [overdue, settled]
      overdue: [settled]
    fields:
      contact: {is: a contact, always there: "yes"}
      member: {is: text, always there: "yes"}
  from: [Q4.26, Q6.14, Q6.17]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The forget request card shows: contact, member, stage.
# Moat: List forget requests.
Forget request card:
  category: Definition
  shows:
    card: forget request card
    fields: [contact, member, stage]
  from: [Q4.28]

# web_wallet is another domain.
# We know web_wallet by its key.
# That lasts one message.
# Moat: 4 of the 24 workflows.
web_wallet:
  category: Definition
  known:
    who: web_wallet
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.1, Q3.2]

# web_shop is another domain.
# We know web_shop by its key.
# That lasts one message.
# Moat: 2 of the 24 workflows.
web_shop:
  category: Definition
  known:
    who: web_shop
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.3, Q3.4]

# ---- What is always true ----

# A list must never show more than 100 forget requests.
# Moat: List forget requests.
Longest list of forget requests:
  category: Constraint
  list limit:
    number: "100"
    record: forget request
  from: [Q4.28]

# ---- What nobody may do or see ----

# Nobody may accept KYC for a contact or reject KYC for a contact for themselves.
# Moat: 2 of the 24 workflows.
Nobody decides their own KYC:
  category: Ban
  nobody may:
    acts: [accept KYC for a contact, reject KYC for a contact]
    for: themselves
  otherwise: "You may not decide your own KYC. Ask another administrator."
  because: nobody decides about themselves
  examples:
    Bhash Ganti accepts KYC for their own contact: refused
    a contact whose waiting email is the administrator's address: not the administrator's own, so they may decide
  from: [Q4.24]

# ---- What we trust ----

# To know web_fun, web_mail_client, web_wallet and web_shop, we trust that only the member holds its key, and a platform that runs both members names each sender truthfully.
# We look again when somebody else runs the platform of a member.
# Moat: everything that rests on it. No workflow can check it.
Only the member holds its key:
  category: Trust
  trust:
    to know: [web_fun, web_mail_client, web_wallet, web_shop]
    what: only the member holds its key, and a platform that runs both members names each sender truthfully
    moment: somebody else runs the platform of a member
  because: >-
    the key signs every message and every answer between two platforms. When one platform runs both members, it reads
    the message from the sender's own store
```

### Where test cases start

```yaml
starts:
  administrator contact:
    after: [register_contact/case.administrator_registers]
    given: Bhash Ganti, the administrator, registered like any other person
  KYC accepted:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, accept_kyc/case.administrator_accepts]
    given: Bachi Peachy is registered, and the administrator accepted her KYC
  KYC rejected:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, reject_kyc/case.administrator_rejects]
    given: Bachi Peachy is registered, and the administrator rejected her KYC
  wallet notice pending:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, accept_kyc/case.administrator_accepts, request_wallet_notice/case.user_enrolled]
    given: web_wallet enrolled Bachi Peachy, and her wallet notice is on its way
  wallet holder:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, accept_kyc/case.administrator_accepts, request_wallet_notice/case.user_enrolled, complete_wallet_notice/case.notice_sent]
    given: Bachi Peachy holds wallets, and knows it
  forgotten:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets]
    given: Bachi Peachy is forgotten, and one request waits at each member
  forget asked:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets, ask_web_wallet_to_forget/case.asks_again]
    given: Bachi Peachy is forgotten, and the administrator asked web_wallet again
  forget settled:
    after: [register_contact/case.wants_wallet, complete_registration/case.notice_sent, forget_contact/case.person_forgets, ask_web_wallet_to_forget/case.asks_again, settle_forget_request/case.settles]
    given: Bachi Peachy is forgotten, and the administrator settled the request that they made again
```
