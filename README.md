# pgc-ri2-conformance

This repository holds RI-2's conformance suite. The suite is RI-2's regression. Each domain is built
from the change requests its owner approved: a parent, and one child per workflow. web_contacts,
web_mail_client and web_wallet hold their rules there (`pgc-ri2-transformation/catalogs/RULE_CATEGORIES.md`).
web_shop and web_fun still hold contracts and a translation
(`pgc-ri2-transformation/catalogs/CR_AUTHORING_GUIDELINES.md`), until each moves to rules. Every case runs
against the sealed platform, and each planted defect must be noticed.

The suite covers five domains and one federation. `web_contacts` has two releases, so the suite also
upgrades a filled store. Every other domain has one.

## What it holds

| Folder | Holds | Who writes it |
|---|---|---|
| `conform.sh` | The regression: builds RI-2 from what people write, and runs every case | People |
| `cast/` | `CAST.json`: the ten people that every case and scenario draws on | People |
| `web_contacts/` | The contacts domain: the single source of people for every other member | Its owner, through a worker |
| `web_mail_client/` | The mail client domain: reads the inbox and sends the notice | Its owner, through a worker |
| `web_wallet/` | Enrollment and wallets | Its owner, through a worker |
| `web_shop/` | Inventory and orders for wallet holders | Its owner, through a worker |
| `web_fun/` | A number game, on its own outside the federation | Its owner, through a worker |
| `testdrive.sh`, `testdrive.txt` | The federation in a browser, and its walk-through | People |
| `web/` | The four-member web federation: its dossier, scenarios, cases, planted defects, and `deployment/`, the files that place it on one node or two | The federation steward, through a worker |

Each domain folder has the five folders that every RI-2 domain has:

| Folder | Holds | Who writes it |
|---|---|---|
| `dossier/` | The manifest and the change requests. web_shop and web_fun also keep a ledger and a decision log | The owner, through a worker; a tool projects the ledger and the log from the approved change requests |
| `registry/` | The lane artifacts | The generators |
| `implementation/` | Component source, when the domain needs a component | The generators for web_mail_client, a developer for web_fun |
| `construction_proposals/` | What construction admits and seals | `tools/proposal/registry_to_proposal.py` |
| `verification/` | The run cases, and what the store holds after each; the scenario; the state cases (SW); the planted defects | The generators, and people for the rest |

## The cast

`CAST.json` lists every person the suite and the drive use, each with a first name and a last name.
A person who needs no working mailbox gets an `@omnibachi.org` address. Each conformance scenario
starts by assigning the cast's roles, so the tests drive the same path people use. One person owns
every conformance domain and holds every role but one of each pair kept apart. RI-2 keeps no root
account: each of the owner's runs records the owner and the role, and every separation applies to
the owner too.

## Run the suite

From the workspace root:

```sh
bash pgc-ri2-conformance/conform.sh           # use scratch snapshots, evidence and data
bash pgc-ri2-conformance/conform.sh --clean   # build snapshots/, evidence/ and data/ fresh in the workspace
```

The suite builds the machines and the platform, and runs the platform's own checks. It then builds the
five domains side by side. For each one it checks the change requests, seals every release, runs every case and
notices every planted defect. It runs the federation in one process and over HTTP, and drives the web
interface. It applies two test changes to a filled store. Last it checks every evidence record, says what
proves each rule of the model, and reports the four measures.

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
- Only an observed refusal at the expected check earns coverage. The defect names its law, in `law` or at
  the start of its name.
- Mutation counts describe the run-case model's predictions. The suite
  runs no runtime mutants yet.

The scratch folder holds `checks.log` and each check's output in `out/`.
A clean run checks regenerated files against Git. A run that starts with
uncommitted changes lists changed files for review.

## Check a change request

From the workspace root:

```sh
W=~/protocol-governed-computing-ri2
CR=$W/pgc-ri2-conformance/web_contacts/dossier/change_requests/cr_0
G=$W/pgc-ri2-transformation/tools/rules/generate.py
python3 -I $G say $CR
python3 -I $G build $CR --ri2 $W --into <new folder> --trial
```

`say` writes the sentence above each rule. `build` checks the rules, plays every case on them, and writes the
domain's artifacts and cases. It names each rule that no case meets. The owner then approves the rules, and a build
without `--trial` needs that approval:

```sh
python3 -I $G approve $CR --ri2 $W --by "the web_contacts owner"
```

web_shop and web_fun still build from a translation:

```sh
CR=$W/pgc-ri2-conformance/web_shop/dossier/change_requests/cr_0/CR_0_PARENT_WEB_SHOP.md
python3 -I $W/pgc-ri2-transformation/tools/change_request/contract.py $CR --review
python3 -I $W/pgc-ri2-transformation/tools/change_request/check_cr.py $CR $W $(dirname $CR)/carry
```

The review shows each workflow's refusals in the order they are checked, its ends and its cases,
by permanent name. The check projects the change into the ledger, the decision log and the case
requests, and writes its report to `carry/`. It reports no problem before the owner approves.

## See what a domain still owes

A duty in the rules says what must follow an event, and within which time. This report reads a running
domain's data, and names each part that is still owed, since when, and who answers for it:

```sh
W=~/protocol-governed-computing-ri2
python3 -I $W/pgc-ri2-transformation/tools/rules/duties.py $W/pgc-ri2-conformance/web_wallet/dossier/change_requests/cr_0 \
  --ri2 $W --data $W/data/federations/web/web_wallet
```

The tools live in `pgc-ri2-transformation`. This repository holds content only.

## Licence

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
