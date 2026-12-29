# CR_0 Contract · web_wallet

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
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
>
> ## Problem statement · `web_wallet`
>
> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.
>
> | Domain | Change | Workflow | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_wallet` | `CR_0`: the domain, its identity and wallet subdomains, enrollment, the three wallets a user holds: ETH, BTC and USD, a person's own list of them, and a forget that closes them | `DBWF_ENROLL_USER`, `DBWF_OPEN_WALLET`, `DBWF_OPEN_ETH_WALLET`, `DBWF_OPEN_BTC_WALLET`, `DBWF_OPEN_USD_WALLET`, `DBWF_LIST_WALLETS`, `DBWF_LIST_MY_WALLETS`, `DBWF_FORGET_USER`, `DBWF_CLOSE_WALLETS` | The worker, as the owner's proxy | Owner, at instance 7 |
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
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` web_contacts, the contacts service | Asks web_wallet to enroll a person KYC accepted, and to forget a person web_contacts forgot | Learn a User_ID or a wallet address |
> | `Q3.2` The wallet operator, one of the support staff | Lists the wallets; opens another wallet for a User_ID; closes a forgotten user's wallets by hand | See a user's contact reference; enroll anyone; close an active user's wallet; open or close a wallet of their own |
> | `Q3.3` A person who holds wallets | Lists their own wallets | See another person's wallets, or learn which contact a reference names |
>
> `Q3.4` web_contacts reaches web_wallet through a service request, which the platform relays and
> names by its sender. It knows web_contacts by its key. The wallet operator is a role: the owner
> assigns it and revokes it, and a person acts in it only while they hold it.
>
> `Q3.5` A person signs in once, with a link mailed to their address. When they open web_wallet's
> pages, the platform asks web_contacts for web_wallet's reference for them, and web_wallet sees
> them only under that reference. web_wallet never learns their name or email address.
>
> `Q3.6` A wallet operator never opens or closes a wallet of their own, because nobody decides about
> their own money. Another operator does it.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who calls web_wallet, and who must never reach a reference? | Q3.1 to Q3.6 |
> | C3.2 | Who sees their own wallets, and how does web_wallet know them? | Q3.3, Q3.5 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Enroll.** KYC accepts a person who asked for a wallet. web_contacts then asks web_wallet
>    to enroll them. The request holds one field, the reference: web_contacts' own reference for the
>    person, which no other member shares.
> 2. `Q4.2` The identity subdomain checks that no user holds the reference (Q5.1). If one
>    does, it refuses with "This person is already enrolled.", and announces nothing.
> 3. `Q4.3` Otherwise it creates a user with a new User_ID, and the user keeps the reference. It
>    announces that the user is enrolled, with the User_ID alone. Its reply to web_contacts gives
>    the outcome and nothing else.
> 4. `Q4.4` **Open the three wallets.** The wallet subdomain hears that the user is enrolled, and
>    opens three wallets under the User_ID, each with a new wallet address: one of kind ETH, one BTC
>    and one USD. Each opens in a run of its own, by an operation of its own: open ETH wallet, open
>    BTC wallet and open USD wallet. Each takes the kind as an optional entry that defaults to its
>    own kind. Each refuses any other kind, for instance with "This operation opens only ETH
>    wallets."
> 5. `Q4.5` **Forget.** When web_contacts forgets a person, it asks web_wallet to forget them. The
>    request holds web_contacts' own reference for the person, and nothing else. The platform finds
>    the user whose contact reference matches. web_wallet erases the reference and moves the user to
>    forgotten. Nobody can then link the User_ID to the person.
> 6. `Q4.6` web_wallet replies "settled", whether or not it knew the person: nothing here names them
>    any more. A repeated request gets the same answer. It refuses anyone but web_contacts with "Not
>    authorized." The reply gives the outcome only.
> 7. `Q4.7` **Staff upkeep.**
>
>    | Operation | Who | What happens | Refused when, and what the caller is told |
>    | --- | --- | --- | --- |
>    | `Q4.8` Open wallet | The wallet operator, for a User_ID and a kind | The wallet subdomain opens another wallet of that kind under the User_ID, with a new wallet address. It announces that the wallet is open | The kind is none of ETH, BTC and USD: "The kind is ETH, BTC or USD." No active user has the User_ID: "No user has this User_ID." The wallet would be the operator's own: "You may not open or close a wallet of your own. Ask another wallet operator." See also Q4.10 |
>    | `Q4.9` List wallets | The wallet operator | The service shows the open wallets of the User_ID the operator gives, or every open wallet when they give none: at most 100, in the order they opened, each with its wallet address, kind and User_ID. It announces that the wallets are listed | See Q4.10 |
>    | `Q4.14` Close wallets | The wallet operator, for the User_ID of a forgotten user, when the wallets did not close on their own (Q4.15) | The wallet subdomain closes every open wallet under the User_ID | No forgotten user has the User_ID: "No forgotten user has this User_ID." The wallets are the operator's own, as for Q4.8. See also Q4.10 |
>
> 8. `Q4.10` The service refuses a caller who may not perform the operation with "Not authorized."
> 9. `Q4.11` The service keeps each reference and User_ID exactly as given, and compares them exactly.
> 10. `Q4.15` **Close the wallets.** The wallet subdomain hears that a user is forgotten, and closes
>     every wallet the user holds, all at once. No wallet opens under that User_ID again.
> 11. `Q4.16` **List my wallets.** A person who signed in lists their wallets. The platform finds
>     the person's user by the reference web_wallet sees, and the list shows only the open wallets
>     that user holds: at most 100, in the order they opened, each with its kind and stage. The
>     person may ask for one kind. The wallet subdomain reads only wallets. The platform resolves
>     the person to their user through the identity subdomain's record before the operation runs, so
>     no wallet workflow reads a reference.
> 12. `Q4.17` A person whose reference names no user is refused with "Not authorized." So is anyone
>     else who is not a person: the wallet operator and web_contacts.
> 13. `Q4.18` **A wallet opens under a known user.** Before web_wallet opens a wallet, it finds the
>     user the User_ID names. When no active user has it, web_wallet refuses with "No user has this
>     User_ID." and opens nothing. The check covers all four operations that open a wallet. After
>     enrollment it always passes, since the event names the user just enrolled.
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
> | C4.4 | What does a person see, and who is refused? | Q4.16, Q4.17 |
> | C4.5 | Under which User_ID may a wallet open? | Q4.18 |
> | C4.6 | What does web_wallet erase, and what stays? | Q4.5, Q4.15 |
> | C4.7 | Who may ask it to forget, and what does the reply give? | Q4.6 |
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two users are the same person when their contact references match exactly. The service
> refuses a second user for a reference, so each person holds one User_ID.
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
> | `Q6.14` Enroll | Create a user, with a new User_ID, for web_contacts' reference | Open a wallet |
> | `Q6.15` Wallet | One account a user holds. As an input, its wallet address | The user |
> | `Q6.16` Wallet address | The identifier the service assigns a wallet when it opens | The User_ID |
> | `Q6.17` Forget | web_contacts forgets a person and asks web_wallet to forget them. web_wallet erases its reference for the person and closes their wallets | Delete a user |
> | `Q6.18` Close | End a wallet for good. It stays on record, and no list shows it | Delete a wallet |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | Which subdomain keeps which record, and what stays private? | Q6.1 to Q6.10, Q6.19 |
> | C6.2 | Which words could a reader take two ways? | Q6.11 to Q6.18 |
> | C6.3 | Who owns a wallet, and how does a person reach only their own? | Q6.19 |
> | C6.4 | Which stages does a user now pass through? | Q6.8 |
> | C6.5 | Which records does forget write? | Q6.2, Q6.3, Q6.9 |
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
> | Kind | Name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_ENROLL_USER` |
> | `Q8.2` Workflow | `DBWF_LIST_MY_WALLETS` |
> | `Q8.3` Workflow | `DBWF_OPEN_WALLET` |
> | `Q8.4` Workflow | `DBWF_LIST_WALLETS` |
> | `Q8.5` Event | user enrolled |
> | `Q8.7` Event | wallet opened |
> | `Q8.8` Event | wallets listed |
> | `Q8.9` Actor | `DBAC_WEB_CONTACTS` |
> | `Q8.10` Actor | `DBAC_WALLET_OPERATOR` |
> | `Q8.11` Public name | `wallet.enroll` |
> | `Q8.13` Public name | `wallet.open` |
> | `Q8.14` Public name | `wallet.list` |
> | `Q8.15` Service | `enroll` |
> | `Q8.17` Workflow | `DBWF_OPEN_ETH_WALLET` |
> | `Q8.18` Workflow | `DBWF_OPEN_BTC_WALLET` |
> | `Q8.19` Workflow | `DBWF_OPEN_USD_WALLET` |
> | `Q8.20` Event | ETH wallet opened |
> | `Q8.21` Event | BTC wallet opened |
> | `Q8.22` Event | USD wallet opened |
> | `Q8.23` Public name | `wallet.open_eth` |
> | `Q8.24` Public name | `wallet.open_btc` |
> | `Q8.25` Public name | `wallet.open_usd` |
> | `Q8.26` Workflow | `DBWF_FORGET_USER` |
> | `Q8.27` Workflow | `DBWF_CLOSE_WALLETS` |
> | `Q8.28` Event | my wallets listed |
> | `Q8.29` Event | settled |
> | `Q8.30` Event | wallets closed |
> | `Q8.31` Actor | `DBAC_PERSON` |
> | `Q8.32` Public name | `wallet.my_wallets` |
> | `Q8.33` Public name | `wallet.forget` |
> | `Q8.34` Public name | `wallet.close_wallets` |
> | `Q8.35` Service | `forget`, which web_wallet serves |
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
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.2` No users | web_contacts enrolls `a1f4e09c` | Enrolled under a new User_ID; three wallets open under it, ETH, BTC and USD | This change |
> | `Q10.3` `a1f4e09c` enrolled | web_contacts enrolls `a1f4e09c` again | Refused: "This person is already enrolled." No second wallet | This change |
> | `Q10.4` No users | The wallet operator enrolls `a1f4e09c` | Refused: "Not authorized." | This change |
> | `Q10.8` `a1f4e09c` enrolled | The wallet operator opens another ETH wallet for its User_ID | Opened; the User_ID holds four wallets | This change |
> | `Q10.10` `a1f4e09c` enrolled | web_contacts opens a wallet for its User_ID | Refused: "Not authorized." | This change |
> | `Q10.11` `a1f4e09c` enrolled | The wallet operator lists the wallets | Three wallets, each with its kind and User_ID | This change |
> | `Q10.12` `a1f4e09c` enrolled | web_contacts lists the wallets | Refused: "Not authorized." | This change |
> | `Q10.13` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind EUR for its User_ID | Refused: "The kind is ETH, BTC or USD." | This change |
> | `Q10.14` `a1f4e09c` enrolled | The wallet operator opens an ETH wallet through `wallet.open_eth` | Opened; the User_ID holds four wallets | This change |
> | `Q10.15` `a1f4e09c` enrolled | The wallet operator opens a BTC wallet through `wallet.open_btc` | Opened; the User_ID holds four wallets | This change |
> | `Q10.16` `a1f4e09c` enrolled | The wallet operator opens a USD wallet through `wallet.open_usd` | Opened; the User_ID holds four wallets | This change |
> | `Q10.17` `a1f4e09c` enrolled | web_contacts opens an ETH wallet through `wallet.open_eth` | Refused: "Not authorized." | This change |
> | `Q10.18` `a1f4e09c` enrolled | web_contacts opens a BTC wallet through `wallet.open_btc` | Refused: "Not authorized." | This change |
> | `Q10.19` `a1f4e09c` enrolled | web_contacts opens a USD wallet through `wallet.open_usd` | Refused: "Not authorized." | This change |
> | `Q10.20` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_eth` | Refused: "This operation opens only ETH wallets." | This change |
> | `Q10.21` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind USD through `wallet.open_btc` | Refused: "This operation opens only BTC wallets." | This change |
> | `Q10.22` `a1f4e09c` enrolled | The wallet operator opens a wallet of kind BTC through `wallet.open_usd` | Refused: "This operation opens only USD wallets." | This change |
> | `Q10.23` `a1f4e09c` enrolled | The person under `a1f4e09c` lists their wallets | Their three wallets, ETH, BTC and USD | This change |
> | `Q10.24` `a1f4e09c` enrolled | The person under `5c7d2e81`, who holds no wallet, lists their wallets | Refused: "Not authorized." | This change |
> | `Q10.25` `a1f4e09c` enrolled | The wallet operator lists their own wallets as a person would | Refused: "Not authorized." | This change |
> | `Q10.26` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `a1f4e09c` | Settled. The reference is erased, and the three wallets close | This change |
> | `Q10.27` `a1f4e09c` forgotten | The person under `a1f4e09c` lists their wallets | Refused: "Not authorized." | This change |
> | `Q10.28` `a1f4e09c` enrolled | web_contacts asks web_wallet to forget `5c7d2e81` | Settled. Nothing changes | This change |
> | `Q10.29` `a1f4e09c` enrolled | The wallet operator asks to forget `a1f4e09c` | Refused: "Not authorized." | This change |
> | `Q10.30` No users | The wallet operator asks to open wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." | This change |
> | `Q10.31` No users | The wallet operator asks to open ETH wallet for the User_ID `nobody`, of kind ETH | Refused: "No user has this User_ID." | This change |
> | `Q10.32` No users | The wallet operator asks to open BTC wallet for the User_ID `nobody`, of kind BTC | Refused: "No user has this User_ID." | This change |
> | `Q10.33` No users | The wallet operator asks to open USD wallet for the User_ID `nobody`, of kind USD | Refused: "No user has this User_ID." | This change |
> | `Q10.34` web_contacts knows the wallet operator as `a1f4e09c` | The wallet operator opens another ETH wallet for its User_ID | Refused: "You may not open or close a wallet of your own. Ask another wallet operator." | This change |
> | `Q10.35` `a1f4e09c` enrolled | The wallet operator closes the wallets of its User_ID | Refused: "No forgotten user has this User_ID." The wallets stay open | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which successes and refusals show the rules, with real values? | Q10.1 to Q10.35 |
> | C10.2 | Which successes and refusals show a person's own wallets, with real values? | Q10.23 to Q10.25 |
> | C10.3 | Which successes and refusals show the forget, with real values? | Q10.26 to Q10.29 |
> | C10.4 | Which refusals show the check of the User_ID, with real values? | Q10.30 to Q10.33 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` None.
>
> **Where each answer came from.** This statement joins the four requests of instance 7, `CR_0` to
> `CR_3`, which `dev/13` holds as one `CR_0`.
>
> | Instance 7 | Its answers | Here | What later decisions changed |
> | --- | --- | --- | --- |
> | `CR_0` | All but the rows below | The same number | Nothing |
> | `CR_0` | Q2.10, Q2.12, Q3.1 to Q3.4, Q4.3 to Q4.9, Q5.2, Q6.2, Q6.3, Q6.5 to Q6.9, Q6.17, Q7.1 to Q7.3, Q7.5, Q8.5, Q8.7, Q8.8, Q8.20 to Q8.22, Q9.2, Q9.3, Q9.5, Q9.10, Q9.11, Q10.1 | The same number | Brought up to date |
> | `CR_0` | Q7.4, Q9.16, Q9.17 | Q4.5, Q4.18 | Done, so no longer waiting |
> | `CR_1` | Q2.1 | Q2.12 | Nothing |
> | `CR_1` | Q3.1 | Q3.3 | Nothing |
> | `CR_1` | Q3.2 | Q3.5 | Sign-in is by a mailed link, no longer by name |
> | `CR_1` | Q4.1 | Q4.16 | The list shows open wallets, without their addresses |
> | `CR_1` | Q4.2 | Q4.17 | Nothing |
> | `CR_1` | Q4.3 | Q4.16 | Nothing |
> | `CR_1` | Q6.1 | Q6.19 | The operator's list shows open wallets |
> | `CR_1` | Q6.2 | Q6.19 | Nothing |
> | `CR_1` | Q7.1 | Q7.1 | Nothing |
> | `CR_1` | Q8.1 to Q8.4 | Q8.2, Q8.28, Q8.31, Q8.32 | Nothing |
> | `CR_1` | Q9.1, Q9.2 | Q9.1, Q9.3 | Nothing |
> | `CR_1` | Q9.3 | Q3.5 | Done: sign-in by link |
> | `CR_1` | Q9.4 | Q9.15 | Nothing |
> | `CR_1` | Q10.1 | Q10.1 | Nothing |
> | `CR_1` | Q10.2 to Q10.4 | Q10.23 to Q10.25 | Nothing |
> | `CR_2` | Q2.1 | Q2.12 | Nothing |
> | `CR_2` | Q4.1, Q4.2 | Q4.5 | web_wallet erases the reference, and no longer deletes the user |
> | `CR_2` | Q4.3 | Q4.15 | The wallets now close |
> | `CR_2` | Q4.4 | Q4.6 | An unknown reference now gets "settled", not a refusal |
> | `CR_2` | Q4.5 | Q4.6 | Nothing |
> | `CR_2` | Q5.1 | Q6.8 | Forgotten takes the place of deleted |
> | `CR_2` | Q6.1 | Q6.2, Q6.3 | Nothing |
> | `CR_2` | Q6.2 | Q6.9 | Nothing |
> | `CR_2` | Q7.1 | Q6.7, Q8.29 | The event carries the User_ID, and closing the wallets hears it |
> | `CR_2` | Q8.1 to Q8.4 | Q8.26, Q8.29, Q8.33, Q8.35 | Nothing |
> | `CR_2` | Q9.1, Q9.2 | Q4.15, Q9.5 | Closing is done. What happens to money still waits |
> | `CR_2` | Q9.3 | Q9.3 | Nothing |
> | `CR_2` | Q9.4 | Q9.15 | Nothing |
> | `CR_2` | Q10.1 | Q10.1 | Nothing |
> | `CR_2` | Q10.2 to Q10.5 | Q10.26 to Q10.29 | Q10.26 and Q10.28 follow the new forget |
> | `CR_3` | Q4.1, Q4.2 | Q4.18 | Nothing |
> | `CR_3` | Q7.1 | Q7.1 | Nothing |
> | `CR_3` | Q9.1 | Q4.15 | The wallets of a forgotten user now close |
> | `CR_3` | Q9.2 | Q9.15 | Nothing |
> | `CR_3` | Q10.1 | Q10.1 | Nothing |
> | `CR_3` | Q10.2 to Q10.5 | Q10.30 to Q10.33 | Nothing |
>
> Decisions after instance 7 added Q3.6, Q4.14, Q6.18, Q8.27, Q8.30, Q8.34, Q10.34 and Q10.35:
> nobody opens or closes a wallet of their own, and the wallets of a forgotten user close.

## Authoritative

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_wallet`. The web_wallet owner decides every rule here.
2. `purpose.summary` · When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, and the wallet subdomain opens their three wallets under it. A person who signed in lists their own wallets, under web_contacts' reference for them. When web_contacts forgets the person, it asks web_wallet to forget them too, and web_wallet erases its reference for them and closes their wallets.
3. `purpose.registered_people` · web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted.
4. `purpose.financial_identity` · web_wallet knows each person by a financial identity, the User_ID, and never by who they are. web_contacts knows who they are, and never which wallet they hold.
5. `purpose.user_id` · The identity subdomain gives each wallet user one User_ID. The User_ID is opaque and never changes, and the service works it out from no personal detail.
6. `purpose.three_kinds` · One User_ID holds several wallets, each with its own wallet address and kind: ETH for ether, BTC for bitcoin, or USD for US dollars. Enrollment opens one of each kind. The wallet subdomain hears `event.user_enrolled` and opens the three wallets under the User_ID, each in a run of its own, by an operation of its own.
7. `scope.authority` · web_wallet claims authority of its own. It keeps people's financial identities, so its owner, not the platform's domains authority, decides every change to its rules. web_wallet reads no other domain.
8. `scope.federation` · The `web` federation may compose web_wallet. Its manifest lets web_contacts ask web_wallet to enroll a person and to forget one, and lets web_wallet ask web_contacts for its reference for a signed-in person. No other federation may compose web_wallet.
9. `scope.subdomains` · web_wallet has two subdomains. The identity subdomain keeps the users: each User_ID and its contact reference. The wallet subdomain keeps the wallets. Each runs its own workflows, and changes only its own records.
10. `scope.person` · A person signs in once. When they open web_wallet's pages, the platform asks web_contacts for web_wallet's reference for them, and web_wallet sees them only under that reference. web_wallet never learns their name or email address. A person lists their own wallets, and never reaches another person's wallet.
11. `scope.later` · This change leaves out personal profiles, KYC and its evidence, which web_contacts keeps; a wallet address worked out from a key, holding keys, balances and transactions, so until then each wallet's address is an opaque account number that no ether, bitcoin or dollar can reach; what a closed wallet does with money, which waits until wallets hold money; a pseudonymous identity for any domain but web_wallet; paying web_shop from a wallet; telling web_contacts that the wallets opened, and the wallet notice; and a person opening another wallet themselves. Nothing waits on a decision.
12. `scope.owner_principal` · Bhash Ganti, `owner@omnibachi.org`, owns web_wallet. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.kyc_enrollment` | web_contacts `CR_1`, the wallet and shop paths | KYC accepts a person who asked for a wallet, and web_contacts requests an enrollment. web_contacts hears the reply, keeps it in its trail, and hears nothing when the wallets open |

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.contact_reference` | web_contacts' own reference for a person, which it gives web_wallet alone. Only web_contacts can tell which contact it names | The contact id |
| `term.user` | One enrolled person, as web_wallet knows them. As an input, its User_ID | A contact |
| `term.user_id` | The opaque identifier the service assigns a user at enrollment. It never changes | The wallet address |
| `term.enroll` | Create a user, with a new User_ID, for web_contacts' reference | Open a wallet |
| `term.wallet` | One account a user holds. As an input, its wallet address | The user |
| `term.wallet_address` | The identifier the service assigns a wallet when it opens | The User_ID |
| `term.forget` | web_contacts forgets a person and asks web_wallet to forget them. web_wallet erases its reference for the person and closes their wallets. Nobody can then link the User_ID to the person | Delete a user |
| `term.close` | End a wallet for good. It stays on record with its address and kind, and no list shows it | Delete a wallet |
| `term.kind` | What a wallet holds: ETH, BTC or USD | The wallet address |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_contacts` | A member. By its key, as `policy.members` says | Asks web_wallet to enroll a person KYC accepted, and to forget a person web_contacts forgot | Learn a User_ID or a wallet address |
| `actor.person` | A person. By web_contacts' reference for them, which the platform asks web_contacts for when a signed-in person opens web_wallet's pages | Lists their own wallets | See another person's wallets, or learn which contact a reference names |
| `actor.wallet_operator` | A role. A person of the support staff, by the email address they prove with a sign-in link, who acts as `wallet operator` while they hold the role. The cases use Gomer Adams, `gomer.adams@omnibachi.org`, from the cast | Lists the wallets; opens another wallet for a User_ID; closes a forgotten user's wallets by hand | See a user's contact reference; enroll anyone; close an active user's wallet; open or close a wallet of their own; act in the role once the owner revokes it |

1. `policy.roles` · The wallet operator is a role. The domain owner assigns it and revokes it, and a person acts in it only while they hold it. Each workflow admits its caller by the kind of actor they act as: the wallet operator by role, web_contacts as a member, and a person who holds wallets as a person.
2. `policy.sign_in` · The platform mails a sign-in link to the address a person gives. Opening the link proves that the person controls that address. The link works once, within 15 minutes, and the sign-in lasts until the person signs out or the server stops. Every workflow a person starts, for themselves or in a role, needs that proof. So a caller who only states a name starts nothing. A person with two addresses counts as two people.
3. `policy.trust_sign_in` · We trust that only the person opens mail sent to their address. We looked at the link: it works once and soon ends, and the browser keeps only the session's random identifier. We look again when wallets hold money.
4. `policy.trust_web_contacts` · We trust web_contacts to name the right person. We looked at how it knows people: a mailed link proves an address, and one contact holds each address. We look again when web_contacts changes how it knows people.
5. `policy.members` · Another member never starts a workflow here by command. It sends a request, a reply or an event. The platform knows the member by its key, which signs each message between two platforms. When one platform runs both members, it reads the message from the sender's own store.
6. `policy.trust_members` · We trust that only the member holds its key, and that a platform which runs both members names each sender truthfully. We looked at the key: it signs every message and every answer. We look again when somebody else runs a member's platform.
7. `policy.own_record` · A wallet operator never opens or closes a wallet of their own, because nobody decides about their own money. Before an operator acts on a user, the platform asks web_contacts for web_wallet's reference for the operator. It refuses the operator when that user holds the reference. When web_contacts gives no answer, the run stops and changes nothing. Once web_wallet forgets a user, nobody can tell whose wallets they were, so any operator may close them.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.enroll_user` | `wallet.enroll` | `actor.web_contacts`, a member, through the service `enroll` | Creates a user with a new User_ID |
| `workflow.open_wallet` | `wallet.open` | A person who holds `actor.wallet_operator` | Opens another wallet of a given kind |
| `workflow.list_wallets` | `wallet.list` | A person who holds `actor.wallet_operator` | Shows the wallets |
| `workflow.open_eth_wallet` | `wallet.open_eth` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens an ETH wallet |
| `workflow.open_btc_wallet` | `wallet.open_btc` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens a BTC wallet |
| `workflow.open_usd_wallet` | `wallet.open_usd` | `event.user_enrolled`, or a person who holds `actor.wallet_operator` | Opens a USD wallet |
| `workflow.list_my_wallets` | `wallet.my_wallets` | `actor.person` | Shows a person the wallets their own user holds |
| `workflow.forget_user` | `wallet.forget` | `actor.web_contacts`, a member, through the service `forget` | Erases web_contacts' reference from the user it names, and moves the user to forgotten |
| `workflow.close_wallets` | `wallet.close_wallets` | `event.settled`, or a person who holds `actor.wallet_operator` | Closes every open wallet of a forgotten user |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.user_enrolled` | `workflow.enroll_user` | Once per successful run | The User_ID alone | `workflow.open_eth_wallet`, `workflow.open_btc_wallet` and `workflow.open_usd_wallet`, inside web_wallet |
| `event.wallet_opened` | `workflow.open_wallet` | Once per successful run | The wallet | Nobody |
| `event.wallets_listed` | `workflow.list_wallets` | Once per successful run | Nothing | Nobody |
| `event.eth_wallet_opened` | `workflow.open_eth_wallet` | Once per successful run | The wallet | Nobody |
| `event.btc_wallet_opened` | `workflow.open_btc_wallet` | Once per successful run | The wallet | Nobody |
| `event.usd_wallet_opened` | `workflow.open_usd_wallet` | Once per successful run | The wallet | Nobody |
| `event.my_wallets_listed` | `workflow.list_my_wallets` | Once per successful run | Nothing | Nobody |
| `event.settled` | `workflow.forget_user` | Once per user forgotten | The User_ID alone | `workflow.close_wallets`, inside web_wallet |
| `event.wallets_closed` | `workflow.close_wallets` | Once per successful run | Nothing | Nobody |

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.user` | `user_id` | The User_ID, which the service assigns | A keyed address | Nobody |
| `record.user` | `contact_reference` | web_contacts' reference for the person, until web_wallet forgets them. Unique within the service | Exactly as given | `workflow.forget_user` erases it |
| `record.user` | `stage` | Active or forgotten | One of the stages | `workflow.forget_user` |
| `record.wallet` | `wallet_address` | The wallet address, which the service assigns | A keyed address | Nobody |
| `record.wallet` | `user` | The User_ID it opened under: the account that owns the wallet | Exactly as given | Nobody |
| `record.wallet` | `kind` | ETH, BTC or USD | One of the kinds | Nobody |
| `record.wallet` | `stage` | Open or closed | One of the stages | `workflow.close_wallets` |

1. `policy.no_other_tie` · No other record ties a User_ID to a person. Only web_contacts can tell which contact a reference names.
2. `policy.exact` · The service keeps each reference and User_ID exactly as given, and compares them exactly.
3. `policy.one_user` · Two users are the same person when their contact references match exactly. The service refuses a second user for a reference, so each person holds one User_ID.
4. `policy.returning_person` · web_contacts never reuses a contact id, so a person who returns after forget gets a new reference and a new User_ID.
5. `policy.keyed_addresses` · The service makes each User_ID and each wallet address as a keyed address: the store's counter hashed with web_wallet's secret. It is opaque, and comes from no personal detail. Whoever holds the secret can list them in order, and the platform alone holds it.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.list_size` | The most wallets a list shows. The business may change it without changing the rules | 100 |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.enroll` | `record.user` | Nothing | `workflow.enroll_user` | active |
| `transition.open` | `record.wallet` | Nothing | `workflow.open_wallet` | open |
| `transition.open_eth` | `record.wallet` | Nothing | `workflow.open_eth_wallet` | open |
| `transition.open_btc` | `record.wallet` | Nothing | `workflow.open_btc_wallet` | open |
| `transition.open_usd` | `record.wallet` | Nothing | `workflow.open_usd_wallet` | open |
| `transition.forget` | `record.user` | active | `workflow.forget_user` | forgotten |
| `transition.close` | `record.wallet` | open | `workflow.close_wallets` | closed |

1. `policy.forget` · When web_contacts forgets a person, web_wallet erases the user's contact reference and moves the user to forgotten. Then it closes every wallet the user holds. Forgotten and closed are final. The user and the wallets stay on record under the User_ID, and nobody can name the person behind it.
2. `policy.settled` · web_wallet answers each forget request with settled, whether or not it knew the person. The answer says that nothing here names them any more.
3. `privacy.no_profile` · web_contacts alone keeps personal profiles and KYC evidence. web_wallet keeps no name, no email address and no KYC evidence.
4. `privacy.reference_in_identity` · The identity subdomain alone keeps web_contacts' reference for the person, on the user. The wallet subdomain never reads it, and web_contacts never learns the User_ID. The wallet subdomain reads a user only to check that the User_ID names an active user. The platform resolves a person to their user through the identity subdomain's record before an operation runs, so no wallet workflow reads a reference.
5. `privacy.pseudonym` · web_wallet pseudonymizes a wallet user. web_contacts can tell which contact a reference names until it forgets the contact, so a User_ID is personal data until then.
6. `privacy.own_wallets` · Each wallet belongs to its user. A list under a person's account shows only the wallets that account owns. The wallet operator's list still shows every wallet.
7. `privacy.nothing_out` · No event carries a reference. `event.user_enrolled` and `event.settled` carry the User_ID alone, and stay inside web_wallet. No reply gives a User_ID or a wallet address. No workflow shows a contact reference to anyone.
8. `privacy.activity_trail` · Each request, answered or refused, adds one entry to the activity trail: who asked, the operation, the time, the request identity, the record's identity when there is one, and the outcome.
9. `privacy.platform_gaps` · Today the two subdomains share one store, reader standing covers the whole platform, and the platform's evidence keeps each request's plain values. The platform ledger closes these three gaps for every domain alike, and web_wallet proceeds meanwhile.
10. `privacy.protected_reference` · The user's contact reference is protected, by the class `person link`. Whoever holds it could link a wallet to a person, so no workflow shows it.

| Name | Who learns it | What they learn | About whom | Why |
| --- | --- | --- | --- | --- |
| `privacy.enrolled_already` | web_contacts | That a person is already enrolled | Anyone | web_contacts gave the reference and asked for the enrollment, so it must hear how the request ended |

### Rules for every workflow

1. `policy.no_authority_from_ids` · An identifier grants no authority. Each call still needs its own authorization. The service refuses a caller who may not start a workflow with “Not authorized.”
2. `policy.retries` · A request may carry a request identity. When a request arrives again under the same identity, the platform repeats the first outcome, and changes nothing. A repeated enrollment therefore keeps one User_ID and opens one wallet of each kind. The platform refuses the same identity with other input. The platform keeps an identity good for 30 days, and refuses a repeat that comes later.
3. `testing.references` · A reference is an opaque value web_contacts gives. The cases use `a1f4e09c` for Bachi Peachy and `5c7d2e81` for Bachi, who holds no wallet, both from the cast in `pgc-ri2-conformance/cast/CAST.json`. No case names a person to web_wallet.
