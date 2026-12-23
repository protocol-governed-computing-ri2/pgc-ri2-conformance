# Rules

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| compute_sequence/rule.valid_start, Start | transition | compute sequence | start.matches('^ *[1-9][0-9]* *$') | Enter a positive integer. | — |
| compute_sequence/rule.valid_budget, Step budget | transition | compute sequence | step_budget.matches('^ *$') \|\| step_budget.matches('^ *[1-9][0-9]* *$') | Enter a positive integer. | — |
