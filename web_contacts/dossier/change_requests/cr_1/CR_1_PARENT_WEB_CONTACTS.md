# CR_1 Contract · web_contacts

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
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
>
> ## Problem statement · `web_contacts`
>
> The business analyst answers these questions with the business staff. Each `Clarify` table names
> a question the worker asked about the lines above it, and the lines that answer it.
>
> | Domain | Change | Workflow | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_contacts` | `CR_1`: the wallet and shop paths. The contacts administrator decides KYC, web_wallet enrolls the person, web_mail_client tells them, and web_contacts vouches for them to web_shop. A forget reaches web_wallet and web_shop | `DBWF_ACCEPT_KYC`, `DBWF_REJECT_KYC`, `DBWF_GIVE_PSEUDONYM`, `DBWF_REQUEST_WALLET_NOTICE`, `DBWF_COMPLETE_WALLET_NOTICE`, `DBWF_VOUCH_FOR_SHOPPER`, `DBWF_FORGET_CONTACT`, `DBWF_ASK_WEB_WALLET_TO_FORGET`, `DBWF_ASK_WEB_SHOP_TO_FORGET`, `DBWF_SETTLE_FORGET_REQUEST`, `DBWF_MARK_FORGET_REQUEST_OVERDUE`, `DBWF_LIST_FORGET_REQUESTS` | The worker, as the owner's proxy | Owner, at instance 7 |
>
> ---
>
> ### Q2 · What is the domain for?
>
> `Q2.1` The `web` federation's manifest now also lets web_contacts ask web_wallet to enroll a
> person.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.1 | Which members may web_contacts ask, under which federation? | Q2.1 |
>
> **From instance 7's `CR_4`.**
>
> `Q2.2` The `web` federation's manifest now also lets web_wallet ask web_contacts for its
> reference for a signed-in person.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.2 | Which members may ask web_contacts, under which federation? | Q2.2 |
>
> **From instance 7's `CR_5`.**
>
> `Q2.3` The `web` federation's manifest now also lets web_contacts ask web_mail_client for a wallet
> notice, and ask web_wallet and web_shop to forget a person.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.3 | What may web_contacts now ask of the other members? | Q2.3 |
>
> **From instance 7's `CR_6`.**
>
> `Q2.4` The `web` federation's manifest now also lets web_shop ask web_contacts to vouch for a
> signed-in person.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C2.4 | Which member may now ask web_contacts, and for what? | Q2.4 |
>
> ### Q3 · Who takes part?
>
> **From instance 7's `CR_4`.**
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` web_wallet, the wallet service | Asks web_contacts for its reference for a person who signed in | Learn the person's name, email address, contact id or KYC grounds |
>
> `Q3.2` web_wallet reaches web_contacts through an interactive request, which the platform relays and
> names by its sender. The platform asks it on web_wallet's behalf when a signed-in person opens
> web_wallet's pages.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who asks for a person's reference, and what must they never learn? | Q3.1, Q3.2 |
>
> **From instance 7's `CR_6`.**
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.3` web_shop, the shop | Asks web_contacts to vouch for a person who signed in | Learn the person's name, email address, contact id, wallet address or KYC grounds |
>
> `Q3.4` web_shop reaches web_contacts through an interactive request, which the platform relays and
> names by its sender. The platform asks it on web_shop's behalf when a signed-in person opens
> web_shop's pages.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.2 | Who asks, and what must they never learn? | Q3.3, Q3.4 |
>
> **Since instance 7.**
>
> `Q3.5` The contacts administrator lists the forget requests that wait, and answers for each
> missing reply.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **Accept KYC.** The contacts administrator reviews a registered person who wants a
>    wallet, outside the service. When the review passes, the administrator accepts KYC for the
>    contact and records the KYC grounds: a short note of what the review checked. The contact moves
>    to KYC accepted.
> 2. `Q4.2` In the same commit, web_contacts asks web_wallet to enroll the person. The request holds
>    web_contacts' own reference for the person, and nothing else. web_wallet gives the person a
>    User_ID and opens their three wallets. web_contacts never learns the User_ID.
> 3. `Q4.3` web_contacts keeps web_wallet's reply in its trail. The reply "user enrolled" starts the
>    wallet notice (Q4.12).
> 4. `Q4.4` KYC accepted counts as registered for other members, which verify the person, and for
>    forget. The list shows the stage. Changing the current email still starts from registered.
> 5. `Q4.6` Only the contacts administrator accepts KYC. web_contacts refuses anyone else with "Not
>    authorized."
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | Who accepts KYC, and what does web_wallet hear? | Q4.1 to Q4.3, Q4.6 |
> | C4.2 | What does KYC accepted change for the other operations, and what of a rejected applicant? | Q4.4, Q4.7, Q4.8 |
>
> **From instance 7's `CR_4`.**
>
> 1. `Q4.7` **Reject KYC.** The contacts administrator reviews a registered person who wants a wallet,
>    outside the service. When the review fails, the administrator rejects KYC for the contact and
>    records the KYC grounds. The contact moves to KYC rejected, and web_wallet hears nothing.
> 2. `Q4.8` KYC rejected counts as registered for other members, which verify the person, and for
>    forget. The list shows the stage.
> 3. `Q4.9` **Give a pseudonym.** A person signs in once, with a link mailed to their address. When
>    they open web_wallet's pages, the platform asks web_contacts, on web_wallet's behalf, for its
>    reference for the person. The request holds the address the person proved.
> 4. `Q4.10` web_contacts finds the contact at KYC accepted, wallet notice pending or wallet holder
>    whose current email matches that address, ignoring case and repeated spaces. Its reply gives
>    web_wallet's own reference for that contact, and nothing else. When no such contact exists, the
>    reply gives nothing, and web_wallet sees the person under no name.
> 5. `Q4.11` Only the contacts administrator rejects KYC, and only web_wallet asks for a pseudonym.
>    web_contacts refuses anyone else with "Not authorized."
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.3 | What happens when KYC fails, and what does it change elsewhere? | Q4.7, Q4.8 |
> | C4.4 | How does web_wallet learn who a signed-in person is, and what does it learn? | Q4.9 to Q4.11 |
>
> **From instance 7's `CR_5`.**
>
> 1. `Q4.12` **Request the wallet notice.** web_wallet replies "user enrolled" once it opens a person's
>    wallets. That reply moves the contact from KYC accepted to wallet notice pending.
> 2. `Q4.13` In the same commit, web_contacts asks web_mail_client to send the wallet notice. The
>    request holds web_contacts' own reference for the person, and nothing else. web_mail_client
>    chooses the words.
> 3. `Q4.14` web_mail_client asks web_contacts for the address at send time, as it does for the
>    registration notice. web_contacts gives it for a contact at awaiting notice or wallet notice
>    pending.
> 4. `Q4.15` **Complete the wallet notice.** web_mail_client's reply "notice sent" moves the contact
>    from wallet notice pending to wallet holder. Every other reply leaves the contact at wallet
>    notice pending, and the administrator sees that stage in the list.
> 5. `Q4.16` Only web_wallet's reply requests the wallet notice, and only web_mail_client's reply
>    completes it. web_contacts refuses anyone else with "Not authorized."
> 6. `Q4.17` A person at wallet notice pending or wallet holder still counts as registered for other
>    members, for forget and for the pseudonym web_wallet asks for. The list shows the stage.
> 7. `Q4.18` **Forget reaches web_wallet and web_shop.** When web_contacts forgets a contact, it
>    asks web_wallet and web_shop to forget the person, each under its own reference for them, and
>    each in a run of its own. Each member answers settled, whether or not it knew the person.
>    web_contacts keeps the reply in its trail.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.5 | What happens after web_wallet opens a person's wallets? | Q4.12 to Q4.15 |
> | C4.6 | Who starts and completes the wallet notice? | Q4.16 |
> | C4.7 | What do the new stages change elsewhere, and what does forget now ask? | Q4.17, Q4.18 |
>
> **From instance 7's `CR_6`.**
>
> 1. `Q4.19` **Vouch for a shopper.** A person signs in once, with a link mailed to their address.
>    When they open web_shop's pages, the platform asks web_contacts, on web_shop's behalf, to vouch
>    for them. The request holds the address the person proved.
> 2. `Q4.20` web_contacts finds the wallet holder whose current email matches that address, ignoring
>    case and repeated spaces. Its reply gives web_shop's own reference for that person, and nothing
>    else.
> 3. `Q4.21` For anyone else the reply gives nothing, and web_shop sees the person under no name. That
>    includes a person at wallet notice pending, until the wallet notice reaches them.
> 4. `Q4.22` web_shop's reference differs from web_wallet's reference for the same person, so the two
>    members cannot match them.
> 5. `Q4.23` Only web_shop asks. web_contacts refuses anyone else with "Not authorized."
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.8 | For whom does web_contacts vouch, and what does web_shop learn? | Q4.19 to Q4.23 |
>
> **Since instance 7.**
>
> `Q4.24` **Your own KYC.** The contacts administrator never accepts or rejects their own KYC,
> because nobody decides about themselves. They read "You may not decide your own KYC. Ask another
> administrator."
>
> `Q4.25` **What forget leaves.** Forget erases the contact's names, every email address, the KYC
> grounds and the wallet address. The addresses are free again. The contact keeps its id, its web
> wallet choice and the stage forgotten, which takes the place of deleted, and none of them names
> the person. The person reads "The contact is forgotten."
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
> `Q4.29` **A late enrollment.** web_wallet may report an enrollment after web_contacts forgot the
> person, because the two requests travel apart. web_contacts then asks web_wallet to forget the
> person again.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.30` How long a member may take to settle a forget request | One day, 86,400 seconds |
> | `Q4.31` The pseudonym service's wait | 30 seconds |
> | `Q4.32` The shopper service's wait | 30 seconds |
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.1` The contact's stage gains one value, KYC accepted. Accept KYC writes the KYC grounds,
>    which `CR_0` declared and nothing wrote until now. Forget still erases them.
> 2. `Q6.2` web_wallet knows the person only by web_contacts' reference for it, which differs from
>    web_mail_client's. Only web_contacts can tell which contact a reference names.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.4` KYC grounds | A short note of what the KYC review checked. The evidence itself stays outside the service | The KYC evidence |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | What does the contact keep from KYC, and does forget reach web_wallet? | Q4.18, Q6.1, Q6.2, Q6.4, Q6.11 |
>
> **From instance 7's `CR_4`.**
>
> 1. `Q6.5` The contact's stage gains one value, KYC rejected. Reject KYC writes the KYC grounds, and
>    forget still erases them.
> 2. `Q6.6` A pseudonym reply holds only web_wallet's own reference for the person, which differs from
>    every other member's. It never holds the contact id, a name or an address, and web_contacts keeps
>    no copy beyond its trail entry, which holds no reference.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.8` Pseudonym | The reference web_contacts gives one member for a signed-in person, so that member serves the person without learning who they are | A sign-in name |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.2 | What does the contact keep from a rejection, and what does a pseudonym reveal? | Q6.5, Q6.6, Q6.8, Q6.11 |
>
> **From instance 7's `CR_5`.**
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.3 | Which stages are new, and what do the new requests hold? | Q6.9 to Q6.12 |
>
> **From instance 7's `CR_6`.**
>
> `Q6.13` The activity trail keeps each request to vouch, and never the reference it gave.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.4 | What does web_contacts keep about a request to vouch? | Q6.13 |
>
> **Since instance 7.**
>
> `Q6.14` A forget request holds the contact id of the forgotten person, the member's name and its
> stage, and no personal detail.
>
> `Q6.15` web_mail_client keeps no record about a person, so web_contacts asks it nothing.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.16` Forget | Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them | Erase some fields |
> | `Q6.17` Forget request | web_contacts' record of asking one member to forget one person | A person's own request to be forgotten |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` Accept KYC announces "KYC accepted", which carries the contact. Nobody hears it yet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Which event does the change announce, and who hears it? | Q7.1 |
>
> **From instance 7's `CR_4`.**
>
> `Q7.2` Reject KYC announces "KYC rejected", which carries the contact. Give pseudonym announces
> "pseudonym given", which carries nothing. Nobody hears either yet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.2 | Which events does the change announce, and who hears them? | Q7.2 |
>
> **From instance 7's `CR_5`.**
>
> `Q7.3` Request wallet notice announces "wallet notice requested", and complete wallet notice
> announces "wallet notice sent". Each carries the contact. Nobody hears either yet.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.3 | Which events does the change announce, and who hears them? | Q7.3 |
>
> **From instance 7's `CR_6`.**
>
> `Q7.4` Vouch for shopper announces "shopper vouched for", which carries nothing. Nobody hears it.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.4 | Which event does the change announce, and who hears it? | Q7.4 |
>
> **Since instance 7.**
>
> `Q7.5` The event "contact forgotten" starts the requests to web_wallet and web_shop. Nobody hears
> the events of the forget requests.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | Kind | Name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_ACCEPT_KYC` |
> | `Q8.2` Event | "KYC accepted" |
> | `Q8.3` Public name | `contacts.accept_kyc` |
> | `Q8.4` Service | `enroll`, which web_wallet serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflow, event, public name and service? | Q8.1 to Q8.4 |
>
> **From instance 7's `CR_4`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.5` Workflow | `DBWF_REJECT_KYC` |
> | `Q8.6` Workflow | `DBWF_GIVE_PSEUDONYM` |
> | `Q8.7` Event | "KYC rejected" |
> | `Q8.8` Event | "pseudonym given" |
> | `Q8.9` Public name | `contacts.reject_kyc` |
> | `Q8.10` Public name | `contacts.give_pseudonym` |
> | `Q8.11` Actor | `DBAC_WEB_WALLET` |
> | `Q8.12` Service | `pseudonym`, which web_contacts serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.2 | What does the business call the workflows, events, public names, actor and service? | Q8.5 to Q8.12 |
>
> **From instance 7's `CR_5`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.13` Workflow | `DBWF_REQUEST_WALLET_NOTICE` |
> | `Q8.14` Workflow | `DBWF_COMPLETE_WALLET_NOTICE` |
> | `Q8.15` Event | "wallet notice requested" |
> | `Q8.16` Event | "wallet notice sent" |
> | `Q8.17` Public name | `contacts.request_wallet_notice` |
> | `Q8.18` Public name | `contacts.complete_wallet_notice` |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.3 | What does the business call the workflows, events and public names? | Q8.13 to Q8.18 |
>
> **From instance 7's `CR_6`.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.19` Workflow | `DBWF_VOUCH_FOR_SHOPPER` |
> | `Q8.20` Event | "shopper vouched for" |
> | `Q8.21` Actor | `DBAC_WEB_SHOP` |
> | `Q8.22` Public name | `contacts.vouch_for_shopper` |
> | `Q8.23` Service | `shopper`, which web_contacts serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.4 | What does the business call the workflow, event, actor, public name and service? | Q8.19 to Q8.23 |
>
> **Since instance 7.**
>
> | Kind | Name |
> | --- | --- |
> | `Q8.24` Workflows | `DBWF_ASK_WEB_WALLET_TO_FORGET`, `DBWF_ASK_WEB_SHOP_TO_FORGET`, `DBWF_SETTLE_FORGET_REQUEST`, `DBWF_MARK_FORGET_REQUEST_OVERDUE`, `DBWF_LIST_FORGET_REQUESTS` |
> | `Q8.25` Events | "web_wallet asked", "web_shop asked", "forget request settled", "forget request overdue", "forget requests listed" |
> | `Q8.26` Public names | `contacts.<operation>` of the same words |
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> `Q9.6` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.1 | What does CR_3 leave out, and what did the owner decide? | Q9.6, Q9.16, Q9.17 |
>
> **From instance 7's `CR_4`.**
>
> `Q9.13` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.2 | What does CR_4 leave out, and what did the owner decide? | Q9.13, Q9.16, Q9.17 |
>
> **From instance 7's `CR_5`.**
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
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.3 | What does CR_5 leave out, and what did the owner decide? | Q9.14 to Q9.17, Q9.19 |
>
> **From instance 7's `CR_6`.**
>
> `Q9.22` **Not decided yet:** nothing.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C9.4 | What does CR_6 leave out? | Q9.22 |
>
> ### Q10 · Can you give examples?
>
> `Q10.1` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.2` Bachi Peachy registered | The administrator accepts KYC, with the grounds "passport checked" | KYC accepted; an enrollment request to web_wallet | This change |
> | `Q10.3` Bachi Peachy registered | Bachi Peachy accepts her own KYC | Refused: "Not authorized." | This change |
> | `Q10.4` Bachi Peachy at KYC accepted | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
> | `Q10.5` Bachi Peachy at KYC accepted | A member verifies `bachi.peachy@omnibachi.org` | Registered | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which successes and refusals show KYC acceptance, with real values? | Q10.1 to Q10.5 |
>
> **From instance 7's `CR_4`.**
>
> `Q10.6` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.7` Bachi Peachy registered | The administrator rejects KYC, with the grounds "document expired" | KYC rejected | This change |
> | `Q10.8` Bachi Peachy registered | Bachi Peachy rejects her own KYC | Refused: "Not authorized." | This change |
> | `Q10.9` Bachi Peachy at KYC rejected | A member verifies `bachi.peachy@omnibachi.org` | Registered | This change |
> | `Q10.10` Bachi Peachy at KYC rejected | Bachi Peachy asks to be forgotten | Contact forgotten | This change |
> | `Q10.11` Bachi Peachy at KYC accepted | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given | This change |
> | `Q10.12` Bachi Peachy at KYC accepted | Bachi Peachy asks for a pseudonym herself | Refused: "Not authorized." | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.2 | Which successes and refusals show the rejection and the pseudonym, with real values? | Q10.6 to Q10.12 |
>
> **From instance 7's `CR_5`.**
>
> `Q10.13` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.14` Bachi Peachy at KYC accepted | web_wallet replies that it enrolled her | Wallet notice pending; a wallet notice request to web_mail_client | This change |
> | `Q10.15` Bachi Peachy at KYC accepted | Bachi Peachy requests her own wallet notice | Refused: "Not authorized." | This change |
> | `Q10.16` Bachi Peachy at wallet notice pending | web_mail_client replies that the notice was sent | Wallet holder | This change |
> | `Q10.17` Bachi Peachy at wallet notice pending | Bachi Peachy completes her own wallet notice | Refused: "Not authorized." | This change |
> | `Q10.18` Bachi Peachy at wallet notice pending | web_mail_client asks for her address | Address given | This change |
> | `Q10.19` Bachi Peachy a wallet holder | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given | This change |
> | `Q10.20` Bachi Peachy a wallet holder | Bachi Peachy asks to be forgotten | Contact forgotten; a forget request to web_wallet, and one to web_shop | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.3 | Which successes and refusals show the wallet notice and the forget, with real values? | Q10.13 to Q10.20 |
>
> **From instance 7's `CR_6`.**
>
> `Q10.21` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.22` Bachi Peachy a wallet holder | web_shop asks about `bachi.peachy@omnibachi.org` | Shopper vouched for | This change |
> | `Q10.23` Bachi Peachy a wallet holder | web_wallet asks the same | Refused: "Not authorized." | This change |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.4 | Which success and refusal show it, with real values? | Q10.21 to Q10.23 |
>
> **Since instance 7.**
>
> | Given | Request, with values | What happens | Runs in |
> | --- | --- | --- | --- |
> | `Q10.24` Bhash Ganti, the administrator, registered | The administrator accepts their own KYC | Refused: "You may not decide your own KYC. Ask another administrator." | This change |
> | `Q10.25` Bachi Peachy forgotten | The administrator lists the forget requests | Forget requests listed | This change |
> | `Q10.26` Bachi Peachy forgotten | The administrator asks web_wallet again | web_wallet asked | This change |
> | `Q10.27` Bachi Peachy registered | The administrator asks web_wallet to forget her | Refused: "No forgotten contact has this id." | This change |
> | `Q10.28` A forget request at asked | web_wallet replies "settled" | Forget request settled | This change |
> | `Q10.29` A forget request at asked, and one day passes with no answer | web_contacts marks it overdue | Forget request overdue | This change |
> | `Q10.30` A forget request overdue | The administrator settles it | Forget request settled | This change |
> | `Q10.31` A forget request settled | The administrator settles it again | Refused: "This forget request waits for no answer." | This change |
> | `Q10.32` Bachi Peachy asked for a new address, and the administrator then accepted her KYC | Bachi Peachy, signed in with the new address, confirms it | Refused: "You cannot change your email at this stage." | This change |
>
> **Where each answer came from.** This statement joins `CR_3`, `CR_4`, `CR_5` and `CR_6` of
> instance 7. Events have plain names here, people have the addresses of today's cast, and the
> federation is called `web`.
>
> | Instance 7 | Its answers | Here | What later decisions changed |
> | --- | --- | --- | --- |
> | `CR_3` | Q2.1, Q4.1, Q4.2, Q4.4, Q4.6, Q6.1, Q6.4, Q7.1, Q8.1 to Q8.4, Q9.6, Q10.1 to Q10.5 | The same number | Nothing |
> | `CR_3` | Q4.3 | The same number | CR_5 added the wallet notice |
> | `CR_3` | Q6.2 | The same number | Forget reaches web_wallet and web_shop, and each request stays on record until the member answers |
> | `CR_3` | Q4.5 | Q4.7, Q4.8 | CR_4 added the rejection |
> | `CR_3` | Q6.3 | Q6.11 | CR_5 says it last |
> | `CR_3` | Q9.1 | Gone | Every item it left out is done, or said later |
> | `CR_3` | Q9.2 | Q4.12 | Done in CR_5 |
> | `CR_3` | Q9.3 | Q9.16 | CR_5 says it last |
> | `CR_3` | Q9.7 | Q9.17 | CR_5 says it last |
> | `CR_3` | Q9.4 | Q4.18 | Forget reaches web_wallet and web_shop, and each request stays on record until the member answers |
> | `CR_3` | Q9.5 | Q4.9 | Done: the sign-in link. "My contact" stays in `CR_0`'s list |
> | `CR_4` | Q2.1 | Q2.2 | Nothing |
> | `CR_4` | Q3.1, Q3.2 | Q3.1, Q3.2 | Nothing |
> | `CR_4` | Q4.1, Q4.2, Q4.5 | Q4.7, Q4.8, Q4.11 | Nothing |
> | `CR_4` | Q6.1, Q6.2, Q6.4 | Q6.5, Q6.6, Q6.8 | Nothing |
> | `CR_4` | Q7.1 | Q7.2 | Nothing |
> | `CR_4` | Q8.1 to Q8.8 | Q8.5 to Q8.12 | Nothing |
> | `CR_4` | Q9.6 | Q9.13 | Nothing |
> | `CR_4` | Q10.1 to Q10.7 | Q10.6 to Q10.12 | Nothing |
> | `CR_4` | Q4.3, Q4.4 | Q4.9, Q4.10 | People prove their address with a mailed sign-in link |
> | `CR_4` | Q6.3 | Q6.11 | CR_5 says it last |
> | `CR_4` | Q9.1 | Gone | Every item it left out is done, or said later |
> | `CR_4` | Q9.2 | Q4.12 | Done in CR_5 |
> | `CR_4` | Q9.3 | Q9.16 | CR_5 says it last |
> | `CR_4` | Q9.4 | Q9.17 | CR_5 says it last |
> | `CR_4` | Q9.5 | Q4.9 | Done: the sign-in link |
> | `CR_5` | Q4.1 to Q4.6 | Q4.12 to Q4.17 | Nothing |
> | `CR_5` | Q6.1, Q6.4 | Q6.9, Q6.12 | Nothing |
> | `CR_5` | Q7.1 | Q7.3 | Nothing |
> | `CR_5` | Q8.1 to Q8.6 | Q8.13 to Q8.18 | Nothing |
> | `CR_5` | Q9.1, Q9.2, Q9.4, Q9.6 | Q9.14, Q9.15, Q9.17, Q9.19 | Nothing |
> | `CR_5` | Q10.1 to Q10.7 | Q10.13 to Q10.19 | Nothing |
> | `CR_5` | Q2.1, Q4.7, Q6.2, Q6.3, Q10.8 | Q2.3, Q4.18, Q6.10, Q6.11, Q10.20 | Forget reaches web_wallet and web_shop, and each request stays on record until the member answers |
> | `CR_5` | Q9.3 | Q9.16 | Keeps the last sentence of CR_3's Q9.3 |
> | `CR_5` | Q9.5 | Q4.9 | Done: the sign-in link |
> | `CR_6` | Q2.1 | Q2.4 | Nothing |
> | `CR_6` | Q3.1, Q3.2 | Q3.3, Q3.4 | Nothing |
> | `CR_6` | Q4.3 to Q4.5 | Q4.21 to Q4.23 | Nothing |
> | `CR_6` | Q6.1 | Q6.13 | Nothing |
> | `CR_6` | Q7.1 | Q7.4 | Nothing |
> | `CR_6` | Q8.1 to Q8.5 | Q8.19 to Q8.23 | Nothing |
> | `CR_6` | Q9.3 | Q9.22 | Nothing |
> | `CR_6` | Q10.1 to Q10.3 | Q10.21 to Q10.23 | Nothing |
> | `CR_6` | Q4.1, Q4.2 | Q4.19, Q4.20 | People prove their address with a mailed sign-in link |
> | `CR_6` | Q9.1 | Gone | Every item it left out is done, or said later |
> | `CR_6` | Q9.2 | Q4.18 | Forget reaches web_wallet and web_shop, and each request stays on record until the member answers |
>
> Decisions after instance 7 added Q3.5, Q4.24 to Q4.32, Q6.14 to Q6.17, Q7.5, Q8.24 to Q8.26,
> Q10.24 to Q10.32.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_1 adds the wallet and shop paths. The contacts administrator accepts or rejects KYC for a registered person, and web_wallet enrolls each person it accepts. web_contacts gives web_wallet and web_shop each its own reference for a person who signed in. When web_contacts forgets a person, it asks both members to forget them, and keeps each request on record until the member settles it. A forgotten contact stays on record without any personal detail, so a late report about it still finds it.
2. `scope.federation` · This amends CR_0's `scope.federation`: the `web` federation's manifest now also lets web_contacts ask web_mail_client for each wallet notice, ask web_wallet for each enrollment and each forget, and ask web_shop to forget a person. It lets web_wallet ask web_contacts for a signed-in person's reference, and lets web_shop ask web_contacts to vouch for a signed-in person. The federation's constitution states the duty to forget. web_contacts starts that duty and joins the members' answers.
3. `scope.later` · This change leaves out sending the wallet notice again after a reply other than "notice sent"; a check that the person chose a wallet before KYC, which waits for a guard that compares a field with a fixed value; and changing the current email after a KYC decision, which waits until one change may keep each stage it leaves. Nothing waits on a decision.
4. `purpose.same_as_before` · Every other request, status and record stays as CR_0 states it.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.stage` | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or forgotten | Where a forget request stands |
| `term.kyc_grounds` | A short note of what the KYC review checked. The evidence itself stays outside the service | The KYC evidence |
| `term.pseudonym` | The reference web_contacts gives one member for a signed-in person, so that member serves the person without learning who they are | A sign-in name |
| `term.wallet_holder` | A contact whose wallets web_wallet opened, and whom the wallet notice reached | A User_ID |
| `term.forget` | Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them | Erase some fields |
| `term.forget_request` | web_contacts' record of asking one member to forget one person | A person's own request to be forgotten |
| `term.member` | A domain of the `web` federation. A forget request names the one it asks: web_wallet or web_shop | A person of the staff |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_wallet` | A member. By its key, as CR_0's `policy.members` says | Enrolls a person web_contacts accepted, and replies once their wallets open. Asks web_contacts for its reference for a person who signed in. Settles each request to forget a person | Learn the person's name, email address, contact id or KYC grounds |
| `actor.web_shop` | A member. By its key, as CR_0's `policy.members` says | Asks web_contacts to vouch for a person who signed in. Settles each request to forget a person | Learn the person's name, email address, contact id, wallet address or KYC grounds |
| `actor.contacts_administrator` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `contacts administrator` while they hold the role. The cases use Bhash Ganti, the owner, from the cast | Lists contacts, views any contact, forgets any contact; lists the forget requests that wait, and answers for each missing reply | Register a person, change a person's names or email addresses, or decide their own KYC |

1. `policy.own_kyc` · The contacts administrator never accepts or rejects their own KYC, because nobody decides about themselves. Another administrator does it.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.accept_kyc` | `contacts.accept_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC accepted with its KYC grounds, and asks web_wallet to enroll the person in the same commit |
| `workflow.reject_kyc` | `contacts.reject_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC rejected with its KYC grounds. web_wallet hears nothing |
| `workflow.give_pseudonym` | `contacts.give_pseudonym` | `actor.web_wallet`, through the service `pseudonym` | Gives web_wallet its own reference for a signed-in person at KYC accepted, wallet notice pending or wallet holder |
| `workflow.request_wallet_notice` | `contacts.request_wallet_notice` | `actor.web_wallet`, through its reply "user enrolled" | Moves a contact at KYC accepted to wallet notice pending, and asks web_mail_client for the wallet notice in the same commit |
| `workflow.complete_wallet_notice` | `contacts.complete_wallet_notice` | `actor.web_mail_client`, through its reply "notice sent" | Moves a contact at wallet notice pending to wallet holder |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows contacts at every stage but forgotten, the new stages too |
| `workflow.verify_person` | `contacts.verify` | `actor.web_fun`, through the service `registration` | Answers yes for a registered contact and for each stage after a KYC decision |
| `workflow.confirm_contact_email` | `contacts.confirm_email` | `actor.person`, who signed in with the waiting address | Changes the email of a registered contact alone, as in CR_0, so none after a KYC decision |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Moves a contact at any other stage to forgotten, and erases every personal detail it holds |
| `workflow.ask_web_wallet_to_forget` | `contacts.ask_web_wallet_to_forget` | `event.contact_forgotten`; `actor.web_wallet`, through its reply "user enrolled" about a forgotten contact; or `actor.contacts_administrator`, by hand | Records a forget request and asks web_wallet to forget the person, in one commit |
| `workflow.ask_web_shop_to_forget` | `contacts.ask_web_shop_to_forget` | `event.contact_forgotten`; or `actor.contacts_administrator`, by hand | Records a forget request and asks web_shop to forget the person, in one commit |
| `workflow.settle_forget_request` | `contacts.settle_forget_request` | `actor.web_wallet` or `actor.web_shop`, through its reply "settled"; or `actor.contacts_administrator`, by hand | Moves a forget request to settled |
| `workflow.mark_forget_request_overdue` | `contacts.mark_forget_request_overdue` | web_contacts, when a request waits too long; or `actor.contacts_administrator`, by hand | Moves a forget request to overdue |
| `workflow.list_forget_requests` | `contacts.list_forget_requests` | `actor.contacts_administrator` | Shows the forget requests that wait for an answer |
| `workflow.give_address` | `contacts.give_address` | `actor.web_mail_client`, through the service `address` | Gives the current email of a contact awaiting its notice or its wallet notice |
| `workflow.vouch_for_shopper` | `contacts.vouch_for_shopper` | `actor.web_shop`, through the service `shopper` | Gives web_shop its own reference for a signed-in wallet holder, or nothing |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.kyc_accepted` | `workflow.accept_kyc` | Once per accepted KYC | The contact | Nobody yet |
| `event.kyc_rejected` | `workflow.reject_kyc` | Once per rejected KYC | The contact | Nobody yet |
| `event.pseudonym_given` | `workflow.give_pseudonym` | Once per pseudonym given | Nothing | Nobody yet |
| `event.wallet_notice_requested` | `workflow.request_wallet_notice` | Once per wallet notice requested | The contact | Nobody yet |
| `event.wallet_notice_sent` | `workflow.complete_wallet_notice` | Once per wallet notice that reached the person | The contact | Nobody yet |
| `event.shopper_vouched_for` | `workflow.vouch_for_shopper` | Once per request to vouch | Nothing | Nobody |
| `event.contact_forgotten` | `workflow.forget_contact` | Once per contact forgotten | The contact id | `workflow.ask_web_wallet_to_forget` and `workflow.ask_web_shop_to_forget` |
| `event.web_wallet_asked` | `workflow.ask_web_wallet_to_forget` | Once per request to web_wallet | The forget request | Nobody |
| `event.web_shop_asked` | `workflow.ask_web_shop_to_forget` | Once per request to web_shop | The forget request | Nobody |
| `event.forget_request_settled` | `workflow.settle_forget_request` | Once per request settled | The forget request | Nobody |
| `event.forget_request_overdue` | `workflow.mark_forget_request_overdue` | Once per request overdue | The forget request | Nobody |
| `event.forget_requests_listed` | `workflow.list_forget_requests` | Once per successful run | Nothing | Nobody |

### What we keep

1. `policy.kyc_outside` · The contacts administrator reviews a registered person who wants a wallet outside the service, and records the outcome as accept or reject KYC, with the KYC grounds.
2. `policy.enroll` · On acceptance web_contacts asks web_wallet to enroll the person, in the same commit. The request holds web_contacts' own reference for the person, and nothing else. web_wallet gives the person a User_ID and opens their three wallets. web_contacts never learns the User_ID.
3. `policy.wallet_replies` · web_contacts keeps each reply of web_wallet and web_shop in its trail. The replies "user enrolled" and "settled" start a workflow.
4. `policy.counts_as_registered` · Each stage after a KYC decision counts as registered for other members, which verify the person, and for forget. The list shows the stage. Changing the current email still starts from registered.
5. `policy.wallet_notice` · web_contacts asks web_mail_client for the wallet notice under its own reference for the person. web_mail_client chooses the words, and asks for the address at send time, as it does for the registration notice. Every reply other than "notice sent" leaves the contact at wallet notice pending, and the administrator sees that stage in the list. A reply about a contact forgotten meanwhile changes nothing, because nobody is left to become a wallet holder.
6. `policy.pseudonym` · A person signs in once, with a link. When they open web_wallet's pages, the platform asks web_contacts, on web_wallet's behalf, for its reference for the person. It asks again before a wallet operator opens or closes a wallet, so an operator never acts on their own. The request holds the address the person proved. web_contacts finds the contact whose current email matches that address, ignoring case and repeated spaces. When no such contact exists, the reply gives nothing, and web_wallet sees the person under no name.
7. `policy.new_stages` · The contact's stage gains five values: KYC accepted, KYC rejected, wallet notice pending, wallet holder and forgotten, which takes the place of deleted. Accept and reject KYC write the KYC grounds, which CR_0 declared and nothing wrote until now. Forget still erases them. A late reply about a registration notice finds a forgotten contact as it found a deleted one, and changes nothing.
8. `policy.shop_reaches` · web_shop reaches web_contacts through an interactive request, which the platform relays and names by its sender. The platform asks it on web_shop's behalf when a signed-in person opens web_shop's pages.
9. `policy.own_reference` · web_shop's reference differs from web_wallet's reference for the same person, so the two members cannot match them.
10. `policy.forget_frees` · Forget erases the contact's names, its registration email, current email and waiting email, its KYC grounds and its wallet address. The registration email and the current email are free again. The contact keeps its id, its web wallet choice and the stage forgotten, and none of them names the person. Its contact id is never given again.
11. `policy.forget_reaches_members` · When web_contacts forgets a contact, it asks web_wallet and web_shop to forget the person, each under its own reference for them. Each member answers settled, whether or not it knew the person.
12. `policy.late_enrollment` · web_wallet may report an enrollment after web_contacts forgot the person, because the two requests travel apart. web_contacts then asks web_wallet to forget the person again.
13. `policy.forget_wait` · A member settles a forget request within `setting.forget_wait`. After that, web_contacts marks the request overdue. A late answer still settles it. An answer to a request the administrator has settled by hand changes nothing. A member that refuses the request has not settled it, so the request keeps waiting.
14. `policy.who_answers` · The contacts administrator answers for a missing reply. The list shows them each request that waits. They may ask the member again. They may settle a request by hand, once the member's owner confirms that the member forgot the person.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.pseudonym_wait` | How long the pseudonym service may take | 30 seconds |
| `setting.shopper_wait` | How long the shopper service may take | 30 seconds |
| `setting.forget_wait` | How long a member may take to settle a forget request | 86,400 seconds, one day |

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.contact` | `first_name` | The person's first name, until web_contacts forgets them. Every other contact has one | As typed | `workflow.forget_contact` erases it |
| `record.forget_request` | `forget_request_id` | An identifier the service assigns when web_contacts asks | As given | Nobody |
| `record.forget_request` | `contact` | The contact id of the forgotten person | As given | Nobody |
| `record.forget_request` | `member` | The member asked: web_wallet or web_shop | As given | Nobody |
| `record.forget_request` | `stage` | Asked, settled or overdue | One of the stages | `workflow.settle_forget_request` and `workflow.mark_forget_request_overdue` |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.accept` | `record.contact` | Registered | `workflow.accept_kyc` | KYC accepted |
| `transition.reject` | `record.contact` | Registered | `workflow.reject_kyc` | KYC rejected |
| `transition.wallet_notice` | `record.contact` | KYC accepted | `workflow.request_wallet_notice` | Wallet notice pending |
| `transition.wallet_holder` | `record.contact` | Wallet notice pending | `workflow.complete_wallet_notice` | Wallet holder |
| `transition.forget_any` | `record.contact` | Every stage but forgotten | `workflow.forget_contact` | Forgotten |
| `transition.ask_web_wallet` | `record.forget_request` | Nothing | `workflow.ask_web_wallet_to_forget` | Asked |
| `transition.ask_web_shop` | `record.forget_request` | Nothing | `workflow.ask_web_shop_to_forget` | Asked |
| `transition.settle` | `record.forget_request` | Asked or overdue | `workflow.settle_forget_request` | Settled |
| `transition.overdue` | `record.forget_request` | Asked | `workflow.mark_forget_request_overdue` | Overdue |

1. `privacy.pseudonym` · A pseudonym reply holds only web_wallet's own reference for the person, which differs from every other member's. It never holds the contact id, a name or an address. web_contacts keeps no copy beyond its trail entry, which holds no reference.
2. `privacy.member_requests` · An enrollment, a wallet notice request and a forget request each hold only the reference of the member it goes to.
3. `privacy.other_members` · web_wallet and web_shop each keep a record under web_contacts' reference for the person, so web_contacts asks both to forget them. web_mail_client keeps no record about a person, so web_contacts asks it nothing.
4. `privacy.forget_request` · A forget request holds a contact id and a member's name, and no personal detail. Each member hears only its own reference for the person, so two members cannot match what they were asked.
5. `privacy.vouch` · The activity trail keeps each request to vouch, and never the reference it gave.
6. `privacy.protected_fields` · Every field of the contact keeps the class CR_0 gave it. No workflow shows the KYC grounds or the wallet address. A forget request holds no protected field.

### Rules for every workflow

1. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
2. `testing.after_kyc` · The examples use the cast of CR_0. Each case starts from the earlier cases it names.
