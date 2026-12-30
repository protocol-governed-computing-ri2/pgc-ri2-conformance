# CR_1 · Ask web_wallet to forget

## Non-authoritative

> web_wallet keeps a record under web_contacts' reference for the person, so it must forget them too.
>
> ## Problem statement · Ask web_wallet to forget
>
> The [parent](CR_1_PARENT_WEB_CONTACTS.md) answers what concerns the domain or several workflows.
>
> ---
>
> ### Q3 · Who takes part?
>
> None of its own.
>
> ### Q4 · How does the interaction start and end?
>
> `Q4.29` **A late enrollment.** web_wallet may report an enrollment after web_contacts forgot the
> person, because the two requests travel apart. web_contacts then asks web_wallet to forget the
> person again.
>
> ### Q5 · When are two the same?
>
> None of its own.
>
> ### Q6 · What does the service keep, and what must stay private?
>
> None of its own.
>
> ### Q7 · Who should hear about it, and what comes next?
>
> None of its own.
>
> ### Q8 · What does the business call this workflow, the request, what happened, and the people?
>
> None of its own.
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.26` Bachi Peachy forgotten | The administrator asks web_wallet again | web_wallet asked |
> | `Q10.27` Bachi Peachy registered | The administrator asks web_wallet to forget her | Refused: "No forgotten contact has this id." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · web_contacts asks web_wallet when it hears `event.contact_forgotten`. It asks again when web_wallet replies "user enrolled" about a contact that is already forgotten, as `policy.late_enrollment` says. The contacts administrator may also ask by hand, with the contact id the list shows.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `contact` | Contact | The contact id of a forgotten contact | Yes | Refused | Refused |
| `member` | Member | web_wallet | No | web_wallet | web_wallet |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator asks by hand | “Not authorized.” |
| `rule.only_web_wallet` | The member is not web_wallet | “This operation asks only web_wallet.” |

### What happens after the checks pass

1. `step.find_contact` · web_contacts finds the forgotten contact, and asks nothing when no forgotten contact has the id.
2. `step.ask` · web_contacts records a forget request at asked, and asks web_wallet to forget the person in the same commit. The request to web_wallet holds only web_wallet's own reference for the person. It announces `event.web_wallet_asked`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.asked` | web_wallet asked | “web_wallet is asked to forget this person.” | A new forget request at asked, and a request to web_wallet |
| `end.not_forgotten` | Refused, not forgotten | “No forgotten contact has this id.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.asks_again` | Bachi Peachy forgotten as in `forget_contact/case.person_forgets` | The administrator asks web_wallet again | `end.asked` |
| `case.still_registered` | Bachi Peachy registered as in `complete_registration/case.notice_sent` | The administrator asks web_wallet to forget her | `end.not_forgotten` |
| `case.other_member` | Bachi Peachy forgotten as in `forget_contact/case.person_forgets` | The administrator names web_shop as the member | `rule.only_web_wallet` |
| `case.person_may_not_ask` | Bachi Peachy forgotten as in `forget_contact/case.person_forgets` | Bachi Peachy asks web_wallet herself | `rule.permission` |
