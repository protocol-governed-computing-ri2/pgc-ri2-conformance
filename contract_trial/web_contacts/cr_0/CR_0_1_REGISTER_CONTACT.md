# CR_0.1 Contract · Register contact

**Status:** trial draft, not approved. Parent: `CR_0_CONTRACT_WEB_CONTACTS.md`. Numbered lines and table
rows are binding. Everything else explains.

**Workflow Happy Path:** a new person registers their name and email, and becomes a contact.

**Genesis.** This is the first workflow in the domain. It neither depends on nor modifies any other
workflow.

## End User Interactions

1. A person chooses "register a new contact" on a web page and fills in the form below.
2. On submittal, the rules below are checked.
3. If every rule passes, the contact is registered, at the stage registered, with a new contact id. Every
   field the form does not fill is left empty.
4. The system displays a single message as feedback, and gives the person their contact id.

| The person enters | Required? | If unfilled |
| --- | --- | --- |
| First name | Yes | Refused |
| Middle name | No | Left empty |
| Last name | No | Left empty |
| Current email | Yes | Refused |
| Web wallet, a choice of Yes or No | No | No |

| Feedback if registered with | Message displayed |
| --- | --- |
| No wallet | "Thank you for registering." |
| A wallet | "Thank you for registering. We will send another email after a wallet is set up." |

## 4 · Rules

| # | Submittal refused if | They see |
| --- | --- | --- |
| 1 | The parent does not let them start this workflow | "Registration is not available." |
| 2 | The first name or the current email is missing. Only spaces counts as missing | "Please enter your first name and current email." |
| 3 | Any name is longer than 100 characters, or holds `<`, `>` or `@` | "Please check your name - too long or invalid characters." |
| 4 | The prepared current email is not valid | "Please check your current email." |
| 5 | The prepared current email is taken | "This email address is already registered. Please log in." |

Names may use any other letter, digit or mark. "Mary Ann", "O'Brien", "José" and "李" are all fine. A
name is kept exactly as typed, spaces included.

## 5 · Test run cases

1. Each case starts with no contacts, unless its "First" column names a case to run before it.
2. The caller is a Person, unless the "Who" column says otherwise.
3. A dash means the field is left out. A value in code font keeps its spaces exactly.

**The stories that matter** (these are from today's CR_0 for validation)

| # | Story | First | First name | Middle | Last | Current email | Wallet | What happens |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Bachi Peachy wants a wallet | – | Bachi | – | Peachy | fakepeachy@gmail.com | Yes | Registered, with the wallet message |
| 2 | Gomer skips the wallet question | – | Gomer | – | Adams | gomer.adams@omnibachi.org | – | Registered with no wallet, and the short message |
| 3 | Bachi uses only one name | – | Bachi | – | – | centristuprising@gmail.com | Yes | Registered. A last name is optional |
| 4 | Bachi Peachy forgets and registers again | 1 | Bachi | – | – | `` FakePeachy@Gmail.com `` | – | Refused by rule 5. Capitals and spaces do not make a new address |
| 5 | Bachi Peachy types the same address on a fresh start | – | Bachi | – | Peachy | `` FakePeachy@Gmail.com `` | Yes | Registered, and both emails are stored as fakepeachy@gmail.com |

**The routine cases** (the LLM proposes these from the rules; you confirm each result)

| # | Who | First name | Middle | Last | Current email | Wallet | What happens |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 6 | Person | Liam | – | Adams | liam.adams@omnibachi.org | No | Registered, with the short message |
| 7 | Nobody we can name | Liam | – | Adams | liam.adams@omnibachi.org | No | Refused by rule 1 |
| 8 | Administrator | Liam | – | Adams | liam.adams@omnibachi.org | No | Refused by rule 1 · *new* |
| 9 | Person | three spaces | – | – | isha.adams@omnibachi.org | – | Refused by rule 2 |
| 10 | Person | Isha | – | Adams | – | – | Refused by rule 2 · *new* |
| 11 | Person | `L<iam>` | – | Adams | liam.adams@omnibachi.org | – | Refused by rule 3 |
| 12 | Person | 101 letters | – | – | liam.adams@omnibachi.org | – | Refused by rule 3 · *new* |
| 13 | Person | Isha | – | Adams | isha.adams@omnibachi | – | Refused by rule 4 |

Cases marked *new* are not in today's CR_0. The rules imply them, and nothing tests them yet.

## Open questions

None.
