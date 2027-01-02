# CR_0 · web_fun

## Non-authoritative

> The [Collatz conjecture](https://en.wikipedia.org/wiki/Collatz_conjecture) says that every
> positive whole number eventually reaches 1 by repeating the same rule. The conjecture remains
> unsolved. Starting at 12, it takes nine steps to reach 1: `12, 6, 3, 10, 5, 16, 8, 4, 2, 1`.
>
> ## Problem statement · `web_fun`
>
> | Domain | Change | Owner | Answered by | Confirmed by |
> | --- | --- | --- | --- | --- |
> | `web_fun` | `CR_0`: the domain, and its first game, the Collatz conjecture | The web_fun owner | The worker, from the contract below | Waits for the owner |
>
> | Workflow | Why it exists | Its change request |
> | --- | --- | --- |
> | Compute sequence | The player picks a start and watches its sequence fall to 1. | [CR_0_COMPUTE_SEQUENCE.md](CR_0_COMPUTE_SEQUENCE.md) |
>
> ---
>
> ### Q1 · What is the domain name?
>
> `Q1.1` `web_fun`
>
> ### Q2 · What is the domain for?
>
> `Q2.1` web_fun is a collection of games. Each game has its own subdomain. This change brings one game, the
> Collatz conjecture.
>
> `Q2.2` web_fun is an authority of its own. Its owner decides the business rules.
>
> ### Q9 · What is out of scope, and what is not decided yet?
>
> - `Q9.1` A federation. web_fun stands alone, calls no other domain, and asks nobody to be a member of
>   web_contacts.
> - `Q9.2` Other games: each joins through a change of its own.
> - `Q9.3` Players who must be registered contacts: a later change may ask for it.
>
> `Q9.4` **Not decided yet:** nothing.

## Authoritative

### Domain

```yaml
domain: web_fun
why: >-
  web_fun is a collection of games. Its first game is the Collatz conjecture: a player picks a start and watches its
  sequence fall to 1.
owner: the web_fun owner
owner decides because: >-
  web_fun keeps the results that its players ask for, so its owner decides every change to its rules.
federation: none
trail read by: the platform operator
```

### Information model

```yaml
# ---- What values are valid ----

# A positive integer has only digits and no 0 at the start between any spaces.
# Moat: every workflow.
Positive integer:
  category: Definition
  has:
    word: positive integer
    tests: [only digits and no 0 at the start between any spaces]
  otherwise: "Enter a positive integer."
  examples:
    7 and 7 with a space at either end: positive integers
    0, -3, 7.5, 007, +7, 1e3 and 7,000: none
  from: [Q4.2, Q4.3]

# ---- What we keep, and how it may change ----

# The collatz_conjecture subdomain keeps no record.
# It holds the game that follows the Collatz rule within the player's step budget.
# Moat: every workflow.
Collatz subdomain:
  category: Definition
  subdomain:
    subdomain: collatz_conjecture
    holds: the game that follows the Collatz rule within the player's step budget
  from: [Q2.1]

# ---- What is always true of it ----

# We must never delete an entry of the result log.
# Moat: every workflow.
The log only grows:
  category: Constraint
  never deleted:
    what: an entry of the result log
  because: a person cleans up the log by hand
  from: [Q5.1, Q6.1]
```

### Shared rules

```yaml
# ---- What other words mean, and who is who ----

# The sequence is worked out from the start and the step budget.
# It gives the start, the sequence and the largest value.
# It ends in one of these ways: it reaches 1, a number comes twice, the step budget runs out, a number is too large.
# The machine cannot read how, and the cases judge it: it begins with the start. An even number is followed by half of it, and an odd number by 3 times it plus 1. Each number after the start takes one step. Before a number joins, it looks for its endings in this order. A number above 9007199254740991 is too large, and never joins. A sequence that stays empty has no start and no largest value.
# Moat: every workflow.
Sequence:
  category: Definition
  computed:
    word: sequence
    from: [start, step budget]
    gives:
      start: {is: a whole number, always there: except when a number is too large}
      sequence: {is: a list of whole numbers, always there: "yes"}
      largest value: {is: a whole number, always there: except when a number is too large}
    ends when: [it reaches 1, a number comes twice, the step budget runs out, a number is too large]
    how: >-
      it begins with the start. An even number is followed by half of it, and an odd number by 3 times it plus 1. Each
      number after the start takes one step. Before a number joins, it looks for its endings in this order. A number
      above 9007199254740991 is too large, and never joins. A sequence that stays empty has no start and no largest
      value
  because: the game never runs forever, and no number that is too large joins the sequence
  examples:
    "12": 12, 6, 3, 10, 5, 16, 8, 4, 2, 1
  from: [Q4.1, Q4.2, Q4.4, Q6.2]

# The result shows: start, step budget, sequence, largest value.
# Moat: every workflow.
Result:
  category: Definition
  shows:
    card: result
    fields: [start, step budget, sequence, largest value]
  from: [Q4.4, Q6.2]

# The result log is a file on this computer, which no domain runs.
# We reach it through entries that we add at its end.
# Moat: every workflow.
The result log:
  category: Definition
  reached:
    who: the result log
    as: a file on this computer
    through: entries that we add at its end
  from: [Q6.1]

# The collatz user is a role.
# We know the collatz user by the email address they prove.
# That lasts until the person signs out or the server stops.
# Moat: every workflow.
Collatz user:
  category: Definition
  known:
    who: the collatz user
    as: a role
    by: the email address they prove
    lasts: until the person signs out or the server stops
  from: [Q3.1, Q3.2]

# ---- What is always true ----

# An announcement must never carry a result's start, step budget, sequence or largest value.
# Moat: every workflow.
Nothing of a result in an announcement:
  category: Constraint
  never announced:
    record: result
    field: [start, step budget, sequence, largest value]
  because: the activity trail keeps every announcement, and never the entries or the sequence
  from: [Q6.4, Q7.1]

# ---- What nobody may do or see ----

# Nobody may ask for a workflow unless a grant lets them.
# Moat: every workflow.
Nobody starts a workflow without a grant:
  category: Ban
  nobody may ask:
    what: a workflow
    unless: a grant lets them
  otherwise: "Not authorized."
  because: every request needs its own permission, and a stranger learns nothing more
  from: [Q4.3]

# ---- What we trust ----

# To know the collatz user, we trust that only the person opens mail sent to their address.
# We look again when a game keeps something about its player.
# Moat: everything that rests on it. No workflow can check it.
Only the person reads their mail:
  category: Trust
  trust:
    to know: the collatz user
    what: only the person opens mail sent to their address
    moment: a game keeps something about its player
  because: the link works once, within 15 minutes, and the browser keeps only the session's random identifier
  from: [Q3.2]
```

### Where test cases start

```yaml
starts:
  empty log:
    given: the result log holds no entry
```
