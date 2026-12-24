# CR_4_DIFF_WEB_CONTACTS

identity: `web_contacts::DOMAIN_LEDGER_WEB_CONTACTS` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 4
predecessor: `8b87710283189e92564fc8da75fdf2508b58415ac7b7160efeed66d9ff95f379` · baseline `9dc408f632747d4dcb37e4b7e3d29f4b5ae8ca274cfba99dc21f8e94173f779d`

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_contacts holds people's names and email addresses, so its owner decides every change to its rules.
  owner: bachipeachy@gmail.com
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: person
  kind: person
  identified_by: the name the platform gives the caller, which names their current email address. In slice 1 a test identity names it, and the service takes it on trust.
- actor: contacts administrator
  kind: role
  identified_by: the sign-in name of a person who holds the role contacts administrator, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
- actor: member domain
  kind: member
  identified_by: the name member domain, which the platform gives a call from another member of the federation, such as web_fun. Slice 2's federation names its members.
- actor: web_mail_client
  kind: member
  identified_by: the name web_mail_client, which the platform gives a reply or a request it relays from that member. The service reads that name and never grants it.
- actor: web_wallet
  kind: member
  identified_by: the name web_wallet, which the platform gives a request it relays from that member. The service reads that name and never grants it.
- actor: web_shop
  kind: member
  identified_by: the name web_shop, which the platform gives a request it relays from that member. The service reads that name and never grants it.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: register contact
  actors:
    - person
  when: actor.role == 'person'
  refuses_with: Registration is not available.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: any person may register. A request with no name, or from a staff or member role, gets status S0 (actor.contacts_administrator, actor.member_domain)
- operation: view contact
  actors:
    - person
    - contacts administrator
  when: actor.role == 'person' || actor.role == 'contacts administrator'
  guard: actor.role == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads the contact
  reason: a person sees only their own contact; the administrator sees any
- operation: list contacts
  actors:
    - contacts administrator
  when: actor.role == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: only the administrator sees every contact
- operation: change contact email
  actors:
    - person
  when: actor.role == 'person'
  guard: contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the person changes their own current email; staff and member roles never do (actor.contacts_administrator, actor.member_domain)
- operation: forget contact
  actors:
    - person
    - contacts administrator
  when: actor.role == 'person' || actor.role == 'contacts administrator'
  guard: actor.role == 'contacts administrator' || contact.current_email == actor.name
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: a person asks to be forgotten; the administrator may forget any contact
- operation: verify person
  actors:
    - member domain
  when: actor.role == 'member domain'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_contacts is the single source of people. Every other member serves only a registered person
- operation: complete registration
  actors:
    - web_mail_client
  when: actor.role == 'web_mail_client'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply completes a registration (workflow.complete_registration)
- operation: fail notice
  actors:
    - web_mail_client
  when: actor.role == 'web_mail_client'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply or its deadline fails a notice (workflow.fail_notice)
- operation: mark notice uncertain
  actors:
    - web_mail_client
  when: actor.role == 'web_mail_client'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the notice's reply says the mail server's answer was lost (workflow.mark_notice_uncertain)
- operation: retry notice
  actors:
    - contacts administrator
  when: actor.role == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: the administrator retries only a notice that failed for certain (workflow.retry_notice)
- operation: confirm non-delivery
  actors:
    - contacts administrator
  when: actor.role == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator, who checked with the person, confirms that no email arrived (workflow.confirm_non_delivery)
- operation: give address
  actors:
    - web_mail_client
  when: actor.role == 'web_mail_client'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads the contact
  reason: web_mail_client needs the address only to send a pending notice (workflow.give_address)
- operation: accept KYC
  actors:
    - contacts administrator
  when: actor.role == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator runs KYC (workflow.accept_kyc)
- operation: reject KYC
  actors:
    - contacts administrator
  when: actor.role == 'contacts administrator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the administrator runs KYC (workflow.reject_kyc)
- operation: give pseudonym
  actors:
    - web_wallet
  when: actor.role == 'web_wallet'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_wallet serves a person only under its own reference for them
- operation: request wallet notice
  actors:
    - web_wallet
  when: actor.role == 'web_wallet'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only web_wallet's enrollment reply starts the wallet notice (workflow.request_wallet_notice)
- operation: complete wallet notice
  actors:
    - web_mail_client
  when: actor.role == 'web_mail_client'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts changes anything
  reason: only the wallet notice's reply completes it (workflow.complete_wallet_notice)
- operation: vouch for shopper
  actors:
    - web_shop
  when: actor.role == 'web_shop'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_contacts reads any contact
  reason: web_shop serves only a person who holds a wallet, under its own reference for them
```
