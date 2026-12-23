# CR_2 Contract · web_contacts

## Non-authoritative

> CR_2 is the wallet path of the `web` federation. The contacts administrator accepts or rejects KYC
> for a registered person. On acceptance web_contacts asks web_wallet to enroll the person. Once
> web_wallet opens their wallets, web_contacts asks web_mail_client to tell them, and the sent notice
> makes them a wallet holder. When they sign in, web_contacts gives web_wallet its own reference for
> them. A forget now reaches web_wallet. This change holds only what it changes: the tools compose
> it with CR_0 and CR_1 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_2 adds KYC, the wallet enrollment, the wallet notice and the pseudonym web_wallet asks for. A forget now asks web_wallet to forget the person too.
2. `scope.federation` · This amends CR_1's `scope.federation`: the `web` federation's manifest now also lets web_contacts ask web_mail_client for each wallet notice, and ask web_wallet for each enrollment and each forget. It lets web_wallet ask web_contacts for a signed-in person's reference.
3. `scope.later` · This change leaves out sending the wallet notice again after a reply other than "notice sent"; a check that the person chose a wallet before KYC, which waits for a guard that compares a field with a fixed value; changing the current email after a KYC decision, which waits until one change may keep each stage it leaves; and login with a link, which a later slice adds. Until then the platform takes the sign-in name on trust, and a pseudonym is only as sure as that name. Nothing waits on a decision.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.stage` | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or deleted | A wallet's kind |
| `term.kyc_grounds` | A short note of what the KYC review checked. The evidence itself stays outside the service | The KYC evidence |
| `term.pseudonym` | The reference web_contacts gives one member for a signed-in person, so that member serves the person without learning who they are | A sign-in name |
| `term.wallet_holder` | A contact whose wallets web_wallet opened, and whom the wallet notice reached | A User_ID |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_wallet` | The name web_wallet, which the platform gives a request or reply it relays from that member | Enrolls a person web_contacts accepted, and replies once their wallets open. Asks web_contacts for its reference for a person who signed in | Learn the person's name, email address, contact id or KYC grounds |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.accept_kyc` | `contacts.accept_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC accepted with its KYC grounds, and asks web_wallet to enroll the person in the same commit |
| `workflow.reject_kyc` | `contacts.reject_kyc` | `actor.contacts_administrator` | Moves a registered contact to KYC rejected with its KYC grounds. web_wallet hears nothing |
| `workflow.give_pseudonym` | `contacts.give_pseudonym` | `actor.web_wallet`, through the service `pseudonym` | Gives web_wallet its own reference for a signed-in person at KYC accepted, wallet notice pending or wallet holder |
| `workflow.request_wallet_notice` | `contacts.request_wallet_notice` | `actor.web_wallet`, through its reply "user enrolled" | Moves a contact at KYC accepted to wallet notice pending, and asks web_mail_client for the wallet notice in the same commit |
| `workflow.complete_wallet_notice` | `contacts.complete_wallet_notice` | `actor.web_mail_client`, through its reply "notice sent" | Moves a contact at wallet notice pending to wallet holder |
| `workflow.list_contacts` | `contacts.list` | `actor.contacts_administrator` | Shows contacts at every stage but deleted, the new stages too |
| `workflow.verify_person` | `contacts.verify` | `actor.member_domain` | Answers yes for a registered contact and for each stage after a KYC decision |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Forgets a contact at every stage but deleted, and asks web_wallet to forget the person in the same commit |
| `workflow.give_address` | `contacts.give_address` | `actor.web_mail_client`, through the service `address` | Gives the current email of a contact awaiting its notice or its wallet notice |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.kyc_accepted` | `workflow.accept_kyc` | Once per accepted KYC | The contact | Nobody yet |
| `event.kyc_rejected` | `workflow.reject_kyc` | Once per rejected KYC | The contact | Nobody yet |
| `event.pseudonym_given` | `workflow.give_pseudonym` | Once per pseudonym given | Nothing | Nobody yet |
| `event.wallet_notice_requested` | `workflow.request_wallet_notice` | Once per wallet notice requested | The contact | Nobody yet |
| `event.wallet_notice_sent` | `workflow.complete_wallet_notice` | Once per wallet notice that reached the person | The contact | Nobody yet |

### What we keep

1. `policy.kyc_outside` · The contacts administrator reviews a registered person who wants a wallet outside the service, and records the outcome as accept or reject KYC, with the KYC grounds.
2. `policy.enroll` · On acceptance web_contacts asks web_wallet to enroll the person, in the same commit. The request holds web_contacts' own reference for the person, and nothing else. web_wallet gives the person a User_ID and opens their three wallets. web_contacts never learns the User_ID.
3. `policy.wallet_replies` · web_contacts keeps web_wallet's replies to an enrollment and to a forget in its trail. Only the reply "user enrolled" starts a workflow.
4. `policy.counts_as_registered` · Each stage after a KYC decision counts as registered for other members, which verify the person, and for forget. The list shows the stage. Changing the current email still starts from registered.
5. `policy.wallet_notice` · web_contacts asks web_mail_client for the wallet notice under its own reference for the person. web_mail_client chooses the words, and asks for the address at send time, as it does for the registration notice. Every reply other than "notice sent" leaves the contact at wallet notice pending, and the administrator sees that stage in the list.
6. `policy.pseudonym` · A person signs in once, by name. When they open web_wallet's pages, the platform asks web_contacts, on web_wallet's behalf, for its reference for the person. The request holds the sign-in name. web_contacts finds the contact whose current email matches the name, ignoring case and repeated spaces. When no such contact exists, the reply gives nothing, and web_wallet sees the person under no name.
7. `policy.forget_reaches_wallet` · When web_contacts forgets a contact, it asks web_wallet to forget the person, under web_contacts' own reference for them, in the same commit. web_wallet refuses a reference that names no user, so a person who never held a wallet changes nothing there.
8. `policy.new_stages` · The contact's stage gains four values: KYC accepted, KYC rejected, wallet notice pending and wallet holder. Accept and reject KYC write the KYC grounds, which CR_0 declared and nothing wrote until now. Forget still erases them.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.pseudonym_wait` | How long the pseudonym service may take | 30 seconds |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.accept` | `record.contact` | Registered | `workflow.accept_kyc` | KYC accepted |
| `transition.reject` | `record.contact` | Registered | `workflow.reject_kyc` | KYC rejected |
| `transition.wallet_notice` | `record.contact` | KYC accepted | `workflow.request_wallet_notice` | Wallet notice pending |
| `transition.wallet_holder` | `record.contact` | Wallet notice pending | `workflow.complete_wallet_notice` | Wallet holder |
| `transition.forget_any` | `record.contact` | Every stage but deleted | `workflow.forget_contact` | Deleted |

1. `privacy.pseudonym` · A pseudonym reply holds only web_wallet's own reference for the person, which differs from every other member's. It never holds the contact id, a name or an address. web_contacts keeps no copy beyond its trail entry, which holds no reference.
2. `privacy.member_requests` · An enrollment, a wallet notice request and a forget request each hold only the reference of the member it goes to.

### Rules for every workflow

1. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
2. `testing.after_kyc` · The examples use the cast of CR_0. A case at a later stage starts from the earlier cases it names.
