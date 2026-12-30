# CR_1 · Add note

## Non-authoritative

> The administrator keeps a line of text.
>
> 1. `Q4.1` The contacts administrator gives the note's text. Nobody else may add one.
> 2. `Q4.2` They see “The note is kept.”

## Authoritative

### Rules

```yaml
workflow: Add note
why: The administrator keeps a line of text, which belongs to no contact.

# The contacts administrator may add a note for anyone.
Who may · contacts administrator:
  category: Grant
  may:
    who: the contacts administrator
    workflow: add a note
    for: anyone
  because: only the administrator keeps notes
  from: [Q4.1]

They give:
  text: {is: text, if left out: we refuse, means: the words the note holds}

# The text must be given.
We check · text:
  category: Guard
  must be:
    entry: text
    value: given
  otherwise: "Please enter the note."
  from: [Q4.1]

# A new note is saved, at "kept", with the text.
# "note added" is announced, with the note.
Then, all or nothing:
  category: Action
  saved:
    record: note
    stage: kept
    fields: [text]
  announced:
    event: note added
    fields: [note]
  from: [Q4.1]

# They see "The note is kept."
They see:
  category: Response
  says:
    words: "The note is kept."
  from: [Q4.2]

# ---- Shared rules that also apply ----
```

### Test cases

```yaml
cases:
  case.administrator_adds:
    title: The administrator keeps a note
    caller: Bhash Ganti
    as: the contacts administrator
    start: no contacts
    request: {text: Call back on Monday.}
    then: note added
    keeps: {stage: kept, text: Call back on Monday.}
    because: the administrator keeps notes
    from: [Q4.1]
  case.person_may_not:
    title: A person may not add a note
    caller: Bachi Peachy
    start: no contacts
    request: {text: Hello.}
    refused by: no grant
    because: only the administrator keeps notes
    from: [Q4.1]
```
