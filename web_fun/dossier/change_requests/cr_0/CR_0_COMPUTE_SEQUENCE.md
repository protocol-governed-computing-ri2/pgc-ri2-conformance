# CR_0 · Compute sequence

## Non-authoritative

> The player picks a start and watches its sequence fall to 1.
>
> ## Problem statement · Compute sequence
>
> The [parent](CR_0_PARENT_WEB_FUN.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> | Who | What they do | What they must never be able to do |
> | --- | --- | --- |
> | `Q3.1` The collatz user, a role that the owner assigns and revokes | Computes a sequence | Use the game under any other name |
>
> `Q3.2` The player signs in with a link mailed to their address. The link works once, within 15 minutes, and the
> sign-in lasts until they sign out or the server stops.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.1` **One Collatz step.** Halve the current number if it is even. If it is odd, triple it and add 1.
>    Both operations on an odd number together count as one step.
> 2. `Q4.2` **Playing the game.** The player enters a positive whole number on a simple web page and sees
>    its sequence. The step budget is the most steps a run may take. The service repeats the step
>    in a loop. It must never use recursion or run forever.
> 3. `Q4.3` The service refuses anyone without the role: "Not authorized." It refuses a start or a step budget that
>    is not a positive whole number: "Enter a positive integer." A step budget left out is 1000.
> 4. `Q4.4` The game ends in one of four ways: the sequence reaches 1, the step budget runs out, a number comes
>    twice, or a number grows larger than 9007199254740991. The player sees the numbers so far, and a graph
>    of them.
>
> ### Q5 · When are two the same?
>
> `Q5.1` Two games with the same start are two results. The game never looks at earlier ones.
>
> `Q5.2` A request that arrives again under the same request identity repeats the first outcome, without the
> sequence, and changes nothing. The identity lasts 30 days.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> 1. `Q6.1` **Keeping results.** For each run that reaches 1, the service tries to append the start and its
>    sequence to the result log. A person cleans up the log by hand.
> 2. `Q6.2` Each result keeps the start, the step budget, the sequence and its largest value.
> 3. `Q6.3` When the result is not saved, or nobody can tell, the player still sees the sequence, with a note that
>    says so.
> 4. `Q6.4` The activity trail keeps every request, and never the player's name, the entries or the sequence.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> `Q7.1` A sequence that reaches 1 announces "sequence computed", which carries nothing. Nobody hears it.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.1` Workflow | `DBWF_COMPUTE_SEQUENCE` |
> | `Q8.2` Event | "sequence computed" |
> | `Q8.3` Actor | `DBAC_COLLATZ_USER` |
> | `Q8.4` Public name | `collatz.sequence` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.1` Nothing | Start 7, no step budget | `7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1`, in 16 steps. The result is saved |
> | `Q10.2` Nothing | Start 0 | Refused: "Enter a positive integer." |
> | `Q10.3` Nothing | Start 27, step budget 50 | Stopped: "The step budget of 50 was reached." The last number is 566. Nothing is saved |
> | `Q10.4` Nothing | Somebody without the role, start 7 | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> `Q11.1` None.

## Authoritative

### Rules

```yaml
workflow: Compute sequence
why: The player picks a start and watches its sequence fall to 1.

# The collatz user may compute a sequence.
Who may · collatz user:
  category: Grant
  may:
    who: the collatz user
    workflow: compute a sequence
  because: only a person who holds the role plays
  from: [Q3.1, Q4.3]

They give:
  start: {is: a positive integer, if left out: we refuse, means: the first number of the sequence}
  step budget: {is: a positive integer, if left out: "1000", means: the most steps that the run may take}

# The sequence is worked out, and the rest happens only when it reaches 1.
# The result log is asked to append the result, with the start, the step budget, the sequence and the largest value.
# "sequence computed" is announced.
Then, all or nothing:
  category: Action
  worked out:
    what: sequence
    when: it reaches 1
  asked:
    who: the result log
    to: append the result
    fields: [start, step budget, sequence, largest value]
  announced:
    event: sequence computed
  from: [Q4.2, Q6.1, Q6.2, Q7.1, Q8.2]

# They see the result.
They see:
  category: Response
  sees:
    card: result
  from: [Q4.4, Q6.3]

# When the step budget runs out, they see "The step budget of {step budget} was reached." and the result.
They see · stopped by the step budget:
  category: Response
  says:
    when: the step budget runs out
    words: "The step budget of {step budget} was reached."
    card: result
  from: [Q4.4, Q10.3]

# When a number comes twice, they see "Loop detected." and the result.
They see · stopped by a loop:
  category: Response
  says:
    when: a number comes twice
    words: "Loop detected."
    card: result
  because: nobody knows a start that loops, and nobody has proved that there is none
  from: [Q4.4]

# When a number is too large, they see "Number too large to continue." and the result.
They see · stopped, number too large:
  category: Response
  says:
    when: a number is too large
    words: "Number too large to continue."
    card: result
  from: [Q4.4]

# When the result log gives "not saved", nothing was done, and they also see "Result not saved."
They see · not saved:
  category: Response
  adds:
    who: the result log
    answer: not saved
    so: nothing was done
    words: "Result not saved."
  from: [Q6.3]

# When the result log gives "nobody can tell", nobody knows whether it was done, and they also see "We can't tell whether the result was saved."
They see · nobody can tell:
  category: Response
  adds:
    who: the result log
    answer: nobody can tell
    so: nobody knows whether it was done
    words: "We can't tell whether the result was saved."
  from: [Q6.3]

# ---- Shared rules that also apply ----
# With every workflow: Positive integer · Sequence · Result · The result log · The log only grows · Nothing of a result in an announcement · Nobody starts a workflow without a grant.
```

### Test cases

```yaml
cases:
  case.seven:
    title: A start of 7 reaches 1 in 16 steps
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7"}
    learns: {start: "7", sequence: [7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1], largest value: "52", step budget: "1000"}
    then: sequence computed
    because: the sequence reaches 1 within the default budget of 1000 steps, and the log takes the result
    from: [Q10.1, Q4.2]
  case.one:
    title: A start of 1 needs no step
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "1"}
    learns: {start: "1", sequence: [1], largest value: "1", step budget: "1000"}
    then: sequence computed
    because: the sequence begins with the start, which is 1 already
    from: [Q4.4]
  case.last_allowed_step:
    title: The last allowed step reaches 1
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "2", step budget: " 1 "}
    learns: {start: "2", sequence: [2, 1], largest value: "2", step budget: "1"}
    then: sequence computed
    because: reaching 1 comes before the budget, and spaces around an entry do not count
    from: [Q4.4]
  case.spaces_around:
    title: Spaces around the start
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: " 7 "}
    learns: {start: "7", sequence: [7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1], largest value: "52", step budget: "1000"}
    then: sequence computed
    because: spaces at either end do not count
    from: [Q4.3]
  case.blank_budget:
    title: A budget of spaces alone
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "27", step budget: "   "}
    learns: {start: "27", sequence: [27, 82, 41, 124, 62, 31, 94, 47, 142, 71, 214, 107, 322, 161, 484, 242, 121, 364, 182, 91, 274, 137, 412, 206, 103, 310, 155, 466, 233, 700, 350, 175, 526, 263, 790, 395, 1186, 593, 1780, 890, 445, 1336, 668, 334, 167, 502, 251, 754, 377, 1132, 566, 283, 850, 425, 1276, 638, 319, 958, 479, 1438, 719, 2158, 1079, 3238, 1619, 4858, 2429, 7288, 3644, 1822, 911, 2734, 1367, 4102, 2051, 6154, 3077, 9232, 4616, 2308, 1154, 577, 1732, 866, 433, 1300, 650, 325, 976, 488, 244, 122, 61, 184, 92, 46, 23, 70, 35, 106, 53, 160, 80, 40, 20, 10, 5, 16, 8, 4, 2, 1], largest value: "9232", step budget: "1000"}
    then: sequence computed
    because: a budget of spaces counts as left out, so it is 1000. The sequence takes 111 steps
    from: [Q4.3]
  case.save_fails:
    title: The log refuses the entry
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7"}
    answers: {the result log: not saved}
    learns: {start: "7", sequence: [7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1], largest value: "52", step budget: "1000"}
    shows: "Result not saved."
    then: sequence computed
    because: the player still sees the sequence when nobody could save it
    from: [Q6.3]
  case.save_unknown:
    title: The log gives no answer
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7"}
    answers: {the result log: nobody can tell}
    learns: {start: "7", sequence: [7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1], largest value: "52", step budget: "1000"}
    shows: "We can't tell whether the result was saved."
    then: sequence computed
    because: the entry may be there, so the player reads that nobody can tell
    from: [Q6.3]
  case.budget_reached:
    title: The step budget runs out
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "27", step budget: "50"}
    learns: {start: "27", sequence: [27, 82, 41, 124, 62, 31, 94, 47, 142, 71, 214, 107, 322, 161, 484, 242, 121, 364, 182, 91, 274, 137, 412, 206, 103, 310, 155, 466, 233, 700, 350, 175, 526, 263, 790, 395, 1186, 593, 1780, 890, 445, 1336, 668, 334, 167, 502, 251, 754, 377, 1132, 566], largest value: "1780", step budget: "50"}
    shows: "The step budget of 50 was reached."
    then: stopped by the step budget
    because: 50 steps bring 27 to 566, and the log takes only results that reach 1
    from: [Q10.3, Q4.4]
  case.too_large_first_step:
    title: The first step grows too large
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "9007199254740991"}
    learns: {start: "9007199254740991", sequence: [9007199254740991], largest value: "9007199254740991", step budget: "1000"}
    shows: "Number too large to continue."
    then: "stopped, number too large"
    because: three times the start is more than the largest number allowed
    from: [Q4.4]
  case.too_large_start:
    title: The start is too large
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "100000000000000000000"}
    learns: {sequence: [], step budget: "1000"}
    shows: "Number too large to continue."
    then: "stopped, number too large"
    because: no number that is too large joins the sequence, so it stays empty
    from: [Q4.4]
  case.zero:
    title: A start of 0
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "0"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: 0 is no positive integer
    from: [Q10.2, Q4.3]
  case.negative:
    title: A start below 0
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "-3"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.fraction:
    title: A start that is no whole number
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7.5"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.letters:
    title: A start of letters
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "abc"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.empty_start:
    title: No start
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: ""}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: the player must give a start
    from: [Q4.3]
  case.leading_zero:
    title: A start with zeros before it
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "007"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: a positive integer begins with 1 to 9
    from: [Q4.3]
  case.plus_sign:
    title: A start with a plus sign
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "+7"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.comma:
    title: A start with a comma
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7,000"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.exponent:
    title: A start in short form
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "1e3"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: only digits count
    from: [Q4.3]
  case.budget_zero:
    title: A budget of 0
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7", step budget: "0"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: a budget is a positive integer too
    from: [Q4.3]
  case.budget_negative:
    title: A budget below 0
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7", step budget: "-5"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: a budget is a positive integer too
    from: [Q4.3]
  case.budget_fraction:
    title: A budget that is no whole number
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7", step budget: "7.5"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: a budget is a positive integer too
    from: [Q4.3]
  case.budget_letters:
    title: A budget of letters
    caller: Liam Adams
    as: the collatz user
    start: empty log
    request: {start: "7", step budget: "abc"}
    shows: "Enter a positive integer."
    refused by: Positive integer
    because: a budget is a positive integer too
    from: [Q4.3]
  case.stranger:
    title: A person without the role
    caller: Gomer Adams
    start: empty log
    request: {start: "7"}
    shows: "Not authorized."
    refused by: no grant
    because: only a collatz user plays
    from: [Q10.4, Q4.3]
  case.no_name:
    title: Somebody who did not sign in
    caller: nobody
    start: empty log
    request: {start: "7"}
    shows: "Not authorized."
    refused by: no grant
    because: nobody knows who asks
    from: [Q3.2, Q4.3]
  case.stranger_first:
    title: A person without the role, with a wrong start
    caller: Gomer Adams
    start: empty log
    request: {start: "0", step budget: "0"}
    shows: "Not authorized."
    refused by: no grant
    because: whoever may not play learns nothing about their entries
    from: [Q4.3]
  case.role_never_held:
    title: A person who acts in a role that they never had
    caller: Gomer Adams
    as: the collatz user
    holds the role: never
    start: empty log
    request: {start: "7"}
    refused by: no grant
    because: the owner assigns the role
    from: [Q3.1]
  case.role_taken_back:
    title: A person whose role the owner took back
    caller: Liam Adams
    as: the collatz user
    holds the role: no longer
    start: empty log
    request: {start: "7"}
    refused by: no grant
    because: the owner revokes the role
    from: [Q3.1]
```
