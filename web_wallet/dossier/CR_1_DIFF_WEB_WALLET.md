# CR_1_DIFF_WEB_WALLET

identity: `web_wallet::DOMAIN_LEDGER_WEB_WALLET` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 1
predecessor: `71e133b373725a1d38fde6bad63efc50147e9cf4d7719d9be3a2af292eab019a` · baseline `695096efd1956070cd186b57b8d4fbaa9adbbad0d47966f5708bfb168fb2e2d8`

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_wallet keeps people's financial identities, so its owner decides every change to its rules.
  owner: bachipeachy@gmail.com
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: web_contacts
  kind: member
  identified_by: the name web_contacts, which the platform gives a request it relays from that member. The service reads that name and never grants it.
- actor: wallet operator
  kind: role
  identified_by: the sign-in name of a person who holds the role wallet operator, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
- actor: person
  kind: person
  signs_in_through:
    from: web_contacts
    service: pseudonym
  identified_by: web_contacts' reference for them, which the platform gives in place of their sign-in name. The service reads that reference and never grants it.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: enroll user
  actors:
    - web_contacts
  when: actor.role == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts enrolls a person, once KYC accepts them (actor.web_contacts)
- operation: open wallet
  actors:
    - wallet operator
  when: actor.role == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: the wallet operator opens another wallet for a user; the first wallet opens when the user is enrolled (purpose.three_kinds)
- operation: list wallets
  actors:
    - wallet operator
  when: actor.role == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: only the wallet operator sees the wallets
- operation: open eth wallet
  actors:
    - wallet operator
  when: actor.role == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's ether wallet (purpose.three_kinds); the wallet operator may open one again
- operation: open btc wallet
  actors:
    - wallet operator
  when: actor.role == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's bitcoin wallet (purpose.three_kinds); the wallet operator may open one again
- operation: open usd wallet
  actors:
    - wallet operator
  when: actor.role == 'wallet operator'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: enrollment opens a user's US dollar wallet (purpose.three_kinds); the wallet operator may open one again
- operation: list my wallets
  actors:
    - person
  account: true
  when: actor.role == 'person'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet reads any wallet
  reason: a person sees only the wallets their own user holds (workflow.list_my_wallets)
- operation: forget user
  actors:
    - web_contacts
  when: actor.role == 'web_contacts'
  refuses_with: Not authorized.
  keeps: the activity trail keeps every request, admitted or refused
  checked: before web_wallet changes anything
  reason: only web_contacts forgets a person, when it forgets the contact (purpose.three_kinds)
```

### O-5 · case · Given a state, which outcome does a request give, and why?
`many` · seeds the run cases and planted defects · traces `industry`
fields: `when`, `caller`, `holding`, when `caller` names a role: `held`, the default, `none` or `revoked`; `given` for a state, `request`, `then`, `gives`, `shows`, `keeps`, `finds_nothing`, `yes` when the request names a record the domain does not hold and still ends in the operation's success outcome, so the run changes nothing, `delivers`, the outcomes of the runs the case's own events start, in order, `because`. Asked right after the problem.
```yaml
- when: enroll user
  caller: web_contacts
  given: no users
  request:
    contact reference: a1f4e09c
  then: user enrolled
  keeps: a user at active with a new User_ID and the contact reference, and a trail entry
  delivers:
    - btc wallet opened
    - eth wallet opened
    - usd wallet opened
  because: no user holds the reference; the event opens the three wallets
- when: enroll user
  caller: web_contacts
  given: the user of enroll_user/case.enrolls
  request:
    contact reference: a1f4e09c
  then: refused, already enrolled
  shows:
    message: This person is already enrolled.
  keeps: only a trail entry
  because: a user already holds the reference, so no second User_ID and no second wallet
- when: enroll user
  caller: wallet operator
  given: no users
  request:
    contact reference: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts enrolls a person
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: wallet opened
  shows:
    message: The wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets
- when: open wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never learns or uses a User_ID
- when: list wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: wallets listed
  keeps: a trail entry
  because: the operator sees each wallet's address and User_ID, and never a contact reference
- when: list wallets
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts never sees a wallet
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: EUR
  then: refused
  shows:
    message: The kind is ETH, BTC or USD.
  keeps: only a trail entry
  because: web_wallet keeps ether, bitcoin and US dollar wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: eth wallet opened
  shows:
    message: The ETH wallet is open.
  keeps: a fourth wallet, of kind ETH, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open btc wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: btc wallet opened
  shows:
    message: The BTC wallet is open.
  keeps: a fourth wallet, of kind BTC, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open usd wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: usd wallet opened
  shows:
    message: The USD wallet is open.
  keeps: a fourth wallet, of kind USD, at open under the User_ID, and a trail entry
  because: one User_ID may hold several wallets of a kind
- when: open eth wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open btc wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open usd wallet
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: web_contacts only enrolls, and only the wallet operator opens wallets
- when: open eth wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: BTC
  then: refused
  shows:
    message: This operation opens only ETH wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open btc wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: USD
  then: refused
  shows:
    message: This operation opens only BTC wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: open usd wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: BTC
  then: refused
  shows:
    message: This operation opens only USD wallets.
  keeps: only a trail entry
  because: each open operation opens wallets of its own kind
- when: list my wallets
  caller: person
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: my wallets listed
  keeps: a trail entry
  because: the reference names the user of enroll_user/case.enrolls, which owns the three wallets
- when: list my wallets
  caller: 5c7d2e81
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference 5c7d2e81
- when: list my wallets
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only a person lists their own wallets
- when: forget user
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: a1f4e09c
  then: user forgotten
  keeps: the three wallets and a trail entry; the user is gone
  because: the reference names the user of enroll_user/case.enrolls
- when: list my wallets
  caller: person
  given: the user of enroll_user/case.enrolls, forgotten
  request: {}
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: no user holds the reference a1f4e09c any more
- when: forget user
  caller: web_contacts
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: 5c7d2e81
  then: refused, not enrolled
  shows:
    message: No user holds this reference.
  keeps: only a trail entry
  because: no user holds the reference 5c7d2e81
- when: forget user
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: a1f4e09c
  then: refused
  shows:
    message: Not authorized.
  keeps: only a trail entry
  because: only web_contacts forgets a person
- when: open wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: ETH
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open eth wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: ETH
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open btc wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: BTC
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open usd wallet
  caller: wallet operator
  given: no users
  request:
    user: nobody
    kind: USD
  then: refused, user unknown
  shows:
    message: No user has this User_ID.
  keeps: no new wallet, and a trail entry
  because: no user has the User_ID
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  holding: none
  then: refused
  shows:
    message: You do not hold the role wallet operator.
  keeps: only a trail entry
  because: a person acts as the wallet operator only while they hold the role
- when: open wallet
  caller: wallet operator
  given: the user of enroll_user/case.enrolls, with its three wallets
  request:
    user: @enroll_user/case.enrolls
    kind: ETH
  holding: revoked
  then: refused
  shows:
    message: You do not hold the role wallet operator.
  keeps: only a trail entry
  because: the owner's revocation takes effect on the next request
```
