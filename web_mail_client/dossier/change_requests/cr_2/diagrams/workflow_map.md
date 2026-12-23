# Workflow map

> Drawn by `draw_diagrams.py` from the package's elements. Do not edit: `check_cr.py` draws it again and compares.

Who starts each workflow, what it announces, and who hears it.

```mermaid
flowchart LR
    workflow_list_inbox["list inbox"]
    actor_mailbox_owner(["mailbox owner"]) -->|"list inbox"| workflow_list_inbox
    workflow_list_inbox --> event_inbox_listed>"inbox listed"]
    event_inbox_listed -.-> event_inbox_listed_none["no listener yet"]
    workflow_open_message["open message"]
    actor_mailbox_owner(["mailbox owner"]) -->|"open message"| workflow_open_message
    workflow_open_message --> event_message_opened>"message opened"]
    event_message_opened -.-> event_message_opened_none["no listener yet"]
    workflow_mark_message["mark message"]
    actor_mailbox_owner(["mailbox owner"]) -->|"mark message"| workflow_mark_message
    workflow_mark_message --> event_message_marked>"message marked"]
    event_message_marked -.-> event_message_marked_none["no listener yet"]
    workflow_send_message["send message"]
    actor_mailbox_owner(["mailbox owner"]) -->|"send message"| workflow_send_message
    workflow_send_message --> event_message_sent>"message sent"]
    event_message_sent -.-> event_message_sent_none["no listener yet"]
    workflow_send_notice["send notice"]
    actor_web_contacts(["web_contacts"]) -->|"send notice"| workflow_send_notice
    workflow_send_notice --> event_notice_sent>"notice sent"]
    event_notice_sent -.-> event_notice_sent_none["no listener yet"]
```

| Workflow | Trigger | Announces | Heard by |
| --- | --- | --- | --- |
| list inbox (workflow.list_inbox) | intent: list inbox | inbox listed (event.inbox_listed) | nobody yet |
| open message (workflow.open_message) | intent: open message | message opened (event.message_opened) | nobody yet |
| mark message (workflow.mark_message) | intent: mark message | message marked (event.message_marked) | nobody yet |
| send message (workflow.send_message) | intent: send message | message sent (event.message_sent) | nobody yet |
| send notice (workflow.send_notice) | intent: send notice | notice sent (event.notice_sent) | nobody yet |
