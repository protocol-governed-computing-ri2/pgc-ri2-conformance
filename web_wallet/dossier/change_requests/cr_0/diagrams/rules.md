# Rules

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| RU-1, One enrollment for each reference | record | — | a new enrollment's reference matches no enrollment's reference, exactly | This person is already enrolled. | the enrollment's identity is its contact reference (RC-2); the record state workflows refuse a second enrollment with it |
