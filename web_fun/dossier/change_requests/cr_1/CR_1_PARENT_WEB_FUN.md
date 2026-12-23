# CR_1 Contract · web_fun

## Non-authoritative

> CR_1 makes web_fun an authority of its own, owned by Bhash Ganti, and makes the collatz user a role that a person holds. The owner assigns the role, and a person who holds it asks for a sequence under their own name, so every run names who acted. This change holds only what it changes: the tools compose it with
> the earlier CRs into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The collatz user becomes a role. A person acts in it only while they hold it, and the domain owner assigns it and revokes it. A caller who holds no role is refused, whatever name they give.
2. `scope.owner_principal` · web_fun becomes an authority of its own, no longer a concern of the platform's domains authority. Bhash Ganti, `bachipeachy@gmail.com`, owns it. Only the owner assigns or revokes a role, and each change leaves a record of who changed which holding.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.collatz_user` | A person of the staff, by their sign-in name, who acts as `collatz user` while they hold the role. The cases use Liam Adams, `liam.adams@omnibachi.org`, from the cast | Computes a sequence | Use the game under any other name |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.compute_sequence` | `collatz.sequence` | `actor.collatz_user` only | Follows the Collatz rule within the player's step budget, in `term.collatz_conjecture` |
