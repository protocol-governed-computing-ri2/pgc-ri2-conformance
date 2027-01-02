# CR_0 · web_wallet

## Non-authoritative

> web_wallet opens and keeps wallets for people whom web_contacts has registered and KYC has
> accepted. It knows each person only by a financial identity, the User_ID, and web_contacts knows
> who they are and never which wallet they hold.
>
> Enrollment comes first, because every wallet opens under a user. The three wallets of an enrolled
> user open on their own when enrollment announces the user. Staff upkeep, opening another wallet
> and listing the wallets, comes after. Then a person's own wallets, and the forget that follows
> web_contacts'.
>
> ## Problem statement · `web_wallet`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_wallet` | `CR_0`: the domain, its identity and wallet subdomains, enrollment, the three wallets a user holds: ETH, BTC and USD, a person's own list of them, and a forget that closes them | The web_wallet owner | The worker, as the owner's proxy | Owner, at instance 7 |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Enroll user | KYC has accepted a person who asked for a wallet, and web_contacts hands web_wallet a reference that names nobody to anyone but web_contacts. | [CR_0_ENROLL_USER.md](CR_0_ENROLL_USER.md) |
> | Open wallet | The wallet operator opens one more wallet for a user who needs it. | [CR_0_OPEN_WALLET.md](CR_0_OPEN_WALLET.md) |
> | List wallets | The wallet operator sees which wallets exist, by User_ID and never by person. | [CR_0_LIST_WALLETS.md](CR_0_LIST_WALLETS.md) |
> | Open ETH wallet | Every enrolled user needs a ETH wallet, and nobody has to ask for it. | [CR_0_OPEN_ETH_WALLET.md](CR_0_OPEN_ETH_WALLET.md) |
> | Open BTC wallet | Every enrolled user needs a BTC wallet, and nobody has to ask for it. | [CR_0_OPEN_BTC_WALLET.md](CR_0_OPEN_BTC_WALLET.md) |
> | Open USD wallet | Every enrolled user needs a USD wallet, and nobody has to ask for it. | [CR_0_OPEN_USD_WALLET.md](CR_0_OPEN_USD_WALLET.md) |
> | List my wallets | A person who signed in sees their own wallets, and never another person's. | [CR_0_LIST_MY_WALLETS.md](CR_0_LIST_MY_WALLETS.md) |
> | Forget user | When web_contacts forgets a person, web_wallet forgets them too, so no record links the User_ID to them. | [CR_0_FORGET_USER.md](CR_0_FORGET_USER.md) |
> | Close wallets | A forgotten user's wallets close on their own, and nobody has to ask for it. | [CR_0_CLOSE_WALLETS.md](CR_0_CLOSE_WALLETS.md) |
>
> ---
>
> ### Q1 · What is the domain name?
>
> `Q1.1` `web_wallet`
>
> ### Q2 · What is the domain for?
>
> `Q2.1` The requirements, in summary.
>
> 1. `Q2.2` web_wallet opens and keeps wallets for people that web_contacts has registered and KYC
>    has accepted.
> 2. `Q2.3` web_wallet knows each person by a financial identity, the User_ID, and never by who they
>    are. web_contacts knows who they are, and never which wallet they hold.
> 3. `Q2.4` web_contacts alone keeps personal profiles and KYC evidence. web_wallet keeps no name, no
>    email address and no KYC evidence.
> 4. `Q2.5` The identity subdomain gives each wallet user one User_ID. The User_ID is opaque and
>    never changes, and the service works it out from no personal detail.
> 5. `Q2.6` The identity subdomain alone keeps web_contacts' reference for the person, on the user.
>    The wallet subdomain never reads it, and web_contacts never learns the User_ID.
> 6. `Q2.7` One User_ID holds several wallets, each with its own wallet address and kind: ETH for
>    ether, BTC for bitcoin, or USD for US dollars. Enrollment opens one of each kind.
> 7. `Q2.8` An identifier grants no authority. Each call still needs its own authorization.
> 8. `Q2.9` web_wallet pseudonymizes a wallet user. web_contacts can tell which contact a reference
>    names until it forgets the contact, so a User_ID is personal data until then.
>
> `Q2.10` **In short.** When KYC accepts a person who asked for a wallet, web_contacts asks
> web_wallet to enroll them, under web_contacts' own reference for the person. The identity
> subdomain gives the person a User_ID, and the wallet subdomain opens their three wallets under it.
> A person who signed in lists their own wallets. When web_contacts forgets the person, it asks
> web_wallet to forget them too. web_wallet erases its reference for them and closes their wallets,
> and nobody can tie them to a person any more.
>
> `Q2.11` web_wallet claims authority of its own. It keeps people's financial identities, so its
> owner, not the platform's domains authority, decides every change to its rules. web_wallet reads no
> other domain.
>
> `Q2.12` The `web` federation may compose web_wallet. Its manifest lets web_contacts ask web_wallet
> to enroll a person and to forget one, and lets web_wallet ask web_contacts for its reference for a
> signed-in person. No other federation may compose web_wallet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | May the worker add a one-paragraph summary of the requirements? | Q2.10 |
> | C2.2 | What may web_wallet ask of another member? | Q2.12 |
> | C2.3 | What may web_contacts now ask of web_wallet? | Q2.12 |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.1` **Two subdomains.** The identity subdomain keeps the users: each User_ID and its contact
> reference. The wallet subdomain keeps the wallets. Each runs its own workflows, and changes only
> its own records.
>
> | Item | Subdomain | Changes? |
> | --- | --- | --- |
> | `Q6.2` User: the User_ID, which the service assigns, and its stage, active or forgotten | identity | The stage, when web_contacts forgets the person |
> | `Q6.3` The user's contact reference: web_contacts' reference for the person, unique within the service | identity | Erased when web_contacts forgets the person |
> | `Q6.4` No other record ties a User_ID to a person. Only web_contacts can tell which contact a reference names | identity | Never |
> | `Q6.5` Wallet: the wallet address, which the service assigns; the User_ID it opened under; its kind, ETH, BTC or USD; and its stage, open or closed | wallet | The stage, when the wallet closes |
>
> `Q6.6` The wallet subdomain reads a user only to check that the User_ID names an active user, or a
> forgotten one when it closes the wallets. No wallet workflow reads a contact reference.
>
> `Q6.7` **What stays private.** web_wallet keeps no name, email address or KYC evidence. No event
> carries a reference. The events that a user is enrolled and that a user is forgotten carry the
> User_ID alone, and stay inside web_wallet. No reply gives a User_ID or a wallet address. No
> workflow shows a contact reference to anyone.
>
> `Q6.8` **How a record ends.** web_wallet deletes no record. A user starts active, and forget moves
> them to forgotten. A wallet starts open, and closing moves it to closed. Forgotten and closed are
> final. The user and the wallets stay on record under the User_ID, tied to nobody anyone can name.
>
> `Q6.9` **Activity trail.** Each request, answered or refused, adds one entry: who asked, the
> operation, the time, the request identity, the record's identity when there is one, and the
> outcome. The trail keeps each forget request too, admitted or refused.
>
> `Q6.10` **What the platform still shares.** The identity and wallet subdomains share one store, and
> the platform's evidence keeps each request's plain values. The platform ledger closes these gaps
> for every domain alike (Q9.12).
>
> `Q6.19` **Whose wallet it is.** Each wallet belongs to its user: the user is the account that owns
> it. A person who lists their wallets never names a user; the platform finds it. A list under a
> person's account shows only the wallets that account owns. The wallet operator's list shows every
> open wallet. A run an event starts opens each wallet under the user the event carries.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.11` Contact reference | web_contacts' own reference for a person, which it gives web_wallet alone. Only web_contacts can tell which contact it names | The contact id |
> | `Q6.12` User | One enrolled person, as web_wallet knows them. As an input, its User_ID | A contact |
> | `Q6.13` User_ID | The opaque identifier the service assigns a user at enrollment. It never changes | The wallet address |
> | `Q6.15` Wallet | One account a user holds. As an input, its wallet address | The user |
> | `Q6.16` Wallet address | The identifier the service assigns a wallet when it opens | The User_ID |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | Which subdomain keeps which record, and what stays private? | Q6.1 to Q6.10, Q6.19 |
> | C6.2 | Which words could a reader take two ways? | Q6.11 to Q6.18 |
> | C6.3 | Who owns a wallet, and how does a person reach only their own? | Q6.19 |
> | C6.4 | Which stages does a user now pass through? | Q6.8 |
> | C6.5 | Which records does forget write? | Q6.2, Q6.3, Q6.9 |
>
> ### Q5 · When are two the same?
>
> `Q5.2` A request may carry a request identity. When a request arrives again under the same
> identity, the platform repeats the first outcome, and changes nothing. A repeated enrollment
> therefore keeps one User_ID and opens one wallet of each kind. The platform refuses the same
> identity with other input, and refuses a repeat that comes more than 30 days later.
>
> `Q5.3` web_contacts never reuses a contact id, so a person who returns after forget gets a new
> reference and a new User_ID.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C5.1 | When are two users the same, and what of the same request twice? | Q5.1 to Q5.3 |
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` web_contacts, the contacts service | Asks web_wallet to enroll a person KYC accepted, and to forget a person web_contacts forgot | Learn a User_ID or a wallet address |
> | `Q3.2` The wallet operator, one of the support staff | Lists the wallets; opens another wallet for a User_ID; closes a forgotten user's wallets by hand | See a user's contact reference; enroll anyone; close an active user's wallet; open or close a wallet of their own |
>
> `Q3.4` web_contacts reaches web_wallet through a service request, which the platform relays and
> names by its sender. It knows web_contacts by its key. The wallet operator is a role: the owner
> assigns it and revokes it, and a person acts in it only while they hold it.
>
> `Q3.6` A wallet operator never opens or closes a wallet of their own, because nobody decides about
> their own money. Another operator does it.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who calls web_wallet, and who must never reach a reference? | Q3.1 to Q3.6 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.4` **Open the three wallets.** The wallet subdomain hears that the user is enrolled, and
>    opens three wallets under the User_ID, each with a new wallet address: one of kind ETH, one BTC
>    and one USD. Each opens in a run of its own, by an operation of its own: open ETH wallet, open
>    BTC wallet and open USD wallet. Each takes the kind as an optional entry that defaults to its
>    own kind. Each refuses any other kind, for instance with "This operation opens only ETH
>    wallets."
> 2. `Q4.7` **Staff upkeep.**
> 3. `Q4.10` The service refuses a caller who may not perform the operation with "Not authorized."
> 4. `Q4.11` The service keeps each reference and User_ID exactly as given, and compares them exactly.
> 5. `Q4.18` **A wallet opens under a known user.** Before web_wallet opens a wallet, it finds the
>    user the User_ID names. When no active user has it, web_wallet refuses with "No user has this
>    User_ID." and opens nothing. The check covers all four operations that open a wallet. After
>    enrollment it always passes, since the event names the user just enrolled.
>
> `Q4.12` **Values.** The business may change this value without changing the rules above.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.13` Most wallets a list shows | 100 |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | How does enrollment start, what does forget leave, and what does web_contacts hear back? | Q4.1 to Q4.6 |
> | C4.2 | What may the wallet operator do? | Q4.7 to Q4.10, Q4.14 |
> | C4.3 | Which settings may the business change? | Q4.12, Q4.13 |
> | C4.5 | Under which User_ID may a wallet open? | Q4.18 |
> | C4.6 | What does web_wallet erase, and what stays? | Q4.5, Q4.15 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Each successful run announces one event (Q8.5, Q8.7, Q8.8, Q8.20 to Q8.22 and Q8.28 to
> Q8.30). Only web_wallet hears them. Nobody hears that a person listed their wallets, and that
> event carries nothing. A refusal announces nothing.
>
> | Change | Workflow | Plan |
> | --- | --- | --- |
> | `Q7.2` `CR_0` | The nine workflows of Q8.1, Q8.3, Q8.4, Q8.17 to Q8.19 and Q8.2, Q8.26 and Q8.27 | This change |
> | `Q7.3` web_contacts `CR_1` | KYC accepts a person who asked for a wallet, and web_contacts requests an enrollment | web_contacts hears the reply, and keeps it in its trail |
> | `Q7.5` Later | A person opens another wallet themselves | Intended, not committed |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which events does the domain announce, and who picks them up? | Q7.1 to Q7.5 |
> | C7.2 | Does anyone hear a refusal? | Q7.1 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.9` Actor | `DBAC_WEB_CONTACTS` |
> | `Q8.10` Actor | `DBAC_WALLET_OPERATOR` |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflows, events, actors, public names and services? | Q8.1 to Q8.35 |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.1` **Out of scope for `CR_0`:**
>
> - `Q9.2` Personal profiles, KYC and its evidence: web_contacts keeps them, and its `CR_1` brings
>   KYC.
> - `Q9.3` A person opening another wallet themselves: a later change.
> - `Q9.4` A wallet address worked out from a key, holding keys, balances and transactions: a later
>   change. Until then each wallet's address is an opaque account number that the service assigns,
>   and no ether, bitcoin or dollar can reach it. A real ETH or BTC address comes from a key, and the
>   wallet keeps its kind when that change arrives.
> - `Q9.5` What a closed wallet does with money: a later change, once wallets hold money.
> - `Q9.6` A pseudonymous identity for any domain but web_wallet. When a second domain needs one, the
>   identity subdomain becomes a domain of its own, and gives each domain it serves its own User_ID.
> - `Q9.13` Paying web_shop from a wallet: a later change, once web_shop needs it.
> - `Q9.14` Telling web_contacts that the wallets opened, and the wallet notice: a later change,
>   once a request may take a field of the record it is about.
>
> `Q9.7` **Decided in this change:**
>
> - `Q9.8` The service makes each User_ID and each wallet address as a keyed address: the store's
>   counter hashed with web_wallet's secret. It is opaque, and comes from no personal detail. Whoever
>   holds the secret can list them in order, and the platform alone holds it.
> - `Q9.9` web_contacts hears the enrollment's reply, and nothing tells it when the wallets open.
> - `Q9.10` web_wallet claims authority of its own, and the `web` federation may compose it (Q2.11,
>   Q2.12).
> - `Q9.11` A signed-in person reaches their own wallets through web_contacts' reference for them,
>   which the platform resolves to the User_ID before the operation runs (Q3.5).
> - `Q9.12` Today the two subdomains share one store, reader standing covers the whole platform, and
>   the evidence keeps each request's plain values. The platform ledger closes these three gaps for
>   every domain alike, and web_wallet proceeds meanwhile.
>
> `Q9.15` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | Which choices did this change settle, and which wait? | Q9.7 to Q9.12 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` A reference is an opaque value web_contacts gives. The examples use `a1f4e09c` for Bachi
> Peachy and `5c7d2e81` for Bachi, both from the cast in `pgc-ri2-conformance/cast/CAST.json`. No
> example names a person to web_wallet. Bachi holds no wallet. The User_ID `nobody` is one that
> web_wallet never assigns.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which successes and refusals show the rules, with real values? | Q10.1 to Q10.35 |
> | C10.3 | Which successes and refusals show the forget, with real values? | Q10.26 to Q10.29 |
> | C10.4 | Which refusals show the check of the User_ID, with real values? | Q10.30 to Q10.33 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` None.

## Authoritative

### Domain

```yaml
domain: web_wallet
why: web_wallet opens and keeps wallets for people whom KYC accepted, and knows each one only by a User_ID.
owner: the web_wallet owner
owner decides because: web_wallet keeps people's financial identities, so its owner decides every change to its rules.
federation: web
trail read by: the wallet operator
```

### Information model

```yaml
# ---- What values are valid ----

# A kind is one of: ETH, BTC, USD.
# Moat: 8 of the 9 workflows. Its reach beyond them is unknown, because exact words name ETH, BTC, USD too.
Kind:
  category: Definition
  one of:
    word: kind
    values: [ETH, BTC, USD]
  otherwise: "The kind is ETH, BTC or USD."
  examples:
    ETH: a kind
    EUR: not a kind
  from: [Q2.7, Q4.8, Q6.5, Q10.13]

# ---- What we keep, and how it may change ----

# The identity subdomain keeps each user.
# It holds the users, each with its User_ID and web_contacts' reference for the person.
# Moat: every workflow.
Identity subdomain:
  category: Definition
  subdomain:
    subdomain: identity
    keeps: [user]
    holds: the users, each with its User_ID and web_contacts' reference for the person
  from: [Q2.6, Q6.1]

# The wallet subdomain keeps each wallet.
# It holds the wallets each User_ID holds.
# Moat: 7 of the 9 workflows.
Wallet subdomain:
  category: Definition
  subdomain:
    subdomain: wallet
    keeps: [wallet]
    holds: the wallets each User_ID holds
  from: [Q6.1]

# To open a wallet is to bring it to "open".
# Moat: 6 of the 9 workflows.
Open a wallet:
  category: Definition
  means:
    verb: open
    record: wallet
    stage: open
  from: [Q6.8]

# To close a wallet is to bring it to "closed".
# Moat: 5 of the 9 workflows.
Close a wallet:
  category: Definition
  means:
    verb: close
    record: wallet
    stage: closed
  from: [Q6.8, Q6.18]

# We keep each user under a User_ID, which we give and which never changes.
# It is at "active" or "forgotten", and "forgotten" is final.
# It starts at "active", and may move from "active" to "forgotten".
# Moat: every workflow.
User:
  category: Definition
  kept:
    record: user
    under: User_ID
    stages: [active, forgotten]
    starts at: active
    moves:
      active: [forgotten]
    fields:
      reference: {is: text, always there: until it is erased, personal: person link, names: a person}
  from: [Q2.5, Q4.11, Q6.2, Q6.3, Q6.8, Q6.13]

# We keep each wallet under a wallet address, which we give and which never changes. It belongs to its user.
# It is at "open" or "closed", and "closed" is final.
# It starts at "open", and may move from "open" to "closed".
# Moat: 8 of the 9 workflows.
Wallet:
  category: Definition
  kept:
    record: wallet
    under: wallet address
    belongs to: user
    stages: [open, closed]
    starts at: open
    moves:
      open: [closed]
    fields:
      user: {is: a user, always there: "yes"}
      kind: {is: a kind, always there: "yes"}
  from: [Q2.7, Q6.5, Q6.8, Q6.16, Q6.19]

# ---- What is always true of it ----

# Two users must never hold the same reference.
# Moat: Enroll user.
One user for each person:
  category: Constraint
  unique:
    record: user
    field: reference
  otherwise: "This person is already enrolled."
  because: each person holds one User_ID
  examples:
    web_contacts enrolls a1f4e09c again: refused
    a1f4e09c once more, after its user was forgotten: allowed, because no user holds it any more
  from: [Q4.2, Q5.1, Q10.3]

# We must never delete a record.
# Moat: every workflow.
No record is deleted:
  category: Constraint
  never deleted:
    what: a record
  from: [Q6.8]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The wallet card shows: wallet address, kind, user.
# Moat: List wallets.
Wallet card:
  category: Definition
  shows:
    card: wallet card
    fields: [wallet address, kind, user]
  from: [Q4.9]

# The own wallet card shows: kind, stage.
# Moat: List my wallets.
Own wallet card:
  category: Definition
  shows:
    card: own wallet card
    fields: [kind, stage]
  from: [Q4.16]

# web_contacts is another domain.
# We know web_contacts by its key.
# That lasts one message.
# Moat: 2 of the 9 workflows.
web_contacts:
  category: Definition
  known:
    who: web_contacts
    as: another domain
    by: its key
    lasts: one message
  from: [Q3.1, Q3.4]

# The wallet operator is a role.
# We know the wallet operator by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: 6 of the 9 workflows.
Wallet operator:
  category: Definition
  known:
    who: the wallet operator
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.2, Q3.4]

# A person is somebody who signed in.
# We know a person by the reference that web_contacts gives.
# That lasts one request. The platform asks web_contacts each time.
# Moat: List my wallets.
Person:
  category: Definition
  known:
    who: a person
    as: somebody who signed in
    by: the reference that web_contacts gives
    lasts: one request. The platform asks web_contacts each time
  from: [Q3.3, Q3.5, Q9.11]

# ---- What is always true ----

# A list must never show more than 100 wallets.
# Moat: 2 of the 9 workflows.
Most wallets in a list:
  category: Constraint
  list limit:
    number: "100"
    record: wallet
  from: [Q4.13]

# An announcement must never carry a user's reference.
# Moat: every workflow.
No reference in an announcement:
  category: Constraint
  never announced:
    record: user
    field: reference
  because: whoever holds it could link a wallet to a person
  from: [Q6.7]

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
  from: [Q4.10]

# Nobody may open a wallet or close a wallet for themselves.
# Moat: 5 of the 9 workflows.
Nobody opens or closes their own wallet:
  category: Ban
  nobody may:
    acts: [open a wallet, close a wallet]
    for: themselves
  otherwise: "You may not open or close a wallet of your own. Ask another wallet operator."
  because: nobody decides about their own money
  examples:
    a wallet operator opens an ETH wallet for the user they are: refused
    a wallet operator closes the wallets of a forgotten user: allowed, because nobody can tell whose they were
  from: [Q3.6, Q4.8, Q4.14, Q10.34]

# Nobody may see a user's reference.
# Moat: every workflow.
Nobody sees a contact reference:
  category: Ban
  nobody may see:
    record: user
    field: reference
  because: whoever holds it could link a wallet to a person
  from: [Q2.6, Q6.7]

# ---- What must follow ----

# When "user enrolled" is announced, we must open a wallet for each kind within a day.
# Moat: 4 of the 9 workflows.
First wallet of each kind:
  category: Duty
  when:
    event: user enrolled
    who: we
    action: open a wallet
    for each: kind
    time: a day
  otherwise: the wallet operator
  because: enrollment opens one wallet of each kind
  examples:
    ETH and BTC open, and USD fails: the USD wallet stays owed, until the wallet operator opens it
    the user is forgotten first: nothing is owed any more
  from: [Q2.7, Q4.4, Q10.2]

# ---- What we trust ----

# To know a person, we trust that web_contacts names the right person.
# We look again when web_contacts changes how it knows people.
# Moat: everything that rests on it. No workflow can check it.
web_contacts names the right person:
  category: Trust
  trust:
    to know: a person
    what: web_contacts names the right person
    moment: web_contacts changes how it knows people
  because: web_contacts proves an address with a mailed link, and one contact holds each address
  from: [Q3.5]

# To know web_contacts, we trust that only the member holds its key, and a platform that runs both members names each sender truthfully.
# We look again when somebody else runs the platform of a member.
# Moat: everything that rests on it. No workflow can check it.
Only the member holds its key:
  category: Trust
  trust:
    to know: web_contacts
    what: only the member holds its key, and a platform that runs both members names each sender truthfully
    moment: somebody else runs the platform of a member
  because: >-
    the key signs every message and every answer between two platforms. When one platform runs both members, it reads
    the message from the sender's own store
  from: [Q3.4]

# To know the wallet operator, we trust that only the person opens mail sent to their address.
# We look again when wallets hold money.
# Moat: everything that rests on it. No workflow can check it.
Only the person reads their mail:
  category: Trust
  trust:
    to know: the wallet operator
    what: only the person opens mail sent to their address
    moment: wallets hold money
  because: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
  from: [Q3.4]
```

### Where test cases start

```yaml
starts:
  no users:
    given: web_wallet knows nobody
  enrolled:
    after: [enroll_user/case.enrolls]
    given: the person under a1f4e09c is enrolled, and holds an ETH, a BTC and a USD wallet
  two users:
    after: [enroll_user/case.enrolls, enroll_user/case.second_person]
    given: the people under a1f4e09c and 5c7d2e81 are enrolled, and each holds an ETH, a BTC and a USD wallet
  forgotten:
    after: [enroll_user/case.enrolls, forget_user/case.forgets]
    given: the person under a1f4e09c was enrolled and then forgotten, so their three wallets are closed
```
