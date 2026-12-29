# CR_0 Contract · web_fun

## Non-authoritative

> The [Collatz conjecture](https://en.wikipedia.org/wiki/Collatz_conjecture) says that every
> positive whole number eventually reaches 1 by repeating the same rule. The conjecture remains
> unsolved. Starting at 12, it takes nine steps to reach 1: `12, 6, 3, 10, 5, 16, 8, 4, 2, 1`.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.
>
> ## Problem statement · What is the game for?
>
> 1. **One Collatz step.** Halve the current number if it is even. If it is odd, triple it and add 1.
>    Both operations on an odd number together count as one step.
> 2. **Playing the game.** The player enters a positive whole number on a simple web page and sees
>    its sequence. The step budget is the most steps a run may take. The service repeats the step
>    in a loop. It must never use recursion or run forever.
> 3. **Keeping results.** For each run that reaches 1, the service tries to append the start and its
>    sequence to the result log. A person cleans up the log by hand.

## Authoritative

### Purpose and scope

1. `purpose.collatz_step` · **One Collatz step.** Halve the current number if it is even. If it is odd, triple it and add 1. Both operations on an odd number together count as one step.
2. `purpose.play` · **Playing the game.** The player enters a positive whole number on a simple web page and sees its sequence. The step budget is the most steps a run may take. The service repeats the step in a loop. It must never use recursion or run forever.
3. `purpose.keep_results` · **Keeping results.** For each run that reaches 1, the service tries to append the start and its sequence to the result log. A person cleans up the log by hand.
4. `scope.domain` · The domain is `web_fun`, a collection of games. Its owner decides the business rules. Each game has its own subdomain. The only one in CR_0 is `term.collatz_conjecture`.
5. `scope.alone` · CR_0 stands alone. It joins no federation, calls no other domain and requires no account or membership in `web_contacts`.
6. `scope.approval` · The workflow becomes available only after the owner approves this parent and its child.
7. `scope.owner_principal` · web_fun is an authority of its own. Bhash Ganti, `owner@omnibachi.org`, owns it. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Terms

| Name | Meaning | Not to be confused with |
| --- | --- | --- |
| `term.collatz_conjecture` | The game that follows the Collatz rule within the player's step budget | The domain `web_fun` |
| `term.name` | The name the platform knows a caller by: the email address they signed in with | Collatz user |

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.collatz_user` | A role. A person of the staff, by the email address they prove with a sign-in link, who acts as `collatz user` while they hold the role. The cases use Liam Adams, `liam.adams@omnibachi.org`, from the cast | Computes a sequence | Use the game under any other name |

1. `policy.sign_in` · The platform mails a sign-in link to the address a person gives. Opening the link proves that the person controls that address. The link works once, within 15 minutes, and the sign-in lasts until the person signs out or the server stops. Every workflow a person starts, for themselves or in a role, needs that proof. So a caller who only states a name starts nothing. A person with two addresses counts as two people.
2. `policy.trust_sign_in` · We trust that only the person opens mail sent to their address. We looked at the link: it works once and soon ends, and the browser keeps only the session's random identifier. We look again when a game keeps something about its player.

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.compute_sequence` | `collatz.sequence` | `actor.collatz_user` only | Follows the Collatz rule within the player's step budget, in `term.collatz_conjecture` |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.sequence_computed` | `workflow.compute_sequence` | Once per run whose sequence reached 1, whether or not the result was saved | No business fields | Nobody; it stays local and has no listeners |

### What we keep

1. `policy.no_records` · There are no player or game records to look up or change. The result log is output for people. The game never reads it, even when someone tries the same number again.
2. `policy.result_log` · Each result takes one entry in `data/web_fun/result_log`. Keep only the four fields below. A failed append leaves no entry for that run. When a write starts and does not finish, nobody can tell whether the entry is whole, and the service says so.

| Record or log | Field | What it holds |
| --- | --- | --- |
| `record.result_log` | `start` | The starting whole number used |
| `record.result_log` | `step_budget` | The whole number of steps allowed, including the default when used |
| `record.result_log` | `sequence` | The ordered list of whole numbers from the start through 1 |
| `record.result_log` | `largest_value` | The greatest number in that list, including the start |

### Lifecycle and privacy

1. `privacy.result_log` · The result log grows by appending entries, including identical results from separate runs. Anyone with access to the local file can review it. The service never edits or removes an entry.
2. `privacy.activity_trail` · The platform keeps a separate, append-only activity trail. Each request that enters the workflow leaves one entry, even if an input rule refuses it. Record the time, fingerprints of the caller and request, the operation, rule decisions, outcome and event if any. Keep the name, entries and sequence out of the trail. The game offers no way to browse either log.

### Rules for every workflow

1. `policy.request_identity` · A caller may give a request an identity. No identity or a new one means a fresh request. Check a reused identity before anything else. Compare the caller, operation and entry text exactly, filling missing or empty entries with their defaults or empty text before comparison. For a match, repeat the first outcome and its plain values without running again. The platform keeps no list for a replay, so the sequence is not repeated. For a different request under that identity, refuse with “This request identity already names another request.” The platform keeps an identity good for 30 days. For a later repeat, refuse with “This request identity has expired. Send a new request.” None of these adds to either log or announces an event.
2. `policy.role` · The collatz user is a role. The domain owner assigns it and revokes it, and a person acts in it only while they hold it. A caller who holds no role is refused, whatever name they give.
3. `policy.check_order` · For fresh requests check permission first. A caller with no proven address, or without the role, has no permission. Next the platform rejects unexpected fields or entries of the wrong kind in its own words. Only requests passing these checks enter the workflow.
4. `policy.first_refusal` · Check the child's remaining rules in order. Show only the first refusal. A refusal produces no calculation, result log entry or event.
5. `scope.later` · A future CR could require every player to be a registered contact. Other games can join `web_fun` through their own CRs.
