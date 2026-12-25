# CR_6 Contract · web_contacts

## Non-authoritative

> CR_6 makes forgetting reach every member that knows a person, and proves that it did. web_contacts
> erases the contact and asks web_wallet and web_shop to forget the person. It keeps each request on
> record until the member answers. When an answer is late, the contacts administrator sees it. When
> web_wallet reports an enrollment for a person web_contacts already forgot, web_contacts asks it to
> forget them again. This change holds only what it changes: the tools compose it with the earlier CRs
> into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · web_contacts asks each member that keeps a record about a person to forget them, and keeps each request on record until the member settles it. A forgotten contact stays on record without any personal detail, so a late report about it still finds it.
2. `scope.federation` · This amends CR_3's `scope.federation`: the `web` federation's manifest now also lets web_contacts ask web_shop to forget a person. The federation's constitution states the duty to forget. web_contacts starts that duty and joins the members' answers.
3. `scope.later` · This amends CR_3's `scope.later`: web_shop now learns that a person is forgotten. Nothing waits on a decision.
4. `purpose.same_as_before` · Every other request, status and record stays as the earlier changes state it.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.forget` | Erase every personal detail of a contact for good, which frees its addresses, and ask each member that keeps a record about the person to forget them | Erase some fields |
| `term.forget_request` | web_contacts' record of asking one member to forget one person | A person's own request to be forgotten |
| `term.member` | A domain of the `web` federation. A forget request names the one it asks: web_wallet or web_shop | A person of the staff |
| `term.stage` | Where a contact stands: awaiting notice, registered, notice failed, notice uncertain, KYC accepted, KYC rejected, wallet notice pending, wallet holder or forgotten | Where a forget request stands |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.contacts_administrator` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `contacts administrator` while they hold the role. The cases use Bhash Ganti, the owner, from the cast | Lists contacts, views any contact, forgets any contact; lists the forget requests that wait, and answers for each missing reply | Register a person, or change a person's names or email addresses |
| `actor.web_wallet` | A member. The name web_wallet, which the platform gives a request or reply it relays from that member | Enrolls a person web_contacts accepted, and replies once their wallets open. Asks web_contacts for its reference for a person who signed in. Settles each request to forget a person | Learn the person's name, email address, contact id or KYC grounds |
| `actor.web_shop` | A member. The name web_shop, which the platform gives a request or reply it relays from that member | Asks web_contacts to vouch for a person who signed in. Settles each request to forget a person | Learn the person's name, email address, contact id, wallet address or KYC grounds |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.forget_contact` | `contacts.forget` | `actor.person`, `actor.contacts_administrator` | Moves a contact at any other stage to forgotten, and erases every personal detail it holds |
| `workflow.ask_web_wallet_to_forget` | `contacts.ask_web_wallet_to_forget` | `event.contact_forgotten`; `actor.web_wallet`, through its reply "user enrolled" about a forgotten contact; or `actor.contacts_administrator`, by hand | Records a forget request and asks web_wallet to forget the person, in one commit |
| `workflow.ask_web_shop_to_forget` | `contacts.ask_web_shop_to_forget` | `event.contact_forgotten`; or `actor.contacts_administrator`, by hand | Records a forget request and asks web_shop to forget the person, in one commit |
| `workflow.settle_forget_request` | `contacts.settle_forget_request` | `actor.web_wallet` or `actor.web_shop`, through its reply "settled"; or `actor.contacts_administrator`, by hand | Moves a forget request to settled |
| `workflow.mark_forget_request_overdue` | `contacts.mark_forget_request_overdue` | web_contacts, when a request waits too long; or `actor.contacts_administrator`, by hand | Moves a forget request to overdue |
| `workflow.list_forget_requests` | `contacts.list_forget_requests` | `actor.contacts_administrator` | Shows the forget requests that wait for an answer |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.contact_forgotten` | `workflow.forget_contact` | Once per contact forgotten | The contact id | `workflow.ask_web_wallet_to_forget` and `workflow.ask_web_shop_to_forget` |
| `event.web_wallet_asked` | `workflow.ask_web_wallet_to_forget` | Once per request to web_wallet | The forget request | Nobody |
| `event.web_shop_asked` | `workflow.ask_web_shop_to_forget` | Once per request to web_shop | The forget request | Nobody |
| `event.forget_request_settled` | `workflow.settle_forget_request` | Once per request settled | The forget request | Nobody |
| `event.forget_request_overdue` | `workflow.mark_forget_request_overdue` | Once per request overdue | The forget request | Nobody |
| `event.forget_requests_listed` | `workflow.list_forget_requests` | Once per successful run | Nothing | Nobody |

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.contact` | `first_name` | The person's first name, until web_contacts forgets them. Every other contact has one | As typed | `workflow.forget_contact` erases it |
| `record.forget_request` | `forget_request_id` | An identifier the service assigns when web_contacts asks | As given | Nobody |
| `record.forget_request` | `contact` | The contact id of the forgotten person | As given | Nobody |
| `record.forget_request` | `member` | The member asked: web_wallet or web_shop | As given | Nobody |
| `record.forget_request` | `stage` | Asked, settled or overdue | One of the stages | `workflow.settle_forget_request` and `workflow.mark_forget_request_overdue` |

1. `policy.forget_frees` · Forget erases the contact's names, its registration email and current email, its KYC grounds and its wallet address. Both addresses are free again. The contact keeps its id, its web wallet choice and the stage forgotten, and none of them names the person. Its contact id is never given again.
2. `policy.forget_reaches_members` · When web_contacts forgets a contact, it asks web_wallet and web_shop to forget the person, each under its own reference for them. Each member answers settled, whether or not it knew the person.
3. `policy.late_enrollment` · web_wallet may report an enrollment after web_contacts forgot the person, because the two requests travel apart. web_contacts then asks web_wallet to forget the person again.
4. `policy.forget_wait` · A member settles a forget request within `setting.forget_wait`. After that, web_contacts marks the request overdue. A late answer still settles it. A member that refuses the request has not settled it, so the request keeps waiting.
5. `policy.who_answers` · The contacts administrator answers for a missing reply. The list shows them each request that waits. They may ask the member again. They may settle a request by hand, once the member's owner confirms that the member forgot the person.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.forget_wait` | How long a member may take to settle a forget request | 86,400 seconds, one day |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.forget_any` | `record.contact` | Every stage but forgotten | `workflow.forget_contact` | Forgotten |
| `transition.ask_web_wallet` | `record.forget_request` | Nothing | `workflow.ask_web_wallet_to_forget` | Asked |
| `transition.ask_web_shop` | `record.forget_request` | Nothing | `workflow.ask_web_shop_to_forget` | Asked |
| `transition.settle` | `record.forget_request` | Asked or overdue | `workflow.settle_forget_request` | Settled |
| `transition.overdue` | `record.forget_request` | Asked | `workflow.mark_forget_request_overdue` | Overdue |

1. `privacy.other_members` · web_wallet and web_shop each keep a record under web_contacts' reference for the person, so web_contacts asks both to forget them. web_mail_client keeps no record about a person, so web_contacts asks it nothing.
2. `privacy.forget_request` · A forget request holds a contact id and a member's name, and no personal detail. Each member hears only its own reference for the person, so two members cannot match what they were asked.

### Rules for every workflow

1. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
2. `testing.cast` · The examples use the cast of CR_0. Each case starts from the earlier cases it names.
