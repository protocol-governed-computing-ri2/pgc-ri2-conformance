# CR_2 Problem Statement · `web_mail_client`

> This CR holds only what it changes. The tools compose it with `CR_0` and `CR_1` into the full
> package (D57). Each `Clarify` table names a question the worker asked about the lines above it, and
> the lines that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_mail_client` | `CR_2`: the notice's words. The subject welcomes the person, and the text says that the email completes their registration. This answers `CR_1`'s Q9.7. The notice service, its request and its reply stay as they were, so a notice that waits when this release takes effect completes under it | `DBWF_SEND_NOTICE` | The worker, as the owner's proxy | Owner |

---

## Q4 · How does the interaction start and end?

`Q4.1` The notice says what its reply does: web_contacts completes the registration once the email goes
out. This amends `CR_1`'s Q4.10 and Q4.11.

| Value | Current setting |
| --- | --- |
| `Q4.2` The notice's subject | Welcome to web_contacts |
| `Q4.3` The notice's text | Thank you for registering with web_contacts. This email confirms your address, and your registration is complete. |

```yaml
WF-5:
  kind: workflow
  title: "Send a notice"
  from: [Q4.1, Q4.2, Q4.3]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: send notice
    does: create
    thing: a message, sent from the mailbox
    creates: one sent notice, which the mail server keeps in its sent folder
    inputs:
      reference:
        type: text
        required: true
        means: web_contacts' own reference for the person
      subject:
        type: text
        required: false
        when_empty: Welcome to web_contacts
        means: the notice's subject
      text:
        type: text
        required: false
        when_empty: Thank you for registering with web_contacts. This email confirms your address, and your registration is complete.
        means: the notice's plain text
    outcomes: [notice sent, notice not sent, notice uncertain, no address, refused]
    asks:
      from: web_contacts
      service: address
      takes: {reference: reference}
      gives:
        current email: {type: text, as: to}
      ends:
        address given: goes on
        refused, notice not pending: no address
        refused: no address
        no reply: no address
    routes: []
    authorization:
      actors: [web_contacts]
      when: "actor.name == 'web_contacts'"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before the service reaches web_contacts or the mailbox
      reason: only web_contacts asks for a notice, and only about a person it registered (Q3.1)
    public:
      public_name: web_mail_client.send_notice
      result_classes:
        notice sent: accepted
        notice not sent: refused
        notice uncertain: unavailable
        no address: unavailable
        refused: refused
      says:
        notice not sent: The notice was not sent.
        notice uncertain: The mail server's answer does not say whether it took the notice.
        no address: web_contacts gave no address, so no notice went out.
    interface:
      through: a request from web_contacts
      enters:
        reference: web_contacts' own reference for the person
      sees: the outcome, and nothing else
      updates: one sent notice, at Gmail
    type: simple
    trigger: {intent: send notice}
    announces: [EV-5]
    saved_together: [the activity trail entry]
    sisters: []

VL-2:
  kind: values
  title: "The notice"
  from: [Q4.1, Q4.2, Q4.3]
  feeds: []
  label: decision
  since: CR_1
  value:
    subject of the notice: Welcome to web_contacts
    text of the notice: Thank you for registering with web_contacts. This email confirms your address, and your registration is complete.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | What do the notice's subject and text say? | Q4.1 to Q4.3 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_2`:**

- `Q9.2` The wallet notice, which a later change adds once web_wallet opens wallets.
- `Q9.3` Sending a notice again: web_contacts' administrator retries a failed notice under its own
  settlement rules.
- `Q9.4` A forget request from web_contacts: web_mail_client keeps nothing about a person, so it has nothing
  to forget.

`Q9.5` **Not decided yet:** nothing. `CR_1`'s Q9.8 is settled: the platform's door to the mail server keeps
only a digest of each send in its intents and receipts log, and never the address (D131).

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.1, Q9.2, Q9.3, Q9.4, Q9.5]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      One person reads and sends mail from their own Gmail account, through a small web page on
      their own machine. The mailbox stays at Gmail: the service only reaches it, through the mail
      server. The service governs every request it serves, and records its decision and the mail
      server's answer. It records no message content and no credentials. When web_contacts asks,
      the mailbox also sends a notice to a person web_contacts registered, at the address
      web_contacts gives at send time, and keeps that address nowhere.
    leaves_out:
      - Several people or several mailboxes.
      - Folders other than the inbox, and moving or deleting messages.
      - Marks other than read and flagged, and marking several messages at once.
      - Copies and blind copies, attachments, HTML display, replies, forwards and drafts.
      - Search, sorting and threads.
      - The wallet notice, and sending a notice again.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_2 leave out, and what did it settle? | Q9.1 to Q9.5 |
