# CR_0 · Compute sequence

## Non-authoritative

> The player picks a start and watches its sequence fall to 1.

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
