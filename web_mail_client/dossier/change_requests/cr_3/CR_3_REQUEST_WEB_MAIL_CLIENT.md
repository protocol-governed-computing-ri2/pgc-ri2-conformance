# CR_3 Problem Statement · `web_mail_client`

> This CR holds only what it changes. The tools compose it with `CR_0` to `CR_2` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_mail_client` | `CR_3`: the wallet notice. web_contacts asks for it once a person's wallets open, and the mailbox sends it in the mailbox owner's words, the way it sends the registration notice. This answers `CR_2`'s Q9.2 | `DBWF_SEND_NOTICE` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation's manifest now also lets web_contacts ask web_mail_client for each
wallet notice. This amends `CR_1`'s Q2.2.

```yaml
DN-8:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.1]
  feeds: [B-8]
  label: decision
  since: CR_1
  value:
    - federation: conformance
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice and each wallet notice, and lets web_mail_client ask for the address at send time."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Which notices may web_contacts ask for, under which federation? | Q2.1 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **The wallet notice.** web_contacts asks web_mail_client for a wallet notice once a person's
   wallets open. The request holds web_contacts' own reference for the person, and nothing else.
2. `Q4.2` The mailbox sends the wallet notice through the same operation as the registration notice:
   it asks web_contacts for the address at send time, sends once, and keeps the address nowhere. Its
   reply gives the outcome and nothing else.
3. `Q4.3` The mailbox owner chooses the words. The wallet notice's subject is "Your wallets are
   open", and its text is "web_wallet opened your ETH, BTC and USD wallets. Sign in to see them."

```yaml
SV-2:
  kind: service
  title: "web_contacts asks web_mail_client for a wallet notice"
  from: [Q4.1, Q4.2, Q8.1]
  feeds: [C-7]
  label: decision
  since: CR_3
  value:
    service: wallet notice
    takes:
      reference: {type: text}
    replies:
      notice sent: {gives: {}}
      notice not sent: {gives: {}}
      notice uncertain: {gives: {}}
      no address: {gives: {}}
      refused: {gives: {}}
    delivery: queued
    reply_within: 600
    rule: web_mail_client acts once on each wallet notice request, and its reply gives only the outcome
    reason: web_contacts tells a person their wallets are open, and the mailbox sends that email

LS-2:
  kind: listener
  title: "web_contacts' wallet notice request sends the notice"
  from: [Q4.1, Q4.2, Q4.3]
  feeds: [O-6]
  label: decision
  since: CR_3
  value:
    operation: send notice
    request: wallet notice
    from: web_contacts
    inputs:
      - {input: reference, field: reference}
      - {input: subject, value: Your wallets are open}
      - {input: text, value: "web_wallet opened your ETH, BTC and USD wallets. Sign in to see them."}
    reason: the mailbox owner lets web_contacts ask for a wallet notice to each person whose wallets open
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does the wallet notice reach the mailbox, and what does it send? | Q4.1 to Q4.3 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Service | `wallet notice`, which web_mail_client serves |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the new service? | Q8.1 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_3`:**

- `Q9.2` Sending a notice again: web_contacts decides when to ask again, under its own rules.
- `Q9.3` A forget request from web_contacts: web_mail_client keeps nothing about a person, so it has
  nothing to forget.

`Q9.4` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q4.1]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      One person reads and sends mail from their own Gmail account, through a small web page on
      their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail
      server. The service governs every request it serves, and records its decision and the mail
      server's answer. It records no message content and no credentials. When web_contacts asks,
      the mailbox also sends a notice to a person web_contacts registered, or a wallet notice once
      their wallets open, at the address web_contacts gives at send time, and keeps that address
      nowhere.
    leaves_out:
      - Several people or several mailboxes.
      - Folders other than the inbox, and moving or deleting messages.
      - Marks other than read and flagged, and marking several messages at once.
      - Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
      - Search, sorting and threads.
      - Sending a notice again.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_3 leave out, and what did the owner decide? | Q9.1 to Q9.4 |
