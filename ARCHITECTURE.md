# pgc-ri2-conformance architecture

## What it owns

The suite owns one concern: proof that RI-2 behaves as the standard and the design require, shown
on running domains and their data.

| Concern | Owner |
|---|---|
| Each member domain's requirements | The domain's signed change requests, in this repository |
| The people the cases use | `cast/CAST.json` |
| The conformance federation: its manifest, scenario and planted defects | `conformance/`, in this repository |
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
- **Each domain is an authority, and the `conformance` federation composes the pair.** web_contacts
  and web_mail_client each accept the federation in their `CR_1`. The manifest lists both members by
  their `seal`, and the requests each may make: web_contacts may ask web_mail_client for
  `DBSC_NOTICE` (queued), and web_mail_client may ask web_contacts for `DBSC_ADDRESS`
  (interactive). Construction checks both ends of each request (F7, F8) and reports a federation,
  since the members answer to two authorities.
- **The federation has its own cases.** `conformance/verification/SCENARIO_CONFORMANCE.json` runs
  the registration across both members with `--federation`, and `FEDERATION_DEFECTS.json` plants
  eight defects that construction must refuse: a generated manifest it must admit, F1, F5, F6, two
  F7 and two F8.
- **The pair has recovery and privacy cases.** `conformance/verification/CASES_CONFORMANCE.json`
  holds 12 cases. The runner `run_federation_cases.py` gives each case a store of its own and a
  stand-in mail server, and each case states its expected outcomes before it runs. A case that the
  platform cannot carry yet names `open` and its reason.
