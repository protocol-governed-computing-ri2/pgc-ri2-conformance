# CR_2_DIFF_WEB_MAIL_CLIENT

identity: `web_mail_client::DOMAIN_LEDGER_WEB_MAIL_CLIENT` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 2
predecessor: `c72c27fe63437fd28284819e927eeb86ccc213a7391edf29e1f9300439f5f2b4` · baseline `a6eeea70b95f1e8d7a6bf6a333efd7d828d8a10d2bcff58db70d9b4145feb7a3`

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_mail_client sends mail from the owner's mailbox, so its owner decides every change to its rules.
  owner: bachipeachy@gmail.com
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: mailbox owner
  kind: role
  identified_by: the sign-in name of a person who holds the role mailbox owner, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
- actor: web_contacts
  kind: member
  identified_by: the name web_contacts, which the platform gives a request it relays from that member. The service reads that name and never grants it.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: list inbox
  actors:
    - mailbox owner
  when: actor.role == 'mailbox owner'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner reads the mailbox
- operation: open message
  actors:
    - mailbox owner
  when: actor.role == 'mailbox owner'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner reads the mailbox
- operation: mark message
  actors:
    - mailbox owner
  when: actor.role == 'mailbox owner'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner changes the mailbox
- operation: send message
  actors:
    - mailbox owner
  when: actor.role == 'mailbox owner'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches the mailbox
  reason: only the mailbox owner sends from the mailbox
- operation: send notice
  actors:
    - web_contacts
  when: actor.role == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before the service reaches web_contacts or the mailbox
  reason: only web_contacts asks for a notice, and only about a person it registered (actor.web_contacts)
```
