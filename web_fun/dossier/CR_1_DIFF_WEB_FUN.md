# CR_1_DIFF_WEB_FUN

identity: `web_fun::DOMAIN_LEDGER_WEB_FUN` · template `platform::DOMAIN_LEDGER_TEMPLATE` · cr 1
predecessor: `5d4d0dbb603bccd643a133312dcb3ba57a3084ca61d88c68573a3b5a14dd0ef0` · baseline `535b6dfdee86a9afe68c41ed75c39e16fe0306300d6b39a0ee2e02c1ce64f366`

### B-2 · authority_claim · Is the domain an authority, or a concern of one?
`one` · seeds the domain profile, and `DPAU` for an authority · traces `6c` §4, §5, DP-3, DP-4
answers: `authority`, with its `basis` and optionally its `owner`, the principal who owns the domain, holds the role `domain owner` without a holding record and assigns every other role; or `concern`, with the authority it is a concern `of`
```yaml
authority:
  basis: web_fun keeps the Collatz runs its users ask for, so its owner decides every change to its rules.
  owner: bachipeachy@gmail.com
```

### B-4 · actor · Who may call the domain, and how does the platform identify them?
`many` · seeds `DBAC` · traces `6c` §5 (its boundary exposure), `5a`
fields: `actor`, `identified_by`; `kind`, one of `person` (any signed-in principal acting as themselves), `role` (a principal acts in it only while they hold it) or `member` (a federation member the manifest proves); `apart_from`, for a `role`, the other roles one principal never holds together with it; `signs_in_through`, for a person another member knows, that member and its service, `from` and `service`, through which the platform signs them in, so the domain sees them only under the reference that service gives
```yaml
- actor: collatz user
  kind: role
  identified_by: the sign-in name of a person who holds the role collatz user, which the domain owner assigns and revokes. The platform takes the sign-in name on trust until login arrives.
```

### B-5 · authorization · Which actors may call each operation, and when?
`many` · seeds `DBAC`, `DBTI` · traces `2e`, `6c` §5
fields: `operation`, `actors`, `when` in CEL, over `actor.name` and, when the actors declare a kind, `actor.role`, the actor the caller acts as; `account`, true when the platform finds the caller's account by their name before the operation runs, so the operation reaches only the records that account owns; `on_record`, the inputs that name a record the caller's account must own; `guard` in CEL, over the caller's name or role and the record the operation names, which the state workflow checks (design 3b); `refuses_with`, `keeps`, `checked`, `reason`
```yaml
- operation: compute sequence
  actors:
    - collatz user
  when: actor.role == 'collatz user'
  refuses_with: Not authorized.
  checked: before the entries
  keeps: nothing
  reason: Exact declared name only
```
