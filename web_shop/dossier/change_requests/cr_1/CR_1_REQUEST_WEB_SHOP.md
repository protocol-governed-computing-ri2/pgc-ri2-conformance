# CR_1 Problem Statement · `web_shop`

> This CR holds only what it changes. The tools compose it with `CR_0` into the full package (D57).
> Each `Clarify` table names a question the worker asked about the lines above it, and the lines
> that answer it.

| Domain | Change | Workflow | Answered by | Confirmed by |
| --- | --- | --- | --- | --- |
| `web_shop` | `CR_1`: a person who holds a wallet signs in through web_contacts, joins the shop, and owns their orders | `DBWF_JOIN_SHOP`, `DBWF_PLACE_ORDER`, `DBWF_PAY_ORDER`, `DBWF_PICK_ORDER`, `DBWF_SHIP_ORDER`, `DBWF_CANCEL_ORDER`, `DBWF_EXPIRE_ORDER`, `DBWF_VIEW_UNIT`, `DBWF_LIST_ORDERS`, `DBWF_LIST_MY_ORDERS` | The worker, as the owner's proxy | Owner |

---

## Q2 · What is the domain for?

`Q2.1` The conformance federation may compose web_shop. Its manifest lets web_shop ask web_contacts to
vouch for a signed-in person. No other federation may compose web_shop. This amends `CR_0`'s Q2.6.

```yaml
DN-8:
  kind: federations
  title: "Which federations may compose the domain?"
  from: [Q2.1]
  feeds: [B-8]
  label: decision
  since: CR_0
  value:
    - federation: conformance
      reason: "The conformance federation lets web_shop ask web_contacts whether a signed-in person holds a wallet."
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C2.1 | What may web_shop ask of another member? | Q2.1 |

## Q3 · Who takes part?

`Q3.1` **The shopper** is now a real person. They sign in once, by name. When they open web_shop's
pages, the platform asks web_contacts to vouch for them, and web_shop sees them only under
web_contacts' reference. web_shop never learns their name, email address or wallet address. A person
with no wallet gets no reference, and web_shop sees them under no name.

`Q3.2` The shopkeeper and the warehouse still sign in by role, and the shopkeeper no longer records
customers. This amends `CR_0`'s Q3.1 and Q3.2.

```yaml
AC-2:
  kind: actor
  title: "The shopper"
  from: [Q3.1]
  feeds: [B-4]
  label: decision
  since: CR_0
  value:
    actor: shopper
    sample_name: d4b81f37
    signs_in_through: {from: web_contacts, service: shopper}
    identified_by: >-
      web_contacts' reference for them, which the platform gives in place of their sign-in name. The
      service reads that reference and never grants it.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C3.1 | Who may shop, and how does the shop know them? | Q3.1, Q3.2 |

## Q4 · How does each interaction start and end?

1. `Q4.1` **An order is now its own record.** It names its unit and its customer, and it carries the
   stage that `CR_0` kept on the unit. This amends `CR_0`'s Q4.17.
2. `Q4.2` **Join the shop.** A wallet holder joins once, with one click. The shop keeps web_contacts'
   reference for them, and they may then order. This replaces `CR_0`'s record a customer.
3. `Q4.3` A person nobody vouches for cannot join: "Only a person who holds a wallet may join." A
   person who joined before hears "You have already joined the shop."
4. `Q4.4` **Your own orders only.** The platform finds the customer by the reference the person signed in
   under, and makes them the owner of each order they place. They pay for, cancel and list only their
   own orders. For another person's order they hear "You have no such order." A person who has not
   joined hears "Only a customer may do this. Join the shop first."
5. `Q4.5` **Place an order.** A customer orders a unit nobody has ordered. For any other unit they hear
   "This unit is already ordered."
6. `Q4.6` **Pay.** Payment still moves no money.
7. `Q4.7` **Pick and ship.** The warehouse picks a paid order, and the shop ships it at once. A shipped
   order stays on record, so its unit never sells again.
8. `Q4.8` **Cancel.** A customer cancels an order until they pay. The shop deletes the order, and the
   unit may be ordered again.
9. `Q4.9` **Expire.** Time deletes an order left unpaid for an hour, as before. The shopkeeper may also
   expire an unpaid order by hand.
10. `Q4.10` **View a unit** now shows the unit's item and barcode. A unit on its own has no order stage.
11. `Q4.11` **List the orders.** The shopkeeper and the warehouse list the orders, at most 100, each with
    its id, unit and stage. The list never shows a customer.
12. `Q4.12` **List my orders.** A customer lists their own orders in the same way.

```yaml
RU-4:
  kind: rule
  title: "A customer has a wallet address"
  from: [Q4.2]
  feeds: [O-2]
  label: decision
  since: CR_0
  value: removed

WF-9:
  kind: workflow
  title: "Join the shop"
  from: [Q4.2, Q4.3, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: join shop
    subdomain: shop
    does: create
    thing: customer
    creates: a customer, known only by web_contacts' reference for the person
    inputs: {}
    outcomes: [shop joined, "refused, already joined", refused]
    refuses:
      refused, already joined: contact reference
    affects:
      customer: {change: created, to: joined}
    authorization:
      actors: [shopper]
      account: true
      when: "actor.name != '' && actor.name != 'shopkeeper' && actor.name != 'warehouse'"
      refuses_with: "Only a person who holds a wallet may join."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: web_contacts vouches for a wallet holder, and the shop trusts that
    public:
      public_name: shop.join_shop
      result_classes:
        shop joined: accepted
        refused, already joined: refused
        refused: refused
      says:
        shop joined: Welcome to the shop. You may now order.
        refused, already joined: You have already joined the shop.
    interface:
      through: a web page
      enters: {}
      sees: one status
      updates: makes the person a customer
    type: simple
    trigger: {intent: join shop}
    announces: [EV-9]
    saved_together: [customer, the activity trail entry]
    sisters: []

WF-3:
  kind: workflow
  title: "Place an order"
  from: [Q4.4, Q4.5, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: place order
    subdomain: shop
    does: create
    thing: order
    creates: an order at ordered, for one unit, owned by the customer who places it
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [order placed, "refused, unit not stocked", "refused, unit already ordered", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
    refuses:
      refused, unit already ordered: unit
    affects:
      order: {change: created, to: ordered}
    authorization:
      actors: [shopper]
      account: true
      when: "actor.name != '' && actor.name != 'shopkeeper' && actor.name != 'warehouse'"
      refuses_with: "Only a customer may do this. Join the shop first."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: only a customer orders, and the order is theirs alone
    public:
      public_name: shop.place_order
      result_classes:
        order placed: accepted
        refused, unit not stocked: refused
        refused, unit already ordered: refused
        refused: refused
      says:
        order placed: The unit is ordered for you.
        refused, unit not stocked: No unit has this id.
        refused, unit already ordered: This unit is already ordered.
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: one status
      updates: orders the unit
    type: simple
    trigger: {intent: place order}
    announces: [EV-3]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-4:
  kind: workflow
  title: "Pay for an order"
  from: [Q4.4, Q4.6, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: pay order
    subdomain: shop
    does: change
    thing: order
    may_change: the order's stage, from ordered to paid
    keeps: the order's unit and its customer
    inputs:
      order: {type: text, required: true, means: the order's id}
    outcomes: [order paid, "refused, order unknown", "refused, not awaiting payment", refused]
    finds:
      order:
        missing: "refused, order unknown"
        out_of_state: "refused, not awaiting payment"
    affects:
      order: {change: paid, from: ordered, to: paid}
    authorization:
      actors: [shopper]
      account: true
      when: "actor.name != '' && actor.name != 'shopkeeper' && actor.name != 'warehouse'"
      refuses_with: "Only a customer may do this. Join the shop first."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: a customer pays for their own order
    public:
      public_name: shop.pay_order
      result_classes:
        order paid: accepted
        refused, order unknown: refused
        refused, not awaiting payment: refused
        refused: refused
      says:
        order paid: The order is paid.
        refused, order unknown: You have no such order.
        refused, not awaiting payment: The order is not awaiting payment.
    interface:
      through: a web page
      enters:
        order: the order's id
      sees: one status
      updates: pays for the order
    type: simple
    trigger: {intent: pay order}
    announces: [EV-4]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-5:
  kind: workflow
  title: "Pick an order"
  from: [Q4.7, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: pick order
    subdomain: shop
    does: change
    thing: order
    may_change: the order's stage, from paid to picked
    keeps: the order's unit and its customer
    inputs:
      order: {type: text, required: true, means: the order's id}
    outcomes: [order picked, "refused, order unknown", "refused, not paid", refused]
    finds:
      order:
        missing: "refused, order unknown"
        out_of_state: "refused, not paid"
    affects:
      order: {change: picked, from: paid, to: picked}
    authorization:
      actors: [warehouse]
      when: "actor.name == 'warehouse'"
      refuses_with: "Not authorized."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the warehouse picks
    public:
      public_name: shop.pick_order
      result_classes:
        order picked: accepted
        refused, order unknown: refused
        refused, not paid: refused
        refused: refused
      says:
        order picked: The order is picked.
        refused, order unknown: No order has this id.
        refused, not paid: The order is not paid.
    interface:
      through: a web page
      enters:
        order: the order's id
      sees: one status
      updates: picks the order
    type: simple
    trigger: {intent: pick order}
    announces: [EV-5]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-6:
  kind: workflow
  title: "Ship an order"
  from: [Q4.7, Q7.2, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: ship order
    subdomain: shop
    does: change
    thing: order
    may_change: the order's stage, from picked to shipped
    keeps: the order's unit and its customer
    inputs:
      order: {type: text, required: true, means: the order's id}
    outcomes: [order shipped, "refused, order unknown", "refused, not picked", refused]
    finds:
      order:
        missing: "refused, order unknown"
        out_of_state: "refused, not picked"
    affects:
      order: {change: shipped, from: picked, to: shipped}
    authorization:
      actors: [warehouse]
      when: "actor.name == 'warehouse'"
      refuses_with: "Not authorized."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the warehouse ships by hand, when the shop has not already shipped the order
    public:
      public_name: shop.ship_order
      result_classes:
        order shipped: accepted
        refused, order unknown: refused
        refused, not picked: refused
        refused: refused
      says:
        order shipped: The order is shipped.
        refused, order unknown: No order has this id.
        refused, not picked: The order is not picked.
    interface:
      through: a web page
      enters:
        order: the order's id
      sees: one status
      updates: ships the order
    type: simple
    trigger: {intent: ship order}
    announces: [EV-6]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-7:
  kind: workflow
  title: "Cancel an order"
  from: [Q4.4, Q4.8, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: cancel order
    subdomain: shop
    does: change
    thing: order
    may_change: everything; the order is deleted
    keeps: nothing; the unit may be ordered again
    inputs:
      order: {type: text, required: true, means: the order's id}
    outcomes: [order cancelled, "refused, order unknown", "refused, not awaiting payment", refused]
    finds:
      order:
        missing: "refused, order unknown"
        out_of_state: "refused, not awaiting payment"
    affects:
      order: {change: deleted, from: ordered, to: cancelled}
    authorization:
      actors: [shopper]
      account: true
      when: "actor.name != '' && actor.name != 'shopkeeper' && actor.name != 'warehouse'"
      refuses_with: "Only a customer may do this. Join the shop first."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: a customer may cancel their own order until they pay
    public:
      public_name: shop.cancel_order
      result_classes:
        order cancelled: accepted
        refused, order unknown: refused
        refused, not awaiting payment: refused
        refused: refused
      says:
        order cancelled: The order is cancelled.
        refused, order unknown: You have no such order.
        refused, not awaiting payment: The order is not awaiting payment.
    interface:
      through: a web page
      enters:
        order: the order's id
      sees: one status
      updates: deletes the order, so the unit may be ordered again
    type: simple
    trigger: {intent: cancel order}
    announces: [EV-7]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-10:
  kind: workflow
  title: "Expire an unpaid order"
  from: [Q4.9, Q7.3, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: expire order
    subdomain: shop
    does: change
    thing: order
    may_change: everything; the order is deleted
    keeps: nothing; the unit may be ordered again
    inputs:
      order: {type: text, required: true, means: the order's id}
    outcomes: [order expired, "refused, order unknown", "refused, not awaiting payment", refused]
    finds:
      order:
        missing: "refused, order unknown"
        out_of_state: "refused, not awaiting payment"
    affects:
      order: {change: deleted, from: ordered, to: cancelled}
    authorization:
      actors: [shopkeeper]
      when: "actor.name == 'shopkeeper'"
      refuses_with: "Not authorized."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop changes anything
      reason: the shopkeeper may free a unit by hand before the hour does
    public:
      public_name: shop.expire_order
      result_classes:
        order expired: accepted
        refused, order unknown: refused
        refused, not awaiting payment: refused
        refused: refused
      says:
        order expired: The order is expired.
        refused, order unknown: No order has this id.
        refused, not awaiting payment: The order is not awaiting payment.
    interface:
      through: a web page
      enters:
        order: the order's id
      sees: one status
      updates: deletes the order, so the unit may be ordered again
    type: simple
    trigger: {intent: expire order}
    announces: [EV-10]
    saved_together: [order, the activity trail entry]
    sisters: []

WF-8:
  kind: workflow
  title: "View a unit"
  from: [Q4.10, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_0
  value:
    operation: view unit
    subdomain: shop
    does: read
    thing: unit
    inputs:
      unit: {type: text, required: true, means: the unit's id}
    outcomes: [unit viewed, "refused, unit not stocked", refused]
    finds:
      unit:
        missing: "refused, unit not stocked"
    visible: [item, barcode]
    authorization:
      actors: [shopkeeper, shopper, warehouse]
      when: "actor.name != ''"
      refuses_with: Not authorized.
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop reads anything
      reason: anyone who gives a name may see a unit
    public:
      public_name: shop.view_unit
      result_classes:
        unit viewed: accepted
        refused, unit not stocked: refused
        refused: refused
      says:
        refused, unit not stocked: No unit has this id.
    interface:
      through: a web page
      enters:
        unit: the unit's id
      sees: the unit's item and barcode
      updates: nothing
    type: simple
    trigger: {intent: view unit}
    announces: [EV-8]
    saved_together: [the activity trail entry]
    sisters: []

WF-11:
  kind: workflow
  title: "List the orders"
  from: [Q4.11, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: list orders
    subdomain: shop
    does: query
    thing: order
    inputs:
      stage:
        type: text
        required: false
        when_empty: ""
        means: the stage to list, or nothing for every order
    outcomes: [orders listed, refused]
    filters:
      match: {stage: stage}
      same_when: exactly
      states: [ordered, paid, picked, shipped]
      when_none_given: lists every record
    visible: [unit, stage]
    at_most: 100
    authorization:
      actors: [shopkeeper, warehouse]
      when: "actor.name == 'shopkeeper' || actor.name == 'warehouse'"
      refuses_with: "Not authorized."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop reads anything
      reason: the warehouse finds what to pick, and the shopkeeper sees what sold
    public:
      public_name: shop.list_orders
      result_classes:
        orders listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        stage: a stage, or nothing for every order
      sees: each order with its id, unit and stage, and never its customer
      updates: nothing
    type: simple
    trigger: {intent: list orders}
    announces: [EV-11]
    saved_together: [the activity trail entry]
    sisters: []

WF-12:
  kind: workflow
  title: "List my orders"
  from: [Q4.12, Q8.1]
  feeds: [O-1, B-5, B-6, P-3]
  label: decision
  since: CR_1
  value:
    operation: list my orders
    subdomain: shop
    does: query
    thing: order
    inputs:
      stage:
        type: text
        required: false
        when_empty: ""
        means: the stage to list, or nothing for every order
    outcomes: [my orders listed, refused]
    filters:
      match: {stage: stage}
      same_when: exactly
      states: [ordered, paid, picked, shipped]
      when_none_given: lists every record
    visible: [unit, stage]
    at_most: 100
    authorization:
      actors: [shopper]
      account: true
      when: "actor.name != '' && actor.name != 'shopkeeper' && actor.name != 'warehouse'"
      refuses_with: "Only a customer may do this. Join the shop first."
      keeps: the activity trail keeps every request, admitted or refused
      checked: before web_shop reads anything
      reason: a customer sees only their own orders
    public:
      public_name: shop.my_orders
      result_classes:
        my orders listed: accepted
        refused: refused
    interface:
      through: a web page
      enters:
        stage: a stage, or nothing for every order
      sees: their own orders, each with its id, unit and stage
      updates: nothing
    type: simple
    trigger: {intent: list my orders}
    announces: [EV-12]
    saved_together: [the activity trail entry]
    sisters: []
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C4.1 | What does a person do before they order, and whose orders do they reach? | Q4.1 to Q4.6 |
| C4.2 | How does an order end? | Q4.7 to Q4.9 |
| C4.3 | Who sees which orders? | Q4.10 to Q4.12 |

## Q6 · What does the service keep, and what must stay private?

1. `Q6.1` **The unit** keeps its barcode and its item, and stays on the shelf's list for good.
2. `Q6.2` **The customer** keeps web_contacts' reference for the person, and nothing else about them. A
   wallet address no longer reaches the shop.
3. `Q6.3` **The order** keeps its unit, its customer and its stage: ordered, paid, picked or shipped. A
   cancelled order is deleted.
4. `Q6.4` The activity trail keeps no contact reference. No event and no list shows one.
5. `Q6.5` A customer recorded by wallet address in `CR_0` matches no reference. `CR_0`'s shop only ever
   held test data, so this change starts on an empty store.

```yaml
RC-2:
  kind: record
  title: "A unit on the shelf"
  from: [Q6.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: unit
    subdomain: shop
    identity: an identifier the service assigns when the unit goes on the shelf; it never changes
    fields:
      barcode: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: A unit already has this barcode.}
      item: {type: reference, of: item, role: attribute, required: true}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [add unit]

LC-2:
  kind: lifecycle
  title: "A unit's stages"
  from: [Q6.1]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: unit
    lifecycle:
      states: [on shelf]
      initial: [on shelf]
      final: [on shelf]
      transitions:
        - {to: on shelf, by: add unit}

RC-3:
  kind: record
  title: "A customer"
  from: [Q6.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: customer
    subdomain: shop
    identity: an identifier the service assigns when the person joins; it never changes
    fields:
      contact reference: {type: text, role: attribute, required: true, unique_within: the service, refuses_with: You have already joined the shop.}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [join shop]

LC-3:
  kind: lifecycle
  title: "A customer's stages"
  from: [Q6.2]
  feeds: [C-1]
  label: decision
  since: CR_0
  value:
    state: customer
    lifecycle:
      states: [joined]
      initial: [joined]
      final: [joined]
      transitions:
        - {to: joined, by: join shop}

RC-4:
  kind: record
  title: "An order"
  from: [Q6.3]
  feeds: [C-1]
  label: decision
  since: CR_1
  value:
    state: order
    subdomain: shop
    identity: an identifier the service assigns when the customer orders; it never changes
    object_owner: customer
    fields:
      customer: {type: reference, of: customer, role: attribute, required: true}
      unit: {type: reference, of: unit, role: attribute, required: true, unique_within: the service, refuses_with: This unit is already ordered.}
      stage: {type: text, role: lifecycle, required: true}
    written_by: [place order, pay order, pick order, ship order, cancel order, expire order]

LC-4:
  kind: lifecycle
  title: "An order's stages"
  from: [Q6.3, Q4.7, Q4.8, Q4.9]
  feeds: [C-1]
  label: decision
  since: CR_1
  value:
    state: order
    lifecycle:
      states: [ordered, paid, picked, shipped, cancelled]
      initial: [ordered]
      final: [shipped, cancelled]
      transitions:
        - {to: ordered, by: place order}
        - {from: ordered, to: paid, by: pay order}
        - {from: paid, to: picked, by: pick order}
        - {from: picked, to: shipped, by: ship order}
        - {from: ordered, to: cancelled, by: cancel order}
        - {from: ordered, to: cancelled, by: expire order}

RQ-1:
  kind: request_record
  title: "The activity trail"
  from: [Q6.4]
  feeds: [C-5]
  label: decision
  since: CR_0
  value:
    - record: the activity trail
      holds: >-
        every request, admitted or refused. Each entry holds who asked, the operation, its position
        and time, the request identity, the ids of the records it changed, and the outcome.
      leaves_out: every contact reference
      reviewed_by: support staff
      removed_by: nobody; the trail keeps every entry
      atomic_with: [add item, add unit, join shop, place order, pay order, pick order, ship order, cancel order, expire order, view unit, list orders, list my orders]
      platform_records: the requests that the platform refuses before web_shop runs. The platform keeps them under its own evidence rules.

DN-6:
  kind: privacy
  title: "Which details are personal, and where must they never appear?"
  from: [Q6.2, Q6.4]
  feeds: []
  label: decision
  since: CR_0
  value:
    personal_details: none; web_shop keeps no name and no email address
    pseudonymous: [contact reference]
    never_in: [an announcement, the activity trail, a list, the view of a unit]
    staff_see: the shopkeeper and the warehouse see each order's unit and stage, and never its customer

DN-10:
  kind: application_support
  title: "What does the domain keep for support staff?"
  from: [Q6.4]
  feeds: [P-5]
  label: decision
  since: CR_0
  value:
    - need: the activity trail
      keeps: every request, answered or refused, with no contact reference
      reviewed_by: support staff
      removed_by: nobody; the trail keeps every entry
```

| Term | Meaning | Not to be confused with |
| --- | --- | --- |
| `Q6.6` Contact reference | web_contacts' own reference for a person, which it gives web_shop alone | The reference web_wallet gets for the same person |
| `Q6.7` Customer | A shopper who joined the shop | Shopper |
| `Q6.8` Shopper | A person who signed in, and for whom web_contacts vouches because they hold a wallet | Customer |
| `Q6.9` Order | A customer's claim on one unit. As an input, its id | Unit |
| `Q6.10` Stage | Where an order stands: ordered, paid, picked or shipped | Status |
| `Q6.11` Shelf | The units the shop holds | Catalog |

```yaml
TM-17:
  kind: term
  title: "Contact reference"
  from: [Q6.6]
  feeds: [T-1]
  label: decision
  since: CR_1
  value:
    term: contact reference
    means: "web_contacts' own reference for a person, which it gives web_shop alone"

TM-11:
  kind: term
  title: "Customer"
  from: [Q6.7]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: customer
    means: "a shopper who joined the shop"

TM-16:
  kind: term
  title: "Shopper"
  from: [Q6.8]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: shopper
    means: "a person who signed in, and for whom web_contacts vouches because they hold a wallet"

TM-8:
  kind: term
  title: "Order"
  from: [Q6.9]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: order
    means: "a customer's claim on one unit. As an input, its id"

TM-9:
  kind: term
  title: "Stage"
  from: [Q6.10]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: stage
    means: "where an order stands: ordered, paid, picked or shipped"

TM-7:
  kind: term
  title: "Shelf"
  from: [Q6.11]
  feeds: [T-1]
  label: decision
  since: CR_0
  value:
    term: shelf
    means: "the units the shop holds"

TM-15:
  kind: term
  title: "Wallet address"
  from: [Q6.2]
  feeds: [T-1]
  label: decision
  since: CR_0
  value: removed
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C6.1 | Which record keeps what, and what stays private? | Q6.1 to Q6.5 |
| C6.2 | Which words change their meaning? | Q6.6 to Q6.11 |

## Q7 · Who should hear about it, and what comes next?

`Q7.1` Each operation announces one event when it succeeds. The events of an order carry the order, and
no customer.

`Q7.2` **Shipping waits for the pick,** as before. The shop now looks at the order's stage.

`Q7.3` **An unpaid order waits an hour,** as before. Time then expires the order.

```yaml
EV-9:
  kind: event
  title: "A person joined the shop"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: join shop
    event: shop joined
    meaning: "A wallet holder became a customer, and may order."
    carries: [customer]
    heard_by: []

EV-3:
  kind: event
  title: "An order is placed"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: place order
    event: order placed
    meaning: "A customer ordered a unit, and the order waits for payment."
    carries: [order]
    heard_by: []

EV-4:
  kind: event
  title: "An order is paid"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: pay order
    event: order paid
    meaning: "A customer paid for their order, which now waits for the warehouse."
    carries: [order]
    heard_by: [WF-6]

EV-5:
  kind: event
  title: "An order is picked"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: pick order
    event: order picked
    meaning: "The warehouse picked a paid order, which is ready to ship."
    carries: [order]
    heard_by: [WF-6]

EV-6:
  kind: event
  title: "An order is shipped"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order shipped
    meaning: "A picked order left the shop."
    carries: [order]
    heard_by: []

EV-7:
  kind: event
  title: "An order is cancelled"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_0
  value:
    operation: cancel order
    event: order cancelled
    meaning: "A customer ended their unpaid order, and its unit may be ordered again."
    carries: [order]
    heard_by: []

EV-10:
  kind: event
  title: "An order expired"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: expire order
    event: order expired
    meaning: "An unpaid order ended, and its unit may be ordered again."
    carries: [order]
    heard_by: []

EV-11:
  kind: event
  title: "The orders were listed"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: list orders
    event: orders listed
    meaning: "The shopkeeper or the warehouse looked at the orders, and nothing changed."
    carries: []
    heard_by: []

EV-12:
  kind: event
  title: "A customer listed their orders"
  from: [Q7.1, Q8.2]
  feeds: [O-4]
  label: decision
  since: CR_1
  value:
    operation: list my orders
    event: my orders listed
    meaning: "A customer looked at their own orders, and nothing changed."
    carries: []
    heard_by: []

LS-1:
  kind: listener
  title: "A payment ships the order only once it is picked"
  from: [Q7.2]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order paid
    inputs:
      - {input: order, carried: order}
    when: {carried: order, in: [picked]}
    reason: a picked order that is paid for needs nothing more to ship

LS-2:
  kind: listener
  title: "A pick ships the order"
  from: [Q7.2]
  feeds: [O-6]
  label: decision
  since: CR_0
  value:
    operation: ship order
    event: order picked
    inputs:
      - {input: order, carried: order}
    when: {carried: order, in: [picked]}
    reason: a picked order that is paid for needs nothing more to ship

DL-1:
  kind: deadline
  title: "An unpaid order expires after an hour"
  from: [Q7.3]
  feeds: [O-7]
  label: decision
  since: CR_0
  value:
    operation: expire order
    record: order
    state: ordered
    after: 3600
    reason: a unit no shopper pays for goes back on the shelf for the next customer

DN-13:
  kind: workflows
  title: "Which workflows does the business intend?"
  from: [Q7.1]
  feeds: []
  label: decision
  since: CR_0
  value:
    - change: CR_0
      workflow: [add item, add unit, record a customer by hand, place order, pay order, pick order, ship order, cancel order, view unit]
      plan: the shop, its customers, its orders and the wait for payment
    - change: CR_1
      workflow: [join shop, place order, pay order, pick order, ship order, cancel order, expire order, view unit, list orders, list my orders]
      plan: a wallet holder signs in through web_contacts, and owns their orders
    - change: later
      workflow: [list the units for sale, pay from a wallet, pick before payment, order several units, refund an order]
      plan: each as a slice needs it
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C7.1 | What starts on its own, and when? | Q7.2, Q7.3 |

## Q8 · What does the business call each workflow, the request, what happened, and the people?

| Kind | Name |
| --- | --- |
| `Q8.1` Workflows | `DBWF_JOIN_SHOP` replaces `DBWF_RECORD_CUSTOMER`. New: `DBWF_EXPIRE_ORDER`, `DBWF_LIST_ORDERS`, `DBWF_LIST_MY_ORDERS`. Public names are `shop.<operation>`, and `shop.my_orders` |
| `Q8.2` Events | `DBEV_SHOP_JOINED` replaces `DBEV_CUSTOMER_RECORDED`. New: `DBEV_ORDER_EXPIRED`, `DBEV_ORDERS_LISTED`, `DBEV_MY_ORDERS_LISTED` |

| Clarify | Question | Answered in |
| --- | --- | --- |
| C8.1 | What does the business call the new workflows and events? | Q8.1, Q8.2 |

## Q9 · What is out of scope, and what is not decided yet?

`Q9.1` **Out of scope for `CR_1`:**

- `Q9.2` Deleting the customer of a person web_contacts forgets. Nobody can work out the reference again,
  so the customer and their orders are tied to nobody.
- `Q9.4` A list of the units for sale. A shopper still orders by the unit's id.

`Q9.3` **Not decided yet:** nothing.

```yaml
DN-2:
  kind: problem
  title: "What does the domain do, and what does it leave out?"
  from: [Q2.1, Q4.1, Q4.2, Q9.1, Q9.2, Q9.3]
  feeds: [P-2]
  label: decision
  since: CR_0
  value:
    statement: >-
      A small online shop on one machine, made to test how a process waits. The shopkeeper lists items
      and puts units of them on the shelf. A shopper orders one unit and pays for it, the warehouse
      picks it, and the shop ships it as soon as it is picked. An order left unpaid for an hour cancels
      itself, and its unit may be ordered again. Each unit sells once. Only a person who
      holds a wallet shops: web_contacts vouches for them when they sign in, under its own reference, and
      the shop never learns who they are. A person joins the shop once, and then pays for, cancels and
      sees only their own orders.
    leaves_out:
      - Real payment, which a later change takes from the customer's wallet.
      - Deleting the customer of a person web_contacts forgets.
      - A list of the units for sale.
      - Accounts and carts.
      - An order of several units, refunds and returns.
      - Picking before payment.
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C9.1 | What does CR_1 leave out? | Q9.1 to Q9.4 |

## Q10 · Can you give examples?

`Q10.1` The examples use two references: the shopper's, `d4b81f37`, and a second wallet holder's, `7a90c2ee`.

| Given | Request, with values | What happens | Runs in |
| --- | --- | --- | --- |
| `Q10.2` An empty shop | A wallet holder joins | Welcome to the shop. You may now order. | This change |
| `Q10.3` The customer of RN-29 | The same person joins again | Refused: "You have already joined the shop." | This change |
| `Q10.4` An empty shop | A person with no wallet joins | Refused: "Only a person who holds a wallet may join." | This change |
| `Q10.5` An empty shop | The shopkeeper joins | Refused: "Only a person who holds a wallet may join." | This change |
| `Q10.6` The unit of RN-5, and the customer of RN-29 | The customer orders the unit | The unit is ordered for you. | This change |
| `Q10.7` The order of RN-9, and a second customer | The second customer orders the same unit | Refused: "This unit is already ordered." | This change |
| `Q10.8` The customer of RN-29, and no units | The customer orders unit `99` | Refused: "No unit has this id." | This change |
| `Q10.9` The unit of RN-5, and no customers | A wallet holder orders before joining | Refused: "Only a customer may do this. Join the shop first." | This change |
| `Q10.10` The unit of RN-5 | The warehouse orders the unit | Refused: "Only a customer may do this. Join the shop first." | This change |
| `Q10.11` An empty shop | Another wallet holder joins | Welcome to the shop. You may now order. | This change |
| `Q10.12` The order of RN-9, ordered | The customer pays | The order is paid. | This change |
| `Q10.13` The order of RN-12, paid | The customer pays again | Refused: "The order is not awaiting payment." | This change |
| `Q10.14` The order of RN-9, and a second customer | The second customer pays for it | Refused: "You have no such order." | This change |
| `Q10.15` The order of RN-12, paid | The warehouse picks it | The order is picked. | This change |
| `Q10.16` The order of RN-9, ordered and unpaid | The warehouse picks it | Refused: "The order is not paid." | This change |
| `Q10.17` The order of RN-12, paid | The customer picks it | Refused: "Not authorized." | This change |
| `Q10.18` The order of RN-14, which the shop shipped | The warehouse ships it by hand | Refused: "The order is not picked." | This change |
| `Q10.19` The order of RN-14, which the shop shipped | The customer ships it | Refused: "Not authorized." | This change |
| `Q10.20` The order of RN-9, ordered | The customer cancels | The order is cancelled. | This change |
| `Q10.21` The order of RN-12, paid | The customer cancels | Refused: "The order is not awaiting payment." | This change |
| `Q10.22` The order of RN-9, and a second customer | The second customer cancels it | Refused: "You have no such order." | This change |
| `Q10.23` The order of RN-9 | A wallet holder who never joined cancels it | Refused: "Only a customer may do this. Join the shop first." | This change |
| `Q10.24` The order of RN-9 | A wallet holder who never joined pays | Refused: "Only a customer may do this. Join the shop first." | This change |
| `Q10.25` The unit of RN-17, whose order was cancelled | The customer orders the unit again | The unit is ordered for you. | This change |
| `Q10.26` The order of RN-9, ordered | The shopkeeper expires it | The order is expired. | This change |
| `Q10.27` The order of RN-9, ordered | The customer expires it | Refused: "Not authorized." | This change |
| `Q10.28` The unit of RN-5 | A shopper views it | Unit viewed | This change |
| `Q10.29` The order of RN-12, paid | The warehouse lists the paid orders | Orders listed | This change |
| `Q10.30` The order of RN-9 | The customer lists every order | Refused: "Not authorized." | This change |
| `Q10.31` The order of RN-9 | The customer lists their orders | My orders listed | This change |
| `Q10.32` The order of RN-9 | A wallet holder who never joined lists their orders | Refused: "Only a customer may do this. Join the shop first." | This change |

```yaml
RN-29:
  kind: case
  title: "A wallet holder joins the shop"
  from: [Q10.2]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: join shop
    caller: shopper
    given: an empty shop
    request: {}
    then: shop joined
    shows: {message: "Welcome to the shop. You may now order."}
    keeps: a customer with web_contacts' reference, and a trail entry
    because: web_contacts vouches for the person

RN-30:
  kind: case
  title: "A person joins once"
  from: [Q10.3]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: join shop
    caller: shopper
    after: [RN-29]
    given: the customer of RN-29
    request: {}
    then: refused, already joined
    shows: {message: "You have already joined the shop."}
    keeps: only a trail entry
    because: the shop keeps each person once

RN-31:
  kind: case
  title: "A person nobody vouches for does not join"
  from: [Q10.4]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: join shop
    caller: ""
    given: an empty shop
    request: {}
    then: refused
    shows: {message: "Only a person who holds a wallet may join."}
    keeps: only a trail entry
    because: web_contacts gives no reference for a person with no wallet

RN-32:
  kind: case
  title: "The shopkeeper does not join as a customer"
  from: [Q10.5]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: join shop
    caller: shopkeeper
    given: an empty shop
    request: {}
    then: refused
    shows: {message: "Only a person who holds a wallet may join."}
    keeps: only a trail entry
    because: the shopkeeper runs the shop

RN-9:
  kind: case
  title: "A customer orders a unit"
  from: [Q10.6]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5, RN-29]
    given: the unit of RN-5, and the customer of RN-29
    request: {unit: "@RN-5"}
    then: order placed
    shows: {message: "The unit is ordered for you."}
    keeps: an order at ordered, owned by the customer, and a trail entry
    because: nobody has ordered the unit

RN-10:
  kind: case
  title: "A unit sells once"
  from: [Q10.7]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9, RN-35]
    given: the order of RN-9, and a second customer
    request: {unit: "@RN-5"}
    then: refused, unit already ordered
    shows: {message: "This unit is already ordered."}
    keeps: only a trail entry
    because: an order for the unit exists

RN-11:
  kind: case
  title: "A unit the shop lacks"
  from: [Q10.8]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-29]
    given: the customer of RN-29, and no units
    request: {unit: "99"}
    then: refused, unit not stocked
    shows: {message: "No unit has this id."}
    keeps: only a trail entry
    because: the shop holds no such unit

RN-33:
  kind: case
  title: "No order before joining"
  from: [Q10.9]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5]
    given: the unit of RN-5, and no customers
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: "Only a customer may do this. Join the shop first."}
    keeps: only a trail entry
    because: the person has not joined the shop

RN-24:
  kind: case
  title: "The warehouse does not order"
  from: [Q10.10]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: warehouse
    after: [RN-1, RN-5]
    given: the unit of RN-5
    request: {unit: "@RN-5"}
    then: refused
    shows: {message: "Only a customer may do this. Join the shop first."}
    keeps: only a trail entry
    because: only a customer orders

RN-35:
  kind: case
  title: "A second person joins"
  from: [Q10.11]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: join shop
    caller: 7a90c2ee
    given: an empty shop
    request: {}
    then: shop joined
    shows: {message: "Welcome to the shop. You may now order."}
    keeps: a customer with web_contacts' reference, and a trail entry
    because: web_contacts vouches for the person

RN-12:
  kind: case
  title: "A customer pays"
  from: [Q10.12]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9, ordered
    request: {order: "@RN-9"}
    then: order paid
    shows: {message: "The order is paid."}
    keeps: the order, now paid, and a trail entry
    delivers: []
    because: the order awaits payment, and a paid order waits for the warehouse

RN-13:
  kind: case
  title: "Nobody pays for an order twice"
  from: [Q10.13]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the order of RN-12, paid
    request: {order: "@RN-9"}
    then: refused, not awaiting payment
    shows: {message: "The order is not awaiting payment."}
    keeps: only a trail entry
    because: the order is already paid

RN-25:
  kind: case
  title: "A person does not pay for another's order"
  from: [Q10.14]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pay order
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9, RN-35]
    given: the order of RN-9, and a second customer
    request: {order: "@RN-9"}
    then: refused, order unknown
    shows: {message: "You have no such order."}
    keeps: only a trail entry
    because: a customer reaches only their own orders

RN-14:
  kind: case
  title: "The warehouse picks a paid order"
  from: [Q10.15]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the order of RN-12, paid
    request: {order: "@RN-9"}
    then: order picked
    shows: {message: "The order is picked."}
    keeps: the order, now picked, and a trail entry. The shop then ships it
    delivers: [order shipped]
    because: a picked order that is paid for ships at once

RN-15:
  kind: case
  title: "An unpaid order is not picked"
  from: [Q10.16]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9, ordered and unpaid
    request: {order: "@RN-9"}
    then: refused, not paid
    shows: {message: "The order is not paid."}
    keeps: only a trail entry
    because: the warehouse picks only a paid order

RN-22:
  kind: case
  title: "A customer does not pick"
  from: [Q10.17]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: pick order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the order of RN-12, paid
    request: {order: "@RN-9"}
    then: refused
    shows: {message: "Not authorized."}
    keeps: only a trail entry
    because: only the warehouse picks

RN-16:
  kind: case
  title: "The shop has already shipped a picked order"
  from: [Q10.18]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: ship order
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9, RN-12, RN-14]
    given: the order of RN-14, which the shop shipped
    request: {order: "@RN-9"}
    then: refused, not picked
    shows: {message: "The order is not picked."}
    keeps: only a trail entry
    because: the pick shipped the order at once

RN-26:
  kind: case
  title: "A customer does not ship"
  from: [Q10.19]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: ship order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12, RN-14]
    given: the order of RN-14, which the shop shipped
    request: {order: "@RN-9"}
    then: refused
    shows: {message: "Not authorized."}
    keeps: only a trail entry
    because: only the warehouse ships by hand

RN-17:
  kind: case
  title: "A customer cancels an unpaid order"
  from: [Q10.20]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9, ordered
    request: {order: "@RN-9"}
    then: order cancelled
    shows: {message: "The order is cancelled."}
    keeps: no order, and a trail entry
    because: the order awaits payment

RN-18:
  kind: case
  title: "A paid order does not cancel"
  from: [Q10.21]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the order of RN-12, paid
    request: {order: "@RN-9"}
    then: refused, not awaiting payment
    shows: {message: "The order is not awaiting payment."}
    keeps: only a trail entry
    because: only an unpaid order cancels

RN-27:
  kind: case
  title: "A person does not cancel another's order"
  from: [Q10.22]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: cancel order
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9, RN-35]
    given: the order of RN-9, and a second customer
    request: {order: "@RN-9"}
    then: refused, order unknown
    shows: {message: "You have no such order."}
    keeps: only a trail entry
    because: a customer reaches only their own orders

RN-36:
  kind: case
  title: "A person who never joined has no order to cancel"
  from: [Q10.23]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: cancel order
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9
    request: {order: "@RN-9"}
    then: refused
    shows: {message: "Only a customer may do this. Join the shop first."}
    keeps: only a trail entry
    because: the person has not joined the shop

RN-37:
  kind: case
  title: "A person who never joined does not pay"
  from: [Q10.24]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: pay order
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9
    request: {order: "@RN-9"}
    then: refused
    shows: {message: "Only a customer may do this. Join the shop first."}
    keeps: only a trail entry
    because: the person has not joined the shop

RN-34:
  kind: case
  title: "A cancelled unit sells again"
  from: [Q10.25]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: place order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9, RN-17]
    given: the unit of RN-17, whose order was cancelled
    request: {unit: "@RN-5"}
    then: order placed
    shows: {message: "The unit is ordered for you."}
    keeps: a new order, and a trail entry
    because: the cancel deleted the first order

RN-38:
  kind: case
  title: "The shopkeeper frees a unit by hand"
  from: [Q10.26]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: expire order
    caller: shopkeeper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9, ordered
    request: {order: "@RN-9"}
    then: order expired
    shows: {message: "The order is expired."}
    keeps: no order, and a trail entry
    because: the order awaits payment

RN-39:
  kind: case
  title: "A customer does not expire an order"
  from: [Q10.27]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: expire order
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9, ordered
    request: {order: "@RN-9"}
    then: refused
    shows: {message: "Not authorized."}
    keeps: only a trail entry
    because: time or the shopkeeper expires an order

RN-19:
  kind: case
  title: "Anyone with a name views a unit"
  from: [Q10.28]
  feeds: [O-5]
  label: decision
  since: CR_0
  value:
    when: view unit
    caller: shopper
    after: [RN-1, RN-5]
    given: the unit of RN-5
    request: {unit: "@RN-5"}
    then: unit viewed
    keeps: only a trail entry
    because: anyone who gives a name may see a unit

RN-40:
  kind: case
  title: "The warehouse lists the orders"
  from: [Q10.29]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list orders
    caller: warehouse
    after: [RN-1, RN-5, RN-29, RN-9, RN-12]
    given: the order of RN-12, paid
    request: {stage: paid}
    then: orders listed
    keeps: only a trail entry
    because: the warehouse finds what to pick

RN-41:
  kind: case
  title: "A customer does not list every order"
  from: [Q10.30]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list orders
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9
    request: {stage: ""}
    then: refused
    shows: {message: "Not authorized."}
    keeps: only a trail entry
    because: a customer sees only their own orders

RN-42:
  kind: case
  title: "A customer lists their own orders"
  from: [Q10.31]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list my orders
    caller: shopper
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9
    request: {stage: ""}
    then: my orders listed
    keeps: only a trail entry
    because: the customer owns the order

RN-43:
  kind: case
  title: "A person who never joined has no orders"
  from: [Q10.32]
  feeds: [O-5]
  label: decision
  since: CR_1
  value:
    when: list my orders
    caller: 7a90c2ee
    after: [RN-1, RN-5, RN-29, RN-9]
    given: the order of RN-9
    request: {stage: ""}
    then: refused
    shows: {message: "Only a customer may do this. Join the shop first."}
    keeps: only a trail entry
    because: the person has not joined the shop
```

| Clarify | Question | Answered in |
| --- | --- | --- |
| C10.1 | Which successes and refusals show each operation, with real values? | Q10.1 to Q10.32 |
