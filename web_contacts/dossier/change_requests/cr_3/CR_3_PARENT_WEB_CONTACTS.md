# CR_3 Contract · web_contacts

## Non-authoritative

> CR_3 is the shop path of the `web` federation. web_contacts vouches to web_shop for a signed-in
> person who holds a wallet, and gives web_shop its own reference for them. This change holds only
> what it changes: the tools compose it with CR_0, CR_1 and CR_2 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · CR_3 lets web_shop ask web_contacts to vouch for a signed-in person. web_contacts answers with web_shop's own reference for a wallet holder, and with nothing for anyone else.
2. `scope.federation` · This amends CR_2's `scope.federation`: the `web` federation's manifest now also lets web_shop ask web_contacts to vouch for a signed-in person.
3. `scope.later` · This change leaves out telling web_shop that a person is forgotten. Once web_contacts deletes the contact, nobody can work out web_shop's reference again, so the customer it names is tied to nobody. Nothing waits on a decision.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_shop` | The name web_shop, which the platform gives a request it relays from that member | Asks web_contacts to vouch for a person who signed in | Learn the person's name, email address, contact id, wallet address or KYC grounds |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.vouch_for_shopper` | `contacts.vouch_for_shopper` | `actor.web_shop`, through the service `shopper` | Gives web_shop its own reference for a signed-in wallet holder, or nothing |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.shopper_vouched_for` | `workflow.vouch_for_shopper` | Once per request to vouch | Nothing | Nobody |

### What we keep

1. `policy.shop_reaches` · web_shop reaches web_contacts through an interactive request, which the platform relays and names by its sender. The platform asks it on web_shop's behalf when a signed-in person opens web_shop's pages.
2. `policy.own_reference` · web_shop's reference differs from web_wallet's reference for the same person, so the two members cannot match them.

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.shopper_wait` | How long the shopper service may take | 30 seconds |

### Privacy

1. `privacy.vouch` · The activity trail keeps each request to vouch, and never the reference it gave.

### Rules for every workflow

1. `policy.not_authorized` · web_contacts refuses a caller who may not perform an operation with “Not authorized.”
2. `testing.wallet_holder` · The examples use the cast of CR_0. Each case starts from the earlier cases it names.
