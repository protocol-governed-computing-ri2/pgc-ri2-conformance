# CR_1 · Vouch for shopper

## Non-authoritative

> web_shop learns only its own reference for a wallet holder.
>
> ## Problem statement · Vouch for shopper
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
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
> ### Q4 · How does the interaction start and end?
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
> | Value | Current setting |
> | --- | --- |
> | `Q4.32` The shopper service's wait | 30 seconds |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.8 | For whom does web_contacts vouch, and what does web_shop learn? | Q4.19 to Q4.23 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.13` The activity trail keeps each request to vouch, and never the reference it gave.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.4 | What does web_contacts keep about a request to vouch? | Q6.13 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.4` Vouch for shopper announces "shopper vouched for", which carries nothing. Nobody hears it.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.4 | Which event does the change announce, and who hears it? | Q7.4 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.19` Workflow | `DBWF_VOUCH_FOR_SHOPPER` |
> | `Q8.20` Event | "shopper vouched for" |
> | `Q8.22` Public name | `contacts.vouch_for_shopper` |
> | `Q8.23` Service | `shopper`, which web_contacts serves |
>
> ### Q10 · Can you give examples?
>
> `Q10.21` The examples use the cast of `CR_0`.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.22` Bachi Peachy a wallet holder | web_shop asks about `bachi.peachy@omnibachi.org` | Shopper vouched for |
> | `Q10.23` Bachi Peachy a wallet holder | web_wallet asks the same | Refused: "Not authorized." |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.4 | Which success and refusal show it, with real values? | Q10.21 to Q10.23 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Vouch for shopper
why: web_shop learns only its own reference for a wallet holder.

# It starts when web_shop asks for "shopper", giving the current email, and we answer within 30 seconds, while the asker waits.
On its own · web_shop asks:
  category: Trigger
  starts when:
    member: web_shop
    request: shopper
    fields: [current email]
    answer within: 30 seconds
    the asker: waits
  because: a person signs in once, and web_shop sees them only under its own reference
  from: [Q3.3, Q3.4, Q4.19, Q4.23, Q4.32, Q8.23]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# "shopper vouched for" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: shopper vouched for
  from: [Q7.4, Q8.20]

# The answer is the contact's reference, if it is at "wallet holder".
They see · reference:
  category: Response
  answers:
    value: the contact's reference, if it is at "wallet holder"
  examples:
    a person at wallet notice pending: nothing
  from: [Q4.20, Q4.21, Q4.22]

# ---- Shared rules that also apply ----
# Email address: An email address has one @, text before the @, a dot after the @ with text on both sides and no blank inside.
# Same address: An email address is the same as another when only letter case or the spaces at either end differ.
# Registration email never changes: We must never change a contact's registration email.
# Nothing personal in an announcement: An announcement must never carry a contact's names, contact details, identity check or wallet link.
# KYC grounds and wallet address stay hidden: Nobody may see a contact's KYC grounds or wallet address.
# With every workflow: Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.wallet_holder:
    title: web_contacts vouches for a wallet holder
    caller: web_shop
    start: wallet holder
    request: {contact: bachi.peachy@omnibachi.org}
    then: shopper vouched for
    learns: the reference of register_contact/case.wants_wallet
    because: a wallet holder has the address
    from: [Q10.22]
  case.only_web_shop:
    title: Only web_shop asks web_contacts to vouch for a shopper
    caller: web_wallet
    start: wallet holder
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: each member asks only for its own reference
    from: [Q10.23]
  case.wallet_notice_pending:
    title: Nobody shops before the wallet notice reaches them
    caller: web_shop
    start: wallet notice pending
    request: {contact: bachi.peachy@omnibachi.org}
    then: shopper vouched for
    learns: nothing
    because: the person is no wallet holder yet
    from: [Q4.21]
```
