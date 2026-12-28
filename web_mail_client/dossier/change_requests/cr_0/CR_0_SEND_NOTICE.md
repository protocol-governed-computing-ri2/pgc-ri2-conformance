# CR_0 · Send notice

## Non-authoritative

> web_contacts thanks each person it registers, through the owner's mailbox.

## Authoritative

### What the caller does

1. `input.start` · web_contacts asks web_mail_client for a notice about a person. The request holds one field, the reference: web_contacts' own reference for the person.
2. `input.wallet_notice` · web_contacts asks for a wallet notice the same way, through the service `wallet notice`. The run takes the subject and text of `setting.wallet_notice_subject` and `setting.wallet_notice_text` in place of the notice's.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `reference` | Reference | web_contacts' own reference for the person | Yes | – | – |
| `subject` | Subject | The notice's subject | No | `setting.notice_subject` | `setting.notice_subject` |
| `text` | Text | The notice's plain text | No | `setting.notice_text` | `setting.notice_text` |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_contacts. The service reaches neither web_contacts nor the mailbox | “Not authorized.” |

### What happens after the checks pass

1. `step.ask_address` · web_mail_client asks web_contacts for the person's address at once, under the same reference, and waits as long as web_contacts' address service allows.
2. `step.send` · When web_contacts gives the address, the mailbox sends the notice to it, with the subject and text of `setting.notice_subject` and `setting.notice_text`. An uncertain notice is never sent again.
3. `step.reply` · web_mail_client's reply to web_contacts gives the outcome and nothing else.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.notice_sent` | Notice sent | The reply says notice sent | The sent folder gains the notice. `event.notice_sent` is announced |
| `end.not_sent` | Notice not sent | “The notice was not sent.” | Nothing |
| `end.uncertain` | Notice uncertain | “The mail server's answer does not say whether it took the notice.” The mail server took the request and its acknowledgement was lost | Unknown |
| `end.no_address` | No address | “web_contacts gave no address, so no notice went out.” web_contacts refuses, or gives no answer in time | Nothing |

### Test cases

1. `testing.defaults` · Each case starts with an empty inbox, and web_contacts asks unless the case names another caller.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.no_address` | web_contacts gives no address | Reference `9e1c47b2` | `end.no_address`: nothing is sent |
| `case.only_web_contacts` | An empty inbox | Name `mailbox owner`, reference `9e1c47b2` | `rule.permission` |
| `case.address_given` | web_contacts gives `bachi.peachy@omnibachi.org` for `9e1c47b2`. This case runs in the `web` federation | Reference `9e1c47b2` | `end.notice_sent`: the reply says notice sent, and holds no address |
