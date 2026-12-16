# Rules

> Drawn by `draw_diagrams.py` from the package's blocks. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| RU-1, The first name and the current email are required | transition | register contact | first_name.matches('[^ ]') && current_email.matches('[^ ]') | Please enter your first name and current email. | — |
| RU-2, The names are valid | transition | register contact | size(first_name) <= 100 && size(middle_name) <= 100 && size(last_name) <= 100 && !first_name.matches('[<>@]') && !middle_name.matches('[<>@]') && !last_name.matches('[<>@]') | Please check your name. | — |
| RU-3, The current email is valid | transition | register contact | current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') | Please check your current email. | — |
| RU-4, The web wallet choice is Yes or No | transition | register contact | web_wallet == 'Yes' \|\| web_wallet == 'No' | Please check your web wallet choice. | — |
| RU-5, The new current email is valid | transition | change contact email | current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') | Please check your current email. | — |
| RU-6, No two contacts share an email address | record | — | a new email address matches no contact's registration email and no contact's current email, ignoring letter case and the spaces at either end | This email address is already registered. | the contact's registration email and current email, each unique within the service (RC-1); the record state workflows refuse a second contact with either |
