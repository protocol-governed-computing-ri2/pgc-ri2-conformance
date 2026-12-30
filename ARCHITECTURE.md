# pgc-ri2-conformance architecture

## What it owns

The suite owns one concern: proof that RI-2 behaves as the standard and the design require, shown
on running domains and their data.

| Concern | Owner |
|---|---|
| Each member domain's requirements | The domain's approved change requests, in this repository |
| The people the cases use | `cast/CAST.json` |
| The web federation: its manifest, scenario and planted defects | `web/`, in this repository |
| The eight state operations that change records | The shared platform registry, in `pgc-ri2-platforms` |
| Admitting and sealing a release | Construction, in `pgc-ri2-construction` |
| Running a request | The runtime, in `pgc-ri2-execution` |

## The rules

- **Every domain is specified by approved change requests.** They hold its rules and cases, and a generator
  builds the domain from them. Nobody edits what a machine writes.
- **One old form stays for the tools that read it.** `old_form/` holds web_fun as a contract with a
  translation. The regression runs the checks of a contract, a ledger and a release package on it, in a store of its own.
- **Every case draws its people from the cast.** No case makes up a person. A mistake in a case is
  one a cast member makes while typing.
- **web_contacts is the single source of people.** The other members know a person only by the reference
  web_contacts gives them, and ask it through a service contract.
- **Records change only through the eight state operations** (D104). A member domain
  holds no storage code.
- **web_fun stands alone.** It is a domain of its own, outside the federation, and shows a game that
  works out a sequence and adds the result to a file. The generator writes both components from the rules.
- **The suite is the regression.** `conform.sh` builds every member from what people write, runs
  every case, and reports each count and the four measures: law coverage, defect detection,
  mutation detection and unplanned escapes.
- **A test change request stays out of the domain's history.** The release test copies the domain
  into a scratch folder, adds the test changes from `verification/release_tests/`, and
  builds each as the next release: `with_note` adds a phone field and a note, and `without_note` holds
  only the phone field. It fills the store on release 0, checks readiness, which changes nothing, and activates
  each release at the revision readiness reports. It checks that every record migrated, that the
  note's record type retires, and that a note left in a copy of the store holds the retirement back.
- **The owner approves each change request.** The dossier's manifest records the approval: the
  owner, and the digest of the request's rules. The build refuses a missing
  approval, an approval by anyone else, and a request that changed after its approval.
- **Each guarantee of a state operation has a case.** `STATE_CASES_<DOMAIN>.json` holds them,
  SW-01 onward, and `run-state-cases` runs them. A case that names `proved_by` is proved by the
  named test or planted defect instead. web_contacts holds most of them. web_wallet's look inside its lists:
  whose records a list shows, in which order and how many, and what a filter matches. They also show what a
  request leaves that arrives twice, stops halfway or meets a user forgotten in the meantime. web_shop's let two
  customers order one unit at the same moment, and an order expire while its customer pays.
- **A duty has a report.** web_wallet owes each person it enrolls one wallet of each kind. After the
  federation's story, `tools/rules/duties.py` reads its store and its activity trail, and must find nothing owed.
- **Each member answers to its own authority.** Manifest version 0 composes Contacts R0 and Mail Client
  R0, the mail path. Version 1 composes Contacts R1, Mail Client R0, Wallet R0 and Shop R0, and adds the
  wallet and shop paths. Construction checks the service requests and permissions in both directions
  (F7, F8).
- **The federation states one duty.** Forgetting a person reaches every member that keeps a record about
  them, and each one answers settled. Construction checks that the members can do it (F9, F10).
- **Each federation law has a planted defect.** `web/verification/defects/` holds them, with controls that
  construction must admit. Only an observed refusal at the expected check earns law coverage. The defect names its law.
- **Each transport runs its own cases.** The runners read
  `web/verification/CASES_WEB.json` and give each case
  its own store and stand-in mail server. A declared open case that misses
  its expectation counts as blocked. See [the report guide](README.md#read-the-results).
