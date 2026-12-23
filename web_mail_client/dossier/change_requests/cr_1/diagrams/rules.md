# Rules

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

| Rule | Kind | Applies to | Holds | Refuses with | Enforced by |
| --- | --- | --- | --- | --- | --- |
| list_inbox/rule.valid_page, The page is left out, or a whole number from 1 | transition | list inbox | page.matches('^ *$') \|\| page.matches('^ *[1-9][0-9]* *$') | No such page. | — |
| open_message/rule.valid_message_id, The message id is a whole number from 1 | transition | open message | message.matches('^[1-9][0-9]*$') | No such message. | — |
| mark_message/rule.valid_message_id, The message id to mark is a whole number from 1 | transition | mark message | message.matches('^[1-9][0-9]*$') | No such message. | — |
| mark_message/rule.valid_mark, The mark is one of the four the mailbox keeps | transition | mark message | mark == 'read' \|\| mark == 'unread' \|\| mark == 'flagged' \|\| mark == 'unflagged' | Choose read, unread, flagged or unflagged. | — |
| send_message/rule.has_address, The message goes to at least one email address | transition | send message | to.matches('^ *[^@ ,]+@[^@ ,]+') | Enter at least one email address. | — |
