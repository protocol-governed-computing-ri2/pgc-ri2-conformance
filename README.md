# pgc-ri2-conformance

This repository holds RI-2's conformance suite. The suite is RI-2's regression. Each domain is built
from the change requests its owner approved: a parent contract, one child contract per workflow, and
their translation (`pgc-ri2-transformation/catalogs/CR_AUTHORING_GUIDELINES.md`). Every case runs
against the sealed platform, and each planted defect must be refused.

The suite covers one domain at a time, in dependency order. It now builds `web_contacts`,
`web_mail_client`, `web_wallet` and `web_shop`, each standalone at `CR_0`. The other folders wait for their change requests in the same form, and the suite leaves
them out until then.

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
| `dossier/` | The manifest, the change requests, the ledger and the decision log | The owner, through a worker; the ledger is projected from the approved change requests |
| `registry/` | The lane artifacts | The lane generators |
| `implementation/` | Component source, when the domain needs a component | Developers |
| `construction_proposals/` | What construction admits and seals | `tools/proposal/registry_to_proposal.py` |
| `verification/` | The case requests and run cases; the scenario; the state cases (SW); the planted defects | The generators, and people for the rest |

## Run the suite

From the workspace root:

```sh
bash pgc-ri2-conformance/conform.sh           # use scratch snapshots, evidence and data
bash pgc-ri2-conformance/conform.sh --clean   # build snapshots/, evidence/ and data/ fresh in the workspace
```

The suite builds the machines and both platforms. It checks `web_contacts`' contracts, and proves
that every permanent name survives a new note, heading, message and refusal. It builds release 0,
runs its run cases, state cases and scenario, and refuses each planted build defect, a stale
projection, and a missing, wrong or outdated approval. It checks and builds `web_mail_client`'s release 0 the
same way, and runs its run cases against the stand-in mail server. `web_wallet`'s release 0 follows, and its
enrollment opens one wallet of each kind. `web_shop`'s release 0 follows, and only a recorded
customer, who holds a wallet, may order.

## Read the results

- The final count covers shell checks. A failure sets exit code 1. A case
  with a declared `open` reason still runs. If it falls short, the runner
  reports the blocker and the enclosing check earns no pass. If it meets
  its expectation, it passes. A setup error blocks the affected case
  and fails the enclosing check even when the case has an open reason.
- Behavior counts cover reported runtime, state and federation executions.
  Executed equals passed plus failed. Rebuilds and transports count separately.
  The state runner lists cases assigned to another check separately.
- The build defect suite includes a positive control: the clean copy must build. Missing
  results, unexpected admissions and a failed control fail the check.
- Only an explicit `law` on an observed expected refusal earns coverage.
- Mutation counts describe the run-case model's predictions. The suite
  runs no runtime mutants yet.

The scratch folder holds `checks.log` and each check's output in `out/`.
A clean run checks regenerated files against Git. A run that starts with
uncommitted changes lists changed files for review.

## Check a change request

From the workspace root:

```sh
W=~/protocol-governed-computing-ri2
CR=$W/pgc-ri2-conformance/web_contacts/dossier/change_requests/cr_0/CR_0_CONTRACT_WEB_CONTACTS.md
python3 -I $W/pgc-ri2-transformation/tools/change_request/contract.py $CR --review
python3 -I $W/pgc-ri2-transformation/tools/change_request/check_cr.py $CR $W $(dirname $CR)/carry
```

The review shows each workflow's refusals in the order they are checked, its ends and its cases,
by permanent name. The check projects the change into the ledger, the decision log and the case
requests, and writes its report to `carry/`. It reports no problem before the owner approves.

The tools live in `pgc-ri2-transformation`. This repository holds content only.
