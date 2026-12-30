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

### What the caller does

1. `input.start` · The platform asks, on web_wallet's behalf, for web_contacts' reference for the person who signed in. The request holds the sign-in name.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | The name the person signed in with | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_wallet | “Not authorized.” |

### What happens after the checks pass

1. `step.find` · Find the contact at KYC accepted, wallet notice pending or wallet holder whose current email matches the name, ignoring case and repeated spaces.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.given` | Pseudonym given | web_wallet's own reference for the person, or nothing when no contact matches | Nothing. `event.pseudonym_given` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.kyc_accepted` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
| `case.person_may_not_ask` | Bachi Peachy at KYC accepted as in `accept_kyc/case.administrator_accepts` | Bachi Peachy asks for a pseudonym herself | `rule.permission` |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_wallet asks for its reference for `bachi.peachy@omnibachi.org` | Pseudonym given |
