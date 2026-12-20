# CR_0 Contract · web_contacts

**Status:** trial draft, not approved.

This parent CR proposes a new domain, web\_contacts. Six child workflows, each in its own child CR,
together define its scope. web\_contacts is the first domain of the PGC conformance suite, which will hold
several domains. Workflows that join it to other domains come later, as incremental CRs, if and when they
are needed.

This parent names the actors and the domain workflows each may invoke to create, show, change and delete
contacts. The platform's unified state workflows carry out every change to a record, when a domain workflow
asks them to. The parent also sets the lifecycle, the rules for every workflow, and what stays private.

Each child CR says what its one workflow does. It neither repeats nor contradicts a rule set here.

**What binds.** Numbered lines and table rows are binding, read with their heading and column names.
Everything else explains, and the pictures are drawn from the tables. A test case shows what must happen,
and never overrides a rule. If a child and the parent disagree, or a case disagrees with a rule, the
contract is not ready to sign.

## Purpose: What it is for

web_contacts keeps one contact for each person who registers. It is the only place the family of web
services learns who a person is. Before another service helps someone, it asks web_contacts whether that
person is registered.

1. The web_contacts domain owner decides every rule here.
2. web_contacts stands alone in CR_0: it reads no other domain, and no federation includes it yet.
3. It is one domain with one subdomain, `contacts`.
4. A workflow does nothing until its child contract is signed.
5. CR_0 sends no email, offers no login, checks no identity and opens no wallet. The wallet choice only
   records that the person wants one.

## Actors: Who takes part

| Who | How we know them | What they must never do |
| --- | --- | --- |
| **Person** | By the name the platform gives the caller, taken on trust until login arrives. After registration, that name is their current email. Anyone else the platform can name, who is not the Administrator or a Member domain, may register | See or change anyone else's contact |
| **Administrator** | Signs in as `contacts administrator`, taken on trust | Register someone, or change their name or email |
| **Member domain** | By the name the platform gives a call from another service | See a name or an email address |

## 1 · Workflows: Who starts what

| Child | Workflow | Who may start it | What it does | Event it announces | The event carries |
| --- | --- | --- | --- | --- | --- |
| **0.1** | Register contact | Person | Creates a contact | contact registered | Contact id, wallet choice |
| 0.2 | List contacts | Administrator | Shows many contacts | contacts listed | Nothing |
| 0.3 | View contact | Person, for their own; Administrator, for any | Shows one contact | contact viewed | Nothing |
| 0.4 | Verify person | Member domain | Says whether a person is registered | person verified | Nothing |
| 0.5 | Change contact email | Person, for their own | Replaces the current email | contact email changed | Contact id |
| 0.6 | Forget contact | Person, for their own; Administrator, for any | Deletes the contact | contact forgotten | Contact id |

```mermaid
flowchart LR
    P([Person]) --> W1[0.1 Register]
    P --> W3[0.3 View]
    P --> W5[0.5 Change email]
    P --> W6[0.6 Forget]
    A([Administrator]) --> W2[0.2 List]
    A --> W3
    A --> W6
    M([Member domain]) --> W4[0.4 Verify]
```

**Why this order.** Register is the genesis workflow: nothing else can run until a contact exists. List
comes next, because it is how the administrator learns which contact to view or forget. Workflows that only
look come before those that change something. Forget comes last, because nobody can undo it.

Nobody listens to these events yet. Later changes will.

## 2 · Records: What we keep

There is one record, the **contact**.

| Field | What it is | How we keep it | Who changes it |
| --- | --- | --- | --- |
| Contact id | An identifier the service gives. It says nothing about the person | As given | Nobody. It is never given again |
| First name | The person's first name | As typed | Nobody in CR_0 |
| Middle name | The person's middle name | As typed | Nobody in CR_0 |
| Last name | The person's last name | As typed | Nobody in CR_0 |
| Current email | Where we write to the person | Prepared, as below | 0.5 |
| Registration email | A copy of the current email, made when the contact is created. It is the contact's key | As prepared | Nobody |
| Web wallet | Whether the person wants a wallet | Yes or No | Nobody in CR_0 |
| KYC grounds | Why an identity check passed or failed. Empty in CR_0 | Text | A later change |
| Wallet address | The person's wallet. Empty in CR_0 | Text | A later change |

**Email addresses**

1. **Prepared.** We remove spaces at either end and write the address in lower case, before we check,
   store or compare it.
2. **Valid.** A prepared address has text, one `@`, then a domain with a dot inside it and text on both
   sides of the dot, and no space anywhere.
3. **Taken.** A prepared address is taken when any contact has it, as its current or its registration
   email.
4. We change nothing else: `ann+new@example.org` and `ann@example.org` are different addresses, and so
   are two people who register with them.

## 3 · Lifecycle: How a contact changes

| From | Workflow | To |
| --- | --- | --- |
| Nothing | 0.1 Register | registered |
| registered | 0.5 Change email | registered |
| registered | 0.6 Forget | deleted |

```mermaid
stateDiagram-v2
    direction LR
    [*] --> registered : 0.1 Register
    registered --> registered : 0.5 Change email
    registered --> deleted : 0.6 Forget
    deleted --> [*]
```

1. A deleted contact is gone, not hidden. Its email addresses are no longer taken.

## Rules: True for every workflow

1. We check in this order: who is asking; then that each entry is of the right kind, such as Yes or No,
   and that nothing unexpected was sent; then the child's rules, in order. The person sees only the first
   failure. The platform words the message for an entry of the wrong kind.
2. A caller the platform cannot name is refused, like anyone not allowed to start the workflow.
3. A refusal changes nothing and announces nothing.
4. Every request leaves one entry in the activity trail, even a refused one: who asked, what for, when, the
   contact id if there is one, and how it ended. The trail keeps a fingerprint of who asked, never their
   email, and never the entries they sent.
5. The administrator reads the trail. Nobody edits it or removes an entry.
6. A caller may label a request with a request identity. If a request with the same identity and the same
   entries arrives again, it gets the first answer, and nothing changes again. With the same identity and
   different entries, it is refused: "This request identity already names another request." A repeated
   answer never shows a personal detail. This check comes before all the others.

## Privacy: What stays private

1. Names and email addresses never appear in an event or in the activity trail. The contact id stands in
   for the person.
2. No workflow in CR_0 shows the KYC grounds or the wallet address.
3. After each change, the platform writes a file of all registered contacts,
   `data/web_contacts/contacts.json`, for people to read. Nobody edits it. A forgotten contact leaves the
   file.

## Left for later

Sending the thank-you email, checking a person's identity (KYC), opening a wallet, login, and changing a
name or the wallet choice.

## Open questions

None. The owner decided on 2026-12-20 that anyone with access to the machine may read the contacts file:
the suite runs in development, on test data.
