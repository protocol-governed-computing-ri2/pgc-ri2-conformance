# CR_0 · Give address

## Non-authoritative

> web_mail_client learns the address only to send a pending notice.
>
> ## Problem statement · Give address
>
> The [parent](CR_0_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> 1. `Q4.30` **Give the address.** web_mail_client asks for the address under that reference.
>    web_contacts finds the contact the reference names, and gives its current email only while the
>    contact awaits its notice. web_mail_client keeps the address nowhere.
>
> | Value | Current setting |
> | --- | --- |
> | `Q4.43` The address service's wait | 30 seconds |
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> `Q6.27` web_contacts gives the address only to web_mail_client's run that sends the notice. No trail
> entry, reply, event or evidence record holds it.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> | What | Its name |
> | --- | --- |
> | `Q8.27` Workflow | `DBWF_GIVE_ADDRESS` |
> | `Q8.33` Event | "address given" |
> | `Q8.35` Service | `address`, which web_contacts serves |
> | `Q8.41` Public name | `contacts.give_address` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.42` Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email |
> | `Q10.43` Bachi Peachy registered | web_mail_client asks for her address | Refused, notice not pending |
> | `Q10.44` Bachi Peachy registered, awaiting notice | The administrator asks for her address | Refused: "Not authorized." |
> | `Q10.51` Bachi Peachy forgotten while her notice waits | web_mail_client asks for her address | Refused, notice not pending |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · web_mail_client asks for the address under web_contacts' reference. web_contacts finds the contact the reference names, and gives its current email only while the contact awaits its notice. web_mail_client keeps the address nowhere.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact web_mail_client names by web_contacts' reference | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not web_mail_client | “Not authorized.” |

### What happens after the checks pass

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.given` | Address given | The current email, to the sending run alone | Nothing. `event.address_given` is announced |
| `end.not_pending` | Refused, notice not pending | Refused | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.pending_notice` | Bachi Peachy registered, awaiting notice | web_mail_client asks for her address | Her current email |
| `case.notice_settled` | Bachi Peachy registered and completed as in `complete_registration/case.notice_sent` | web_mail_client asks for her address | `end.not_pending` |
| `case.administrator_may_not_ask` | Bachi Peachy registered, awaiting notice | The administrator asks for her address | `rule.permission` |
| `case.forgotten_person` | Bachi Peachy forgotten as in `forget_contact/case.notice_waits` while her notice waited | web_mail_client asks for her address | `end.not_pending` |
