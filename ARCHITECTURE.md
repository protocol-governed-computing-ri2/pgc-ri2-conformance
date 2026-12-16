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
- **The suite is the regression.** It builds every member from a clean slate, runs every case, and
  reports each count.
