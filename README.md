# pgc-ri2-conformance

This repository holds RI-2's conformance suite. The suite is RI-2's regression. Each member domain
is built from its signed change requests. Every case runs against the sealed platform, and each
planted defect must be refused.

## What it holds

| Folder | Holds | Who writes it |
|---|---|---|
| `conform.sh` | The regression: builds RI-2 from what people write, and runs every case | People |
| `cast/` | `CAST.json`: the six people that every case and scenario draws on | People |
| `web_contacts/` | The contacts domain: the single source of people for every other member | Its owner, through a worker |
| `web_mail_client/` | The mail client domain: reads the inbox and sends the notice | Its owner, through a worker |
| `web_wallet/` | Enrollment and wallets | Its owner, through a worker |
| `web_shop/` | Inventory and orders for wallet holders | Its owner, through a worker |
| `conformance/` | The four-member federation, its dossier, scenarios, cases and planted defects | The federation steward, through a worker |

Each domain folder has the five folders that every RI-2 domain has:

| Folder | Holds | Who writes it |
|---|---|---|
| `dossier/` | The manifest, the change requests, the ledger and the decision log | The owner, through a worker; the ledger is projected from the signed CR |
| `registry/` | The lane artifacts | The lane generators |
| `implementation/` | Component source, when the domain needs a component | Developers |
| `construction_proposals/` | What construction admits and seals | `tools/proposal/registry_to_proposal.py` |
| `verification/` | The case requests and run cases; the scenario; the state cases (SW); the planted defects; and `release_tests/`, the test change requests the release test applies | The generators, and people for the rest |

## Run the suite

From the workspace root:

```sh
bash pgc-ri2-conformance/conform.sh           # use scratch snapshots, evidence and data
bash pgc-ri2-conformance/conform.sh --clean   # build snapshots/, evidence/ and data/ fresh in the workspace
```

The suite also drives the web interface as people do: a person signs in, registers through the
form, and only the administrator reads the contacts database. To use the system yourself, see the
runbook, section 4.

The suite builds the machines, platforms, domain releases and federation
manifests. It runs recovery, privacy and enrollment cases on one platform and
selected cases over the HTTP link. It tests release changes on a copy of Contacts.

## Read the results

- The final count covers shell checks. A failure sets exit code 1. A case
  with a declared `open` reason still runs. If it falls short, the runner
  reports the blocker and the enclosing check earns no pass. If it meets
  its expectation, it passes. A setup error blocks the affected case
  and fails the enclosing check even when the case has an open reason.
- Behavior counts cover reported runtime, state and federation executions.
  Executed equals passed plus failed. Rebuilds and transports count separately.
  The state runner lists cases assigned to another check separately.
- The two defect suites include positive controls. The Contacts build has
  14 defects and one control. The federation has seven defects and one
  control. The measures require results from both fixtures. Missing results,
  unexpected admissions and failed controls fail the check.
- Only an explicit `law` on an observed expected refusal earns coverage.
  The federation tests check missing releases (F1), predecessor order (F5)
  and domain acceptance (F6). F7 and F8 check service permissions outside
  the current catalog. Workflow S-numbers belong to a different rule set.
- Mutation counts describe the run-case model's predictions. The suite
  runs no runtime mutants yet.

The scratch folder holds `checks.log` and each check's output in `out/`.
A clean run checks regenerated files against Git. A run that starts with
uncommitted changes lists changed files for review.

## Check a change request

From the workspace root:

```sh
W=~/protocol-governed-computing-ri2
CR=$W/pgc-ri2-conformance/web_contacts/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_CONTACTS.md
python3 -I $W/pgc-ri2-transformation/tools/change_request/check_cr.py $CR $W $(dirname $CR)/carry
```

The check projects the CR into the ledger, the decision log and the case requests, and writes its
report to `carry/`. It reports no problem before the owner signs.

The tools live in `pgc-ri2-transformation`. This repository holds content only.
