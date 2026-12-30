# CR_0 · Send notice

## Non-authoritative

> web_contacts thanks each person it registers, through the owner's mailbox.
>
> ## Problem statement · Send notice
>
> The [parent](CR_0_PARENT_WEB_MAIL_CLIENT.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.7` web_contacts, the contacts service | Asks for a notice to a registered person, naming the person by its own reference. Gives the person's address when web_mail_client asks for it | Send any other message, or read the inbox |
>
> `Q3.8` web_contacts reaches web_mail_client through a service request, which the platform relays
> and names by its sender. It knows web_contacts by its key. web_mail_client asks web_contacts for
> the address through an interactive request, which the platform runs at once.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C3.1 | Who asks for a notice, and how does web_mail_client learn where to send it? | Q3.7, Q3.8 |
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.59` **Ask for a notice.** web_contacts asks web_mail_client for a notice about a person. The
>    request holds one field, the reference: web_contacts' own reference for the person.
> 2. `Q4.60` **Ask for the address.** web_mail_client asks web_contacts for the person's address at
>    once, under the same reference, and waits as long as web_contacts' address service allows.
> 3. `Q4.61` **Send.** When web_contacts gives the address, the mailbox sends the notice to it, with
>    the subject and text of Q4.71 and Q4.72.
> 4. `Q4.62` **No address.** When web_contacts refuses, or gives no answer in time, web_mail_client
>    sends nothing, and ends with "no address".
> 5. `Q4.63` The mail server's answer decides the rest: sent, not sent, or uncertain when the server
>    took the request and its acknowledgement was lost. An uncertain notice is never sent again.
> 6. `Q4.64` web_mail_client's reply to web_contacts gives the outcome and nothing else.
> 7. `Q4.65` web_mail_client keeps the address nowhere: no trail entry, reply, event or evidence
>    record holds it (Q9.21).
> 8. `Q4.66` web_mail_client refuses any caller but web_contacts with "Not authorized."
>
> `Q4.70` The notice says what its reply does: web_contacts completes the registration once the
> email goes out.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.71` The notice's subject | Welcome to web_contacts |
> | `Q4.72` The notice's text | Thank you for registering with web_contacts. This email confirms your address, and your registration is complete. |
>
> 1. `Q4.73` **The wallet notice.** web_contacts asks web_mail_client for a wallet notice once a
>    person's wallets open. The request holds web_contacts' own reference for the person, and
>    nothing else.
> 2. `Q4.74` The mailbox sends the wallet notice through the same operation as the registration notice:
>    it asks web_contacts for the address at send time, sends once, and keeps the address nowhere. Its
>    reply gives the outcome and nothing else.
> 3. `Q4.75` The mailbox owner chooses the words. The wallet notice's subject is "Your wallets are
>    open", and its text is "web_wallet opened your ETH, BTC and USD wallets. Sign in to see them."
>
> `Q4.76` web_mail_client acts once on each notice request, and answers within 600 seconds: notice
> sent, notice not sent, notice uncertain, no address or refused.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C4.1 | How does a notice start and end, and what does web_contacts hear back? | Q4.59 to Q4.66 |
> | C4.2 | Which settings may the business change? | Q4.71, Q4.72 |
> | C4.3 | What do the notice's subject and text say? | Q4.70 to Q4.72 |
> | C4.4 | How does the wallet notice reach the mailbox, and what does it send? | Q4.73 to Q4.75 |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.40` web_mail_client keeps no record of its own for a notice. The mail server keeps the sent notice
> in the mailbox's sent folder, as it keeps every sent message.
>
> `Q6.41` The address reaches only the step that sends the notice. It never appears in the activity
> trail, the reply to web_contacts, an event or an evidence record.
>
> `Q6.42` The reference is an opaque value web_contacts gives. web_mail_client keeps it nowhere either.
>
> | Term | Meaning | Not to be confused with |
> | --- | --- | --- |
> | `Q6.43` Reference | web_contacts' own reference for a person, which it gives web_mail_client alone. Only web_contacts can tell which person it names | The person's email address |
> | `Q6.44` Notice | The message the mailbox sends a person web_contacts registered, on web_contacts' request | A message the mailbox owner sends |
> | `Q6.45` Wallet notice | The message the mailbox sends a person once their wallets open, on web_contacts' request, in the mailbox owner's words | The notice |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C6.1 | What does a notice leave behind, and where may the address appear? | Q6.40 to Q6.42 |
> | C6.2 | Which words could a reader take two ways? | Q6.43, Q6.44 |
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.14` A sent notice announces "notice sent", which carries nothing. web_contacts hears the
> reply, and moves the person on from awaiting notice.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C7.1 | Who hears about a notice? | Q7.14 |
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.21` Workflow | `DBWF_SEND_NOTICE` |
> | `Q8.22` Event | "notice sent" |
> | `Q8.23` Public name | `web_mail_client.send_notice` |
> | `Q8.24` Actor | `DBAC_WEB_CONTACTS` |
> | `Q8.25` Service | `notice`, which web_mail_client serves |
> | `Q8.26` Service | `address`, which web_contacts serves, and web_mail_client asks |
> | `Q8.27` Service | `wallet notice`, which web_mail_client serves |
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C8.1 | What does the business call the workflow, event, actor, public name and services? | Q8.21 to Q8.26 |
> | C8.2 | What does the business call the new service? | Q8.27 |
>
> ### Q10 · Can you give examples?
>
> `Q10.39` The examples use the reference `9e1c47b2`, which web_contacts gives for Bachi Peachy from
> the cast. No example names a person to web_mail_client.
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.40` web_contacts gives no address | web_contacts asks for a notice to `9e1c47b2` | No address; nothing is sent |
> | `Q10.41` An empty inbox | The mailbox owner asks for a notice to `9e1c47b2` | Refused: "Not authorized." |
> | `Q10.42` web_contacts gives `bachi.peachy@omnibachi.org` for `9e1c47b2` | web_contacts asks for a notice to `9e1c47b2` | The notice is sent; the reply says notice sent, and holds no address |
>
> Q10.42 runs in the pair's federation.
>
> | Clarify | Question | Answered in |
> | --- | --- | --- |
> | C10.1 | Which success and refusals show the notice, with real values? | Q10.39 to Q10.42 |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · web_contacts asks web_mail_client for a notice about a person. The request holds one field, the reference: web_contacts' own reference for the person.
2. `input.wallet_notice` · web_contacts asks for a wallet notice the same way, through the service `wallet notice`. The run takes the subject and text of `setting.wallet_notice_subject` and `setting.wallet_notice_text` in place of the notice's.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `reference` | Reference | web_contacts' own reference for the person | Yes | – | – |
| `subject` | Subject | The notice's subject | No | `setting.notice_subject` | `setting.notice_subject` |
| `text` | Text | The notice's plain text | No | `setting.notice_text` | `setting.notice_text` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_contacts. The service reaches neither web_contacts nor the mailbox | “Not authorized.” |

### What happens after the checks pass

1. `step.ask_address` · web_mail_client asks web_contacts for the person's address at once, under the same reference, and waits as long as web_contacts' address service allows.
2. `step.send` · When web_contacts gives the address, the mailbox sends the notice to it, with the subject and text of `setting.notice_subject` and `setting.notice_text`. An uncertain notice is never sent again.
3. `step.reply` · web_mail_client's reply to web_contacts gives the outcome and nothing else.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.notice_sent` | Notice sent | The reply says notice sent | The sent folder gains the notice. `event.notice_sent` is announced |
| `end.not_sent` | Notice not sent | “The notice was not sent.” | Nothing |
| `end.uncertain` | Notice uncertain | “The mail server's answer does not say whether it took the notice.” The mail server took the request and its acknowledgement was lost | Unknown |
| `end.no_address` | No address | “web_contacts gave no address, so no notice went out.” web_contacts refuses, or gives no answer in time | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with an empty inbox, and web_contacts asks unless the case names another caller.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.no_address` | web_contacts gives no address | Reference `9e1c47b2` | `end.no_address`: nothing is sent |
| `case.only_web_contacts` | An empty inbox | Name `mailbox owner`, reference `9e1c47b2` | `rule.permission` |
| `case.address_given` | web_contacts gives `bachi.peachy@omnibachi.org` for `9e1c47b2`. This case runs in the `web` federation | Reference `9e1c47b2` | `end.notice_sent`: the reply says notice sent, and holds no address |
