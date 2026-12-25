# CR_3 Contract · web_shop

## Non-authoritative

> CR_3 keeps every order on record and lets the shop forget a person. A cancelled order used to be
> deleted, because a deleted order was the only one that gave up its unit. Now an order gives up its
> unit when it is cancelled. This change holds only what it changes: the tools compose it with the
> earlier CRs into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · A cancelled or expired order stays on record, and its unit may be ordered again. When web_contacts forgets a person, the shop erases its reference for them.
2. `scope.later` · This amends CR_1's `scope.later`: the shop now forgets the customer of a person web_contacts forgets. It still leaves out a list of the units for sale. Nothing waits on a decision.
3. `purpose.same_as_before` · Every other request, status and record stays as the earlier changes state it.

### Actors

| Name | How we recognize them | What they do | What they may never do |
| --- | --- | --- | --- |
| `actor.web_contacts` | By the name `web_contacts`, which the platform gives a service request it relays from that member | Asks the shop to forget a person web_contacts forgot | Learn whether the person was a customer |

### Workflows in delivery order

| Name | Public name | Who may start it | What it does |
| --- | --- | --- | --- |
| `workflow.cancel_order` | `shop.cancel_order` | `actor.shopper`, for their own order | Cancels an unpaid order, so the unit may be ordered again |
| `workflow.expire_order` | `shop.expire_order` | The shop, when an order waits too long; or `actor.shopkeeper`, by hand | Cancels an unpaid order |
| `workflow.forget_customer` | `shop.forget` | `actor.web_contacts`, through the service `forget` | Erases the reference of the customer it names. The orders stay |

| Name | Raised by | When and how often | What it carries | Who receives it |
| --- | --- | --- | --- | --- |
| `event.settled` | `workflow.forget_customer` | Once per customer forgotten | The customer's id, and no reference | Nobody |

1. `policy.unpaid_waits` · This amends CR_1's rule: when an order has stood ordered for `setting.payment_wait`, the shop expires it, and the order moves to cancelled.

### What we keep

| Record or log | Field | What it holds | How we store and compare it | Who may change it |
| --- | --- | --- | --- | --- |
| `record.order` | `unit` | The unit it claims | The unit's id, unique within the service among orders that are ordered, paid, picked or shipped | Nobody |
| `record.customer` | `contact_reference` | web_contacts' reference for the person, until the shop forgets them | Unique within the service, exactly as given | `workflow.forget_customer` erases it |
| `record.customer` | `stage` | Joined or forgotten | One of the stages | `workflow.forget_customer` |

### Lifecycle and privacy

| Name | Record or log | From | Workflow | To |
| --- | --- | --- | --- | --- |
| `transition.cancel` | `record.order` | ordered | `workflow.cancel_order` | cancelled |
| `transition.expire` | `record.order` | ordered | `workflow.expire_order` | cancelled |
| `transition.forget` | `record.customer` | joined | `workflow.forget_customer` | forgotten |

1. `policy.one_live_order` · A unit sits in at most one order that is ordered, paid, picked or shipped. A cancelled order gives up its unit for good. A shipped order keeps it, so a unit sells once.
2. `policy.forget` · When web_contacts forgets a person, the shop erases the customer's contact reference, and forgotten is final. The customer's orders stay, and nobody can name their customer. A person who returns joins again under a new reference.
