# pgc-ri2-conformance architecture

## What it owns

The suite owns one concern: proof that RI-2 behaves as the standard and the design require, shown
on running domains and their data.

| Concern | Owner |
|---|---|
| Each member domain's requirements | The domain's signed change requests, in this repository |
| The people the cases use | `cast/CAST.json` |
| The web federation: its manifest, scenario and planted defects | `web/`, in this repository |
| The eight state workflows that change records | The shared platform registry, in `pgc-ri2-platforms` |
| Admitting and sealing a release | Construction, in `pgc-ri2-construction` |
| Running a request | The runtime, in `pgc-ri2-execution` |

## The rules

- **Every member is specified by signed change requests.** The ledger, the decision log and the
  case requests are projected from the CR. Nobody edits them.
- **Every case draws its people from the cast.** No case makes up a person. A mistake in a case is
  one a cast member makes while typing.
- **web_contacts is the single source of people.** Every other member asks it, through
  `contacts.verify`, whether a caller is registered, and serves only a registered person.
- **Records change only through the eight state workflows** (design 3b, D104). A member domain
  holds no storage code.
- **The suite is the regression.** `conform.sh` builds every member from what people write, runs
  every case, and reports each count and the four measures: law coverage, defect detection,
  mutation detection and unplanned escapes.
- **A test change request stays out of the domain's history.** The release test copies the domain
  into a scratch folder, adds the test change requests from `verification/release_tests/`, and
  builds each as the next release: `TEST_CR_1` adds a phone field and a note, and `TEST_CR_2` removes
  the note. It fills the store on release 0, checks readiness, which changes nothing, and activates
  each release at the revision readiness reports. It checks that every record migrated, that the
  note's record type retires, and that a note left in a copy of the store holds the retirement back.
- **The owner approves each change request.** The dossier's manifest records the approval: the
  owner, and the digest of the package the request composes to. The build refuses a missing
  approval, an approval by anyone else, and a request that changed after its approval.
- **Each guarantee of a state workflow has a case.** `STATE_CASES_<DOMAIN>.json` holds them,
  SW-01 onward, and `run-state-cases` runs them. A case that names `proved_by` is proved by the
  named test or planted defect instead.
- **Each member answers to its own authority.** Manifest version 0 combines
  Contacts R1 and Mail Client R0, the mail path. Version 1 adds the wallet
  path: Contacts R2, Mail Client R1 and Wallet R0. Version 2 adds the shop
  path: Contacts R3 and Shop R1. Construction checks the service requests
  and permissions in both directions (F7, F8).
- **The federation checks seven planted defects and one control.**
  `web/verification/defects/FEDERATION_DEFECTS.json` covers F1,
  F5, F6 and two cases each for F7 and F8. Construction must admit the
  unchanged manifest. Only explicit catalog law IDs on observed expected
  refusals earn law coverage.
- **Each transport runs its own cases.** The runners read
  `web/verification/CASES_WEB.json` and give each case
  its own store and stand-in mail server. A declared open case that misses
  its expectation counts as blocked. See [the report guide](README.md#read-the-results).
