# CR_1 · Settle forget request

## Non-authoritative

> A member's answer closes the request, early or late.
>
> ## Problem statement · Settle forget request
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
> | `Q10.28` A forget request at asked | web_wallet replies "settled" | Forget request settled |
> | `Q10.30` A forget request overdue | The administrator settles it | Forget request settled |
> | `Q10.31` A forget request settled | The administrator settles it again | Refused: "This forget request waits for no answer." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · When web_wallet or web_shop replies "settled", web_contacts settles the forget request the reply answers. The contacts administrator may settle one by hand, once the member's owner confirms that the member forgot the person.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `forget_request` | Forget request | The forget request's id | Yes | Refused | Refused |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator settles by hand | “Not authorized.” |

### What happens after the checks pass

1. `step.settle` · web_contacts moves the request from asked or overdue to settled, and announces `event.forget_request_settled`. When no request of the person waits any more, every member has forgotten them.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.settled` | Forget request settled | “The forget request is settled.” | The request moves to settled |
| `end.not_waiting` | Refused, not waiting | “This forget request waits for no answer.” | Nothing |

### Test cases

1. `testing.defaults` · Each case starts from the cast of CR_0, after the earlier cases it names.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.settles` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again` | The administrator settles it | `end.settled` |
| `case.member_settles` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again` | web_wallet replies "settled" | `end.settled` |
| `case.settles_overdue` | The request of `mark_forget_request_overdue/case.marks`, overdue | The administrator settles it | `end.settled` |
| `case.settled_once` | The request of `case.settles`, settled | The administrator settles it again | `end.not_waiting` |
| `case.person_may_not_settle` | A request at asked as in `ask_web_wallet_to_forget/case.asks_again` | Bachi Peachy settles it | `rule.permission` |
