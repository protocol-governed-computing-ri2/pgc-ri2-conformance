# CR_1 · Give pseudonym

## Non-authoritative

> web_wallet learns only its own reference for a signed-in person.
>
> ## Problem statement · Give pseudonym
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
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
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.9` **Give a pseudonym.** A person signs in once, with a link mailed to their address. When
>    they open web_wallet's pages, the platform asks web_contacts, on web_wallet's behalf, for its
>    reference for the person. The request holds the address the person proved.
> 2. `Q4.10` web_contacts finds the contact at KYC accepted, wallet notice pending or wallet holder
>    whose current email matches that address, ignoring case and repeated spaces. Its reply gives
>    web_wallet's own reference for that contact, and nothing else. When no such contact exists, the
>    reply gives nothing, and web_wallet sees the person under no name.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.31` The pseudonym service's wait | 30 seconds |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.6` A pseudonym reply holds only web_wallet's own reference for the person, which differs from
>    every other member's. It never holds the contact id, a name or an address, and web_contacts keeps
>    no copy beyond its trail entry, which holds no reference.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.8` Pseudonym | The reference web_contacts gives one member for a signed-in person, so that member serves the person without learning who they are | A sign-in name |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.6` Workflow | `DBWF_GIVE_PSEUDONYM` |
> | `Q8.8` Event | "pseudonym given" |
> | `Q8.10` Public name | `contacts.give_pseudonym` |
> | `Q8.12` Service | `pseudonym`, which web_contacts serves |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.11` Bachi Peachy at KYC accepted | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
> | `Q10.12` Bachi Peachy at KYC accepted | Bachi Peachy asks for a pseudonym herself | Refused: "Not authorized." |
> | `Q10.19` Bachi Peachy a wallet holder | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### Rules

```yaml
workflow: Give pseudonym
why: web_wallet learns only its own reference for a signed-in person.

# It starts when web_wallet asks for "pseudonym", giving the current email, and we answer within 30 seconds, while the asker waits.
On its own · web_wallet asks:
  category: Trigger
  starts when:
    member: web_wallet
    request: pseudonym
    fields: [current email]
    answer within: 30 seconds
    the asker: waits
  because: a person signs in once, and web_wallet sees them only under its own reference
  from: [Q3.1, Q3.2, Q4.9, Q4.31, Q8.12]

They give:
  contact: {is: a contact, by: current email, if left out: we refuse}

# "pseudonym given" is announced.
Then, all or nothing:
  category: Action
  announced:
    event: pseudonym given
  from: [Q8.8]

# The answer is the contact's reference, if it is at "KYC accepted", "wallet notice pending" or "wallet holder".
They see · reference:
  category: Response
  answers:
    value: the contact's reference, if it is at "KYC accepted", "wallet notice pending" or "wallet holder"
  examples:
    a person at KYC rejected: nothing
  from: [Q4.10, Q6.6, Q6.8]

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
  case.kyc_accepted:
    title: web_wallet gets its reference for a person at KYC accepted
    caller: web_wallet
    start: KYC accepted
    request: {contact: bachi.peachy@omnibachi.org}
    then: pseudonym given
    learns: the reference of register_contact/case.wants_wallet
    because: a contact at KYC accepted has the address
    from: [Q10.11]
  case.person_may_not_ask:
    title: Only web_wallet asks for a pseudonym
    caller: Bachi Peachy
    start: KYC accepted
    request: {contact: bachi.peachy@omnibachi.org}
    refused by: no grant
    because: only web_wallet asks for a pseudonym
    from: [Q10.12]
  case.wallet_holder:
    title: web_wallet gets its reference for a wallet holder
    caller: web_wallet
    start: wallet holder
    request: {contact: bachi.peachy@omnibachi.org}
    then: pseudonym given
    learns: the reference of register_contact/case.wants_wallet
    because: a wallet holder has the address
    from: [Q10.19]
  case.kyc_rejected:
    title: web_wallet gets no reference for a rejected person
    caller: web_wallet
    start: KYC rejected
    request: {contact: bachi.peachy@omnibachi.org}
    then: pseudonym given
    learns: nothing
    because: the person holds no wallet
    from: [Q4.10]
```
