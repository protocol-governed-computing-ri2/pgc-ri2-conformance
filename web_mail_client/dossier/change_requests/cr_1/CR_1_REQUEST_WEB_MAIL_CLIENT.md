# CR_1 Problem Statement · `web_mail_client`

> This CR holds only what it changes. The tools compose it with `CR_0` into the full package (D57).
> Each `Clarify` table names a question the worker asked about the lines above it, and the lines
> that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_mail_client` | `CR_1`: the notice web_contacts asks for. The mailbox sends it to the person's address, which web_mail_client asks web_contacts for at send time and keeps nowhere. web_mail_client becomes an authority, and accepts the conformance federation | `DBWF_SEND_NOTICE` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` This amends `CR_0`'s Q2.4: web_mail_client claims authority of its own. It sends mail from
the owner's mailbox, so its owner, not the platform's domains authority, decides every change to its
rules.

`Q2.2` The conformance federation may compose web_mail_client. Its manifest lets web_contacts ask
web_mail_client for each notice, and lets web_mail_client ask web_contacts for the address at send
time. No other federation may compose web_mail_client.

```yaml
DN-4:
  kind: authority_claim
  title: "Is the domain an authority, or a concern of one?"
  from: [Q2.1]
  feeds: [B-2]
  label: decision
  since: CR_0
  value:
    authority:
      basis: "web_mail_client sends mail from the owner's mailbox, so its owner decides every change to its rules."

DN-8:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.2]
  feeds: [B-8]
  label: decision
  since: CR_1
  value:
    - federation: conformance
      reason: "The conformance federation lets web_contacts ask web_mail_client for each notice, and lets web_mail_client ask for the address at send time."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | Who decides web_mail_client's rules, and which federation may compose it? | Q2.1, Q2.2 |

## Q3 · Who takes part?

| Who | What they do | What they must never be able to do |
| --- | --- | --- |
| `Q3.1` web_contacts, the contacts service | Asks for a notice to a registered person, naming the person by its own reference. Gives the person's address when web_mail_client asks for it | Send any other message, or read the inbox |

`Q3.2` web_contacts reaches web_mail_client through a service request, which the platform relays and
names by its sender. web_mail_client asks web_contacts for the address through an interactive
request, which the platform runs at once.

```yaml
AC-2:
  kind: actor
  title: "web_contacts, the contacts service"
  from: [Q3.1, Q3.2, Q8.4]
  feeds: [B-4]
  label: decision
  since: CR_1
  value:
    actor: web_contacts
    sample_name: web_contacts
    identified_by: >-
      the name web_contacts, which the platform gives a request it relays from that member. The
      service reads that name and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who asks for a notice, and how does web_mail_client learn where to send it? | Q3.1, Q3.2 |

## Q4 · How does the interaction start and end?

1. `Q4.1` **Ask for a notice.** web_contacts asks web_mail_client for a notice about a person. The
   request holds one field, the reference: web_contacts' own reference for the person.
2. `Q4.2` **Ask for the address.** web_mail_client asks web_contacts for the person's address at
   once, under the same reference, and waits as long as web_contacts' address service allows.
3. `Q4.3` **Send.** When web_contacts gives the address, the mailbox sends the notice to it, with
   the subject and text of Q4.10 and Q4.11.
4. `Q4.4` **No address.** When web_contacts refuses, or gives no answer in time, web_mail_client
   sends nothing, and ends with "no address".
5. `Q4.5` The mail server's answer decides the rest: sent, not sent, or uncertain when the server
   took the request and its acknowledgement was lost. An uncertain notice is never sent again.
6. `Q4.6` web_mail_client's reply to web_contacts gives the outcome and nothing else.
7. `Q4.7` web_mail_client keeps the address nowhere: no trail entry, reply, event or evidence record
   holds it (Q9.8).
8. `Q4.8` web_mail_client refuses any caller but web_contacts with "Not authorized."

`Q4.9` **Values.** The business may change these values without changing the rules above.

| Value | Current setting |
| --- | --- |
| `Q4.10` The notice's subject | Thank you for registering |
| `Q4.11` The notice's text | Thank you for registering with web_contacts. |

```yaml
WF-5:
  kind: workflow
  title: "Send a notice"
  from: [Q4.1, Q4.2, Q4.3, Q4.4, Q4.5, Q4.6, Q4.8, Q4.10, Q4.11, Q8.1, Q8.2, Q8.3, Q9.5]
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
        when_empty: Thank you for registering
        means: the notice's subject
      text:
        type: text
        required: false
        when_empty: Thank you for registering with web_contacts.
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

OS-5:
  kind: outside
  title: "The mail server sends a notice"
  from: [Q4.3, Q4.5]
  feeds: [C-6]
  label: decision
  since: CR_1
  value:
    - operation: send notice
      reaches: a mail server
      asks: send
      answers:
        mutated: notice sent
        not_mutated: notice not sent
        unknown: notice uncertain
      gives: {}

BD-5:
  kind: binding
  title: "Where sending a notice runs"
  from: [Q4.3]
  feeds: [M-1]
  label: platform constraint
  since: CR_1
  value:
    - capability: send notice
      place: mailbox

SV-1:
  kind: service
  title: "web_contacts asks web_mail_client for a notice"
  from: [Q4.1, Q4.6, Q3.2]
  feeds: [C-7]
  label: decision
  since: CR_1
  value:
    service: notice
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
    rule: web_mail_client acts once on each notice request, and its reply gives only the outcome
    reason: web_contacts registers people, and the mailbox thanks each one

LS-1:
  kind: listener
  title: "web_contacts' notice request sends the notice"
  from: [Q4.1]
  feeds: [O-6]
  label: decision
  since: CR_1
  value:
    operation: send notice
    request: notice
    from: web_contacts
    inputs:
      - {input: reference, field: reference}
    reason: the mailbox owner lets web_contacts ask for a notice to each person it registers

VL-2:
  kind: values
  title: "The notice"
  from: [Q4.9, Q4.10, Q4.11]
  feeds: []
  label: decision
  since: CR_1
  value:
    subject of the notice: Thank you for registering
    text of the notice: Thank you for registering with web_contacts.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | How does a notice start and end, and what does web_contacts hear back? | Q4.1 to Q4.8 |
| C4.2 | Which settings may the business change? | Q4.9 to Q4.11 |

## Q6 · What does the service keep, and what must stay private?

`Q6.1` web_mail_client keeps no record of its own for a notice. The mail server keeps the sent notice
in the mailbox's sent folder, as it keeps every sent message.

`Q6.2` The address reaches only the step that sends the notice. It never appears in the activity
trail, the reply to web_contacts, an event or an evidence record.

`Q6.3` The reference is an opaque value web_contacts gives. web_mail_client keeps it nowhere either.

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.4` Reference | web_contacts' own reference for a person, which it gives web_mail_client alone. Only web_contacts can tell which person it names | The person's email address |
| `Q6.5` Notice | The message the mailbox sends a person web_contacts registered, on web_contacts' request | A message the mailbox owner sends |

```yaml
TM-19:
  kind: term
  title: "Reference"
  from: [Q6.4]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: {term: reference, means: "web_contacts' own reference for a person, which it gives web_mail_client alone. Not the person's email address"}

TM-20:
  kind: term
  title: "Notice"
  from: [Q6.5]
  feeds: [T-1]
  label: decision
  since: CR_1
  value: {term: notice, means: "The message the mailbox sends a person web_contacts registered, on web_contacts' request"}
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | What does a notice leave behind, and where may the address appear? | Q6.1 to Q6.3 |
| C6.2 | Which words could a reader take two ways? | Q6.4, Q6.5 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` A sent notice announces `DBEV_NOTICE_SENT`, which carries nothing. web_contacts hears the
reply, and moves the person on from awaiting notice.

```yaml
EV-5:
  kind: event
  title: "A notice was sent"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: send notice
    event: notice sent
    meaning: "The mailbox sent a notice web_contacts asked for."
    carries: []
    heard_by: []

DN-7:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.1]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: list the inbox
      plan: lists the inbox, 50 messages to a page
    - change: CR_0
      workflow: open a message
      plan: shows one message, and changes no mark
    - change: CR_0
      workflow: mark a message
      plan: marks it read, unread, flagged or unflagged
    - change: CR_0
      workflow: send a message
      plan: sends plain text to one or more addresses
    - change: CR_1
      workflow: send a notice
      plan: sends web_contacts' notice to the address web_contacts gives at send time
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | Who hears about a notice? | Q7.1 |

## Q8 · What does the business call this workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflow | `DBWF_SEND_NOTICE` |
| `Q8.2` Event | `DBEV_NOTICE_SENT` |
| `Q8.3` Public name | `web_mail_client.send_notice` |
| `Q8.4` Actor | `DBAC_WEB_CONTACTS` |
| `Q8.5` Service | `notice`, which web_mail_client serves |
| `Q8.6` Service | `address`, which web_contacts serves, and web_mail_client asks |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the workflow, event, actor, public name and services? | Q8.1 to Q8.6 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_1`:**

- `Q9.2` The wallet notice, which a later change adds once web_wallet opens wallets.
- `Q9.3` Sending a notice again: web_contacts' administrator retries a failed notice under its own
  settlement rules.
- `Q9.4` The conformance federation's manifest, which its steward writes. Q2.2 accepts the federation.

`Q9.5` web_contacts' address service answers `address given`, with the field `current email`;
`refused, notice not pending`; or `refused`. web_contacts' `CR_1` states the same answers.

`Q9.6` **Not decided yet:**

| Question | Current answer, to confirm | Who decides | By when |
| --- | --- | --- | --- |
| `Q9.7` What do the notice's subject and text say? | Q4.10 and Q4.11 | The web_mail_client owner | Before release 1 seals |
| `Q9.8` Does the platform keep the address anywhere? | The platform's door to the mail server writes each send's request, the address included, into its intents and receipts log. The platform must keep a digest there in place of the request | The platform architect | Before the privacy cases of stage 5 |

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q9.2, Q9.3, Q9.4, Q11.1, Q4.1]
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
| C9.1 | What does CR_1 leave out, and what waits on a decision? | Q9.1 to Q9.8 |

## Q10 · Can you give examples?

`Q10.1` The examples use the reference `9e1c47b2`, which web_contacts gives for Bachi Peachy from
the cast. No example names a person to web_mail_client.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` web_contacts gives no address | web_contacts asks for a notice to `9e1c47b2` | No address; nothing is sent | This change |
| `Q10.3` An empty inbox | The mailbox owner asks for a notice to `9e1c47b2` | Refused: "Not authorized." | This change |
| `Q10.4` web_contacts gives `fakepeachy@gmail.com` for `9e1c47b2` | web_contacts asks for a notice to `9e1c47b2` | The notice is sent; the reply says notice sent, and holds no address | The pair's federation |

```yaml
RN-35:
  kind: case
  title: "With no address, no notice goes out"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: send notice
    caller: web_contacts
    given:
      inbox: []
    request: {reference: 9e1c47b2}
    then: no address
    shows: {message: "web_contacts gave no address, so no notice went out."}
    keeps: a trail entry, and nothing in the sent folder
    because: no member answers the address request here, so the ask ends in no reply

RN-36:
  kind: case
  title: "Only web_contacts asks for a notice"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: send notice
    caller: mailbox owner
    given:
      inbox: []
    request: {reference: 9e1c47b2}
    then: refused
    shows: {message: Not authorized.}
    keeps: only a trail entry
    because: only web_contacts asks for a notice

RN-37:
  kind: case
  title: "web_contacts gives the address, and the notice goes out"
  from: [Q10.4]
  feeds: []
  label: decision
  since: CR_1
  value:
    when: send notice
    caller: web_contacts
    given:
      inbox: []
    request: {reference: 9e1c47b2}
    then: notice sent
    keeps: one notice in the sent folder, and a trail entry that holds no address
    runs_from: the pair's federation
    because: web_contacts answers the address request; this case runs in the pair's federation
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which success and refusals show the notice, with real values? | Q10.1 to Q10.4 |

## Q11 · Would you like to add any other information about this problem?

`Q11.1` Every request, status and record of `CR_0` stays as it states it. Every run case gives the
same outcome.
