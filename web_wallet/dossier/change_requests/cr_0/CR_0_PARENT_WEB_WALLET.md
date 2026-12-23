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

## Authoritative

### Purpose and scope

1. `scope.owner` · CR_0 creates the new domain `web_wallet`. The web_wallet owner decides every rule here.
2. `purpose.summary` · When KYC accepts a person who asked for a wallet, web_contacts asks web_wallet to enroll them, under web_contacts' own reference for the person. The identity subdomain gives the person a User_ID, and the wallet subdomain opens their three wallets under it. A person who signed in lists their own wallets, under web_contacts' reference for them. When web_contacts forgets the person, it asks web_wallet to forget them too, and web_wallet deletes their user. The wallets stay, tied to nobody.
3. `purpose.registered_people` · web_wallet opens and keeps wallets for people that web_contacts has registered and KYC has accepted.
4. `purpose.financial_identity` · web_wallet knows each person by a financial identity, the User_ID, and never by who they are. web_contacts knows who they are, and never which wallet they hold.
5. `purpose.user_id` · The identity subdomain gives each wallet user one User_ID. The User_ID is opaque and never changes, and the service works it out from no personal detail.
6. `purpose.three_kinds` · One User_ID holds several wallets, each with its own wallet address and kind: ETH for ether, BTC for bitcoin, or USD for US dollars. Enrollment opens one of each kind. The wallet subdomain hears `event.user_enrolled` and opens the three wallets under the User_ID, each in a run of its own, by an operation of its own.
7. `scope.authority` · web_wallet claims authority of its own. It keeps people's financial identities, so its owner, not the platform's domains authority, decides every change to its rules. web_wallet reads no other domain.
8. `scope.federation` · The `web` federation may compose web_wallet. Its manifest lets web_contacts ask web_wallet to enroll a person and to forget one, and lets web_wallet ask web_contacts for its reference for a signed-in person. No other federation may compose web_wallet.
9. `scope.subdomains` · web_wallet has two subdomains. The identity subdomain keeps the users: each User_ID and its contact reference. The wallet subdomain keeps the wallets. Each runs its own workflows, and changes only its own records.
10. `scope.person` · A person signs in once, by name. When they open web_wallet's pages, the platform asks web_contacts for web_wallet's reference for them, and web_wallet sees them only under that reference. web_wallet never learns their name or email address. A person lists their own wallets, and never reaches another person's wallet.
11. `scope.later` · This change leaves out personal profiles, KYC and its evidence, which web_contacts keeps; a wallet address worked out from a key, holding keys, balances and transactions, so until then each wallet's address is an opaque account number that no ether, bitcoin or dollar can reach; closing a wallet; a pseudonymous identity for any domain but web_wallet; paying web_shop from a wallet; telling web_contacts that the wallets opened, and the wallet notice; a person opening another wallet themselves; closing or deleting the wallets of a forgotten user, once wallets hold money; and login with a link, which a later slice adds. Until then the platform takes the sign-in name on trust, and web_contacts' reference for a person is only as sure as that name. Nothing waits on a decision.

| Name | Later change | What it does |
| --- | --- | --- |
| `scope.kyc_enrollment` | web_contacts `CR_2`, the wallet path | KYC accepts a person who asked for a wallet, and web_contacts requests an enrollment. web_contacts hears the reply, keeps it in its trail, and hears nothing when the wallets open |

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.contact_reference` | web_contacts' own reference for a person, which it gives web_wallet alone. Only web_contacts can tell which contact it names | The contact id |
| `term.user` | One enrolled person, as web_wallet knows them. As an input, its User_ID | A contact |
| `term.user_id` | The opaque identifier the service assigns a user at enrollment. It never changes | The wallet address |
| `term.enroll` | Create a user, with a new User_ID, for web_contacts' reference | Open a wallet |
| `term.wallet` | One account a user holds. As an input, its wallet address | The user |
| `term.wallet_address` | The identifier the service assigns a wallet when it opens | The User_ID |
| `term.forget` | web_contacts deletes a contact and asks web_wallet to forget the person, and web_wallet deletes their user. Nobody can then link the User_ID to the person | Delete a wallet |
| `term.kind` | What a wallet holds: ETH, BTC or USD | The wallet address |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_contacts` | By the name `web_contacts`, which the platform gives a service request it relays from that member | Asks web_wallet to enroll a person KYC accepted, and to forget a person web_contacts forgot | Learn a User_ID or a wallet address |
| `actor.person` | By web_contacts' reference for them, which the platform asks web_contacts for when a signed-in person opens web_wallet's pages | Lists their own wallets | See another person's wallets, or learn which contact a reference names |
| `actor.wallet_operator` | One of the support staff. Signs in as `wallet operator`, taken on trust until login arrives | Lists the wallets; opens another wallet for a User_ID | See a user's contact reference; enroll anyone |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.enroll_user` | `wallet.enroll` | `actor.web_contacts`, through the service `enroll` | Creates a user with a new User_ID |
| `workflow.open_wallet` | `wallet.open` | `actor.wallet_operator` | Opens another wallet of a given kind |
| `workflow.list_wallets` | `wallet.list` | `actor.wallet_operator` | Shows the wallets |
| `workflow.open_eth_wallet` | `wallet.open_eth` | `event.user_enrolled`, or `actor.wallet_operator` | Opens an ETH wallet |
| `workflow.open_btc_wallet` | `wallet.open_btc` | `event.user_enrolled`, or `actor.wallet_operator` | Opens a BTC wallet |
| `workflow.open_usd_wallet` | `wallet.open_usd` | `event.user_enrolled`, or `actor.wallet_operator` | Opens a USD wallet |
| `workflow.list_my_wallets` | `wallet.my_wallets` | `actor.person` | Shows a person the wallets their own user holds |
| `workflow.forget_user` | `wallet.forget` | `actor.web_contacts`, through the service `forget` | Deletes the user web_contacts' reference names. The wallets stay |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.user_enrolled` | `workflow.enroll_user` | Once per successful run | The User_ID alone | `workflow.open_eth_wallet`, `workflow.open_btc_wallet` and `workflow.open_usd_wallet`, inside web_wallet |
| `event.wallet_opened` | `workflow.open_wallet` | Once per successful run | The wallet | Nobody |
| `event.wallets_listed` | `workflow.list_wallets` | Once per successful run | Nothing | Nobody |
| `event.eth_wallet_opened` | `workflow.open_eth_wallet` | Once per successful run | The wallet | Nobody |
| `event.btc_wallet_opened` | `workflow.open_btc_wallet` | Once per successful run | The wallet | Nobody |
| `event.usd_wallet_opened` | `workflow.open_usd_wallet` | Once per successful run | The wallet | Nobody |
| `event.my_wallets_listed` | `workflow.list_my_wallets` | Once per successful run | Nothing | Nobody |
| `event.user_forgotten` | `workflow.forget_user` | Once per successful run | Nothing | Nobody |

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.user` | `user_id` | The User_ID, which the service assigns | A keyed address | Nobody |
| `record.user` | `contact_reference` | web_contacts' reference for the person, unique within the service | Exactly as given | `workflow.forget_user` erases it |
| `record.user` | `stage` | Active or deleted | One of the stages | `workflow.forget_user` |
| `record.wallet` | `wallet_address` | The wallet address, which the service assigns | A keyed address | Nobody |
| `record.wallet` | `user` | The User_ID it opened under: the account that owns the wallet | Exactly as given | Nobody in CR_0 |
| `record.wallet` | `kind` | ETH, BTC or USD | One of the kinds | Nobody in CR_0 |
| `record.wallet` | `stage` | Open | One of the stages | Nobody in CR_0 |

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
| `transition.forget` | `record.user` | active | `workflow.forget_user` | deleted |

1. `policy.forget` · web_contacts forgets a person by deleting the contact, and asks web_wallet to forget them. web_wallet deletes the user, with its contact reference, and deleted is final. The wallets stay, tied to nobody anyone can name.
2. `privacy.no_profile` · web_contacts alone keeps personal profiles and KYC evidence. web_wallet keeps no name, no email address and no KYC evidence.
3. `privacy.reference_in_identity` · The identity subdomain alone keeps web_contacts' reference for the person, on the user. The wallet subdomain never reads it, and web_contacts never learns the User_ID. The wallet subdomain reads a user only to check that the User_ID names an active user. The platform resolves a person to their user through the identity subdomain's record before an operation runs, so no wallet workflow reads a reference.
4. `privacy.pseudonym` · web_wallet pseudonymizes a wallet user. web_contacts can tell which contact a reference names until it forgets the contact, so a User_ID is personal data until then.
5. `privacy.own_wallets` · Each wallet belongs to its user. A list under a person's account shows only the wallets that account owns. The wallet operator's list still shows every wallet.
6. `privacy.nothing_out` · No event carries a reference. `event.user_enrolled` carries the User_ID alone, and stays inside web_wallet. No reply gives a User_ID or a wallet address. No workflow shows a contact reference to anyone.
7. `privacy.activity_trail` · Each request, answered or refused, adds one entry to the activity trail: who asked, the operation, the time, the request identity, the record's identity when there is one, and the outcome.
8. `privacy.platform_gaps` · Today the two subdomains share one store, reader standing covers the whole platform, and the platform's evidence keeps each request's plain values. The platform ledger closes these three gaps for every domain alike, and web_wallet proceeds meanwhile.

### Rules for every workflow

1. `policy.no_authority_from_ids` · An identifier grants no authority. Each call still needs its own authorization. The service refuses a caller who may not start a workflow with “Not authorized.”
2. `policy.retries` · A request may carry a request identity. When a request arrives again under the same identity, the platform repeats the first outcome, and changes nothing. A repeated enrollment therefore keeps one User_ID and opens one wallet of each kind. The platform refuses the same identity with other input.
3. `testing.references` · A reference is an opaque value web_contacts gives. The cases use `a1f4e09c` for Bachi Peachy and `5c7d2e81` for Bachi, who holds no wallet, both from the cast in `pgc-ri2-conformance/cast/CAST.json`. No case names a person to web_wallet.
