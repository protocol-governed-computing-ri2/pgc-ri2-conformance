# pgc-ri2-conformance architecture

## What it owns

The suite owns one concern: proof that RI-2 behaves as the standard and the design require, shown
on running domains and their data.

| Concern | Owner |
|---|---|
| Each member domain's requirements | The domain's signed change requests, in this repository |
| The people the cases use | `cast/CAST.json` |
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
  into a scratch folder, adds the test change request from `verification/release_tests/`, and builds
  it as the next release. It then fills the store on the release before, runs readiness, and checks
  that every record migrated.
- **Each guarantee of a state workflow has a case.** `STATE_CASES_<DOMAIN>.json` holds them,
  SW-01 onward, and `run-state-cases` runs them. A case that names `proved_by` is proved by the
  named test or planted defect instead.
