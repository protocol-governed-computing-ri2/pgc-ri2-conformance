# CR_1 Contract · web_mail_client

## Non-authoritative

> CR_1 gives the notice its words. The subject welcomes the person, and the text says that the
> email completes their registration. This change holds only what it changes: the tools compose it
> with CR_0 into the full package.
>
> Diagrams: [workflow map](diagrams/workflow_map.md) · [lifecycles](diagrams/lifecycles.md) · [records](diagrams/records.md) · [rules](diagrams/rules.md) · [run cases](diagrams/run_cases.md). The machine draws them from this change with `draw_diagrams.py`, and `check_cr.py` proves they match it.

## Authoritative

### Purpose and scope

1. `scope.change` · The notice says what its reply does: web_contacts completes the registration once the email goes out. This amends CR_0's `setting.notice_subject` and `setting.notice_text`. The notice service, its request and its reply stay as they were, so a notice that waits when this release takes effect completes under it.
2. `scope.settled` · CR_0's `scope.open` is settled: the platform's door to the mail server keeps only a digest of each send in its intents and receipts log, and never the address (D131). Nothing else waits on a decision.

### What we keep

| Name | Setting | Current value |
| --- | --- | --- |
| `setting.notice_subject` | The notice's subject. The business may change it without changing the rules | Welcome to web_contacts |
| `setting.notice_text` | The notice's text. The business may change it without changing the rules | Thank you for registering with web_contacts. This email confirms your address, and your registration is complete. |
