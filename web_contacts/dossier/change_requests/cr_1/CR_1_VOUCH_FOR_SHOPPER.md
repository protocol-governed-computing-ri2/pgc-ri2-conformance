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

### What the caller does

1. `input.start` · The platform asks, on web_shop's behalf, whether the person who signed in holds a wallet. The request holds the sign-in name.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `current_email` | Current email | The name the person signed in with | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_shop | “Not authorized.” |

### What happens after the checks pass

1. `step.find` · Find the wallet holder whose current email matches the name, ignoring case and repeated spaces. A person at wallet notice pending is not yet a wallet holder.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.vouched` | Shopper vouched for | web_shop's own reference for the person, or nothing for anyone but a wallet holder | Nothing. `event.shopper_vouched_for` is announced |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.wallet_holder` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_shop asks about `bachi.peachy@omnibachi.org` | Shopper vouched for |
| `case.only_web_shop` | Bachi Peachy a wallet holder as in `complete_wallet_notice/case.notice_sent` | web_wallet asks the same | `rule.permission` |
