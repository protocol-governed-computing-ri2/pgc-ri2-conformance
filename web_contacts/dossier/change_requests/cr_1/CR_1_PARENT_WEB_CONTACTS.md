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
