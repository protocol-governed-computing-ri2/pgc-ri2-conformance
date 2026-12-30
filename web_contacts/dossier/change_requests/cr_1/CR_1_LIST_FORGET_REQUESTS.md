# CR_1 · List forget requests

## Non-authoritative

> The administrator sees which members still owe an answer.
>
> ## Problem statement · List forget requests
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
> None of its own.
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
> | `Q10.25` Bachi Peachy forgotten | The administrator lists the forget requests | Forget requests listed |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The contacts administrator lists the forget requests that wait. They may name a member.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `member` | Member | web_wallet or web_shop | No | List every member's | List every member's |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | The caller is not the contacts administrator | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · web_contacts shows at most 100 requests at asked or overdue, in the order it asked. Each shows its contact id, its member and its stage. It announces `event.forget_requests_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Forget requests listed | The requests that wait | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_lists` | Bachi Peachy forgotten as in `forget_contact/case.person_forgets` | The administrator lists the requests | `end.listed` |
| `case.person_may_not_list` | Bachi Peachy forgotten as in `forget_contact/case.person_forgets` | Bachi Peachy lists the requests | `rule.permission` |
