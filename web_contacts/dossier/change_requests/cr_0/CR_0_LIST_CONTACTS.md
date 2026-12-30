# CR_0 · List contacts

## Non-authoritative

> The administrator sees who is registered, and finds the contact to view or forget.
>
> ## Problem statement · List contacts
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
> | Operation | Who | What happens | Refused when, and what the caller is told |
> | --- | --- | --- | --- |
> | `Q4.20` List | The administrator | The service shows the contacts at the stage the administrator gives, or every contact when they give none: at most 100, in the order they registered, each with the fields a view shows. It announces "contacts listed" | See Q4.24 |
>
> 1. `Q4.38` **List** shows contacts at every stage but deleted.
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
> | What | Its name |
> | --- | --- |
> | `Q8.3` Workflow | `DBWF_LIST_CONTACTS` |
> | `Q8.9` Event | "contacts listed" |
> | `Q8.18` Public name | `contacts.list` |
>
> ### Q10 · Can you give examples?
>
> | Given | Request, with values | What happens |
> | --- | --- | --- |
> | `Q10.15` Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | Both contacts |
> | `Q10.16` Bachi Peachy registered | Bachi Peachy lists contacts | Refused: "Not authorized." |
>
> ### Q11 · Would you like to add any other information about this problem?
>
> None of its own.

## Authoritative

### What the caller does

1. `input.start` · The administrator may give a stage to list. Without one, the list holds every contact.
2. `step.every_stage` · List shows contacts at every stage but deleted.

| Field | Label | Kind | Required | If missing | If blank |
| --- | --- | --- | --- | --- | --- |
| `stage` | Stage | Text | No | List every contact | List every contact |

### Refusals, checked in row order

| Name | Refuse if | Exact message |
| --- | --- | --- |
| `rule.permission` | Anyone but the contacts administrator asks | “Not authorized.” |

### What happens after the checks pass

1. `step.list` · The service shows the contacts at the stage given, or every contact when none is given: at most 100, in the order they registered, each with the fields a view shows. It announces `event.contacts_listed`.

| Name | Outcome | What the caller sees | What changes |
| --- | --- | --- | --- |
| `end.listed` | Contacts listed | The contacts, each with the fields a view shows | Nothing |

### Test cases

1. `testing.defaults` · Each case starts independently from the contacts its setup registers.
2. `testing.notation` · A rule name expects that refusal and its exact message. A refusal changes nothing.

| Name | Setup or earlier requests | Entries | Expected result and visible effects |
| --- | --- | --- | --- |
| `case.administrator_lists` | Bachi Peachy and Gomer registered | Bhash, as the administrator, lists contacts | `end.listed`, with both contacts |
| `case.person_may_not_list` | Bachi Peachy registered | Bachi Peachy lists contacts | `rule.permission` |
