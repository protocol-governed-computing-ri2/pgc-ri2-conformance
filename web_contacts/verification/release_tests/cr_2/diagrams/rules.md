# Rules

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| register_contact/rule.required_entries, The first name and the current email are required | transition | register contact | first_name.matches('[^ ]') && current_email.matches('[^ ]') | Please enter your first name and current email. | — |
| register_contact/rule.valid_names, The names are valid | transition | register contact | size(first_name) <= 100 && size(middle_name) <= 100 && size(last_name) <= 100 && !first_name.matches('[<>@]') && !middle_name.matches('[<>@]') && !last_name.matches('[<>@]') | Please check your name. | — |
| register_contact/rule.valid_email, The current email is valid | transition | register contact | current_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') && !blank_inside(current_email) | Please check your current email. | — |
| change_contact_email/rule.valid_email, The new email address is valid | transition | change contact email | waiting_email.matches('^ *[^@ ]+@[^@ ]+[.][^@ ]+ *$') && !blank_inside(waiting_email) | Please check your current email. | — |
| rule.unique_email, No two contacts share an email address | record | — | a new email address matches no contact's registration email and no contact's current email, ignoring letter case and the spaces at either end | This email address is already registered. | the contact's registration email and current email, each unique within the service (record.contact); the record state operations refuse a second contact with either |
