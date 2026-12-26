# Run cases

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Case | Given | Request | Then | Shows | Runs |
| --- | --- | --- | --- | --- | --- |
| compute_sequence/case.save_fails, Contract case 27 | Force the result log append to fail | start: 7 | sequence computed | — | package only |
| compute_sequence/case.save_unknown, Nobody can tell whether the result was saved | Force the result log to take the entry and give no answer | start: 7 | sequence computed | — | package only |
| compute_sequence/case.runs_twice, Contract case 28 | Run case 1 first | start: 7 | sequence computed | — | package only |
| compute_sequence/case.same_identity, Contract case 31 | Run case 1 with identity A, then reuse A | start: 7, step budget: 1000 | sequence computed | — | package only |
| compute_sequence/case.identity_reused, Contract case 32 | Run case 1 with identity A, then reuse A | start: 7, step budget: 5 | refused | — | package only |
| compute_sequence/case.seven, Contract case 1 |  | start: 7 | sequence computed | — | in RI-2 |
| compute_sequence/case.zero, Contract case 2 |  | start: 0 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.budget_reached, Contract case 3 |  | start: 27, step budget: 50 | stopped by the step budget | — | in RI-2 |
| compute_sequence/case.one, Contract case 4 |  | start: 1 | sequence computed | — | in RI-2 |
| compute_sequence/case.negative, Contract case 5 |  | start: -3 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.fraction, Contract case 6 |  | start: 7.5 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.letters, Contract case 7 |  | start: abc | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.empty_start, Contract case 8 |  | start:  | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.loop, Contract case 9 | the first step returns to the start | start: 7 | stopped by a loop | — | in RI-2 |
| compute_sequence/case.budget_zero, Contract case 10 |  | start: 7, step budget: 0 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.budget_negative, Contract case 11 |  | start: 7, step budget: -5 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.budget_fraction, Contract case 12 |  | start: 7, step budget: 7.5 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.budget_letters, Contract case 13 |  | start: 7, step budget: abc | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.spaces_around, Contract case 14 |  | start:  7  | sequence computed | — | in RI-2 |
| compute_sequence/case.leading_zero, Contract case 15 |  | start: 007 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.plus_sign, Contract case 16 |  | start: +7 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.comma, Contract case 17 |  | start: 7,000 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.exponent, Contract case 18 |  | start: 1e3 | refused | Enter a positive integer. | in RI-2 |
| compute_sequence/case.too_large_first_step, Contract case 19 |  | start: 9007199254740991 | stopped, number too large | — | in RI-2 |
| compute_sequence/case.too_large_start, Contract case 20 |  | start: 100000000000000000000 | stopped, number too large | — | in RI-2 |
| compute_sequence/case.stranger, Contract case 21 |  | start: 7 | refused | Not authorized. | in RI-2 |
| compute_sequence/case.no_name, Contract case 22 |  | start: 7 | refused | Not authorized. | in RI-2 |
| compute_sequence/case.wrong_case, Contract case 23 |  | start: 7 | refused | Not authorized. | in RI-2 |
| compute_sequence/case.spaces_in_name, Contract case 24 |  | start: 7 | refused | Not authorized. | in RI-2 |
| compute_sequence/case.last_allowed_step, Contract case 25 |  | start: 2, step budget:  1  | sequence computed | — | in RI-2 |
| compute_sequence/case.blank_budget, Contract case 26 |  | start: 27, step budget:     | sequence computed | — | in RI-2 |
| compute_sequence/case.stranger_first, Contract case 29 |  | start: 0, step budget: 0 | refused | Not authorized. | in RI-2 |
| compute_sequence/case.start_before_budget, Contract case 30 |  | start: 0, step budget: 0 | refused | Enter a positive integer. | in RI-2 |
