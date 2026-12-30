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

### What the caller does

1. `input.start` · The player signs in as the parent describes, chooses **Compute sequence** on the local web page, fills in the entries below and submits. The sign-in identifies the caller, separately from the two entries. Each press of Compute starts a fresh request.
2. `input.retry` · Show the outcome and its feedback on the page. The player can change the entries and try again.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `start` | Start | Text | Yes | `rule.valid_start` | `rule.valid_start` |
| `step_budget` | Step budget | Text | No | Use 1000 | Use 1000 |

### Refusals, checked in row order

1. `input.positive_integer` · For the two entries only, ignore ordinary spaces at either end. Empty text after this is blank. A positive integer here uses just digits `0` through `9` and starts with `1` through `9`. The player may set any positive step budget, with no upper limit.

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The parent denies the caller permission | “Not authorized.” |
| `rule.valid_start` | Start is missing, blank or not a positive integer | “Enter a positive integer.” |
| `rule.valid_budget` | A supplied, nonblank step budget is not a positive integer | “Enter a positive integer.” |

### What happens after the checks pass

1. `step.limit` · Use only the two entries with the default applied. The largest allowed **sequence value** is 9007199254740991. If the start exceeds it, stop as Too large before putting anything in the list.
2. `step.first` · Put the start in the list at step 0. It costs no step. At each point use the first matching row below, including just after the last allowed step.
3. `step.next` · For `branch.even` and `branch.odd`, if the proposed number exceeds the limit, stop as `end.too_large`. Never round, wrap or include an out-of-range number. Otherwise append the new number, count one step and return to `branch.complete`. Tripling and adding 1 together count as one step.
4. `step.graph` · Each of the four ends below is accepted. For a graph, plot the list in order, step number horizontally and value vertically. Join consecutive points and mark and label the largest value. A one-number list shows one marked point.
5. `step.save` · Apply the parent's log and event rules. If saving the result fails, keep the same outcome and display the extra note “Result not saved.” If nobody can tell whether the result was saved, keep the same outcome and display the extra note “We can't tell whether the result was saved.”

| Name | When | What to do |
| --- | --- | --- |
| `branch.complete` | The current number is 1 | Finish as `end.complete` |
| `branch.loop` | The current number has appeared earlier in this run | Stop as `end.loop` |
| `branch.budget` | The number of steps taken equals the budget | Stop as `end.budget` |
| `branch.even` | The current number is even | Halve it |
| `branch.odd` | The current number is odd | Triple it and add 1 |

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.complete` | Sequence computed | The full sequence and its graph | The result log gains the result. `event.sequence_computed` is announced |
| `end.budget` | Stopped by the step budget | “The step budget of {budget} was reached.” Substitute the budget used. Show the last number and the graph so far | Nothing |
| `end.loop` | Stopped by a loop | “Loop detected.” | Nothing |
| `end.too_large` | Stopped, number too large | “Number too large to continue.” Show the last number only if the list has one | Nothing |

### Test cases

1. `testing.defaults` · Start each case independently with empty logs and a fresh request unless the case says otherwise. Use the permitted caller unless a name is supplied. A dash omits an entry. Read inputs as text. In quoted inputs, use exactly what is between the quotes, including spaces. `""` is empty text.
2. `testing.notation` · Check the named outcome, feedback, graph where required, both logs and event against the rules. A rule name expects refusal by that rule with its exact message. Saving works unless specified.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.seven` | – | Start 7, step budget – | Complete in 16 steps. Save budget 1000. Mark 52 at step 5. Show and save `7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1` |
| `case.zero` | – | Start 0, step budget – | `rule.valid_start` |
| `case.budget_reached` | – | Start 27, step budget 50 | Budget. Last 566. Plot 51 points and mark 1780 at step 38 |
| `case.one` | – | Start 1, step budget – | Complete in zero steps. Show and save `1`. Mark 1 |
| `case.negative` | – | Start `-3`, step budget – | `rule.valid_start` |
| `case.fraction` | – | Start `7.5`, step budget – | `rule.valid_start` |
| `case.letters` | – | Start `abc`, step budget – | `rule.valid_start` |
| `case.empty_start` | – | Start `""`, step budget – | `rule.valid_start` |
| `case.loop` | For this test only, force the first step to return the start again | Start 7, step budget – | Loop |
| `case.budget_zero` | – | Start 7, step budget 0 | `rule.valid_budget` |
| `case.budget_negative` | – | Start 7, step budget `-5` | `rule.valid_budget` |
| `case.budget_fraction` | – | Start 7, step budget `7.5` | `rule.valid_budget` |
| `case.budget_letters` | – | Start 7, step budget `abc` | `rule.valid_budget` |
| `case.spaces_around` | – | Start `" 7 "`, step budget – | Complete as in `case.seven`. Save start 7 |
| `case.leading_zero` | – | Start `007`, step budget – | `rule.valid_start` |
| `case.plus_sign` | – | Start `+7`, step budget – | `rule.valid_start` |
| `case.comma` | – | Start `7,000`, step budget – | `rule.valid_start` |
| `case.exponent` | – | Start `1e3`, step budget – | `rule.valid_start` |
| `case.too_large_first_step` | – | Start 9007199254740991, step budget – | Too large on the first step. Last 9007199254740991 |
| `case.too_large_start` | – | Start 100000000000000000000, step budget – | Too large before the first step. No last number |
| `case.stranger` | – | Caller name `someone else`, start 7, step budget – | `rule.permission` |
| `case.no_name` | – | Caller name `""`, start 7, step budget – | `rule.permission` |
| `case.wrong_case` | – | Caller name `Collatz User`, start 7, step budget – | `rule.permission` |
| `case.spaces_in_name` | – | Caller name `" collatz user "`, start 7, step budget – | `rule.permission` |
| `case.last_allowed_step` | – | Start 2, step budget `" 1 "` | Complete on the last allowed step. Show and save `2, 1`. Mark 2 |
| `case.blank_budget` | – | Start 27, step budget `"   "` | Complete in 111 steps. Mark 9232 at step 77. Save budget 1000 |
| `case.save_fails` | Force the result log append to fail | Start 7, step budget – | Complete with `case.seven`'s display plus the save failure note. One event, no saved result |
| `case.save_unknown` | Force the result log to take the entry and give no answer | Start 7, step budget – | Complete with `case.seven`'s display plus the note that nobody can tell. One event |
| `case.runs_twice` | Run `case.seven` first | Start 7, step budget – | Complete again. Two identical results, two trail entries and two events in total |
| `case.stranger_first` | Use caller `someone else` | Start 0, step budget 0 | `rule.permission` |
| `case.start_before_budget` | – | Start 0, step budget 0 | `rule.valid_start` |
| `case.same_identity` | Run `case.seven` with identity A, then reuse A | Start 7, step budget 1000 | Repeat `case.seven`'s outcome and its plain values, without the sequence. One result, one trail entry and one event in total |
| `case.identity_reused` | Run `case.seven` with identity A, then reuse A | Start 7, step budget 5 | The parent's identity refusal. One result, one trail entry and one event in total |
