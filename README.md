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
| `conformance/` | The federation of the two domains: its dossier (manifest, ledger and decisions), the scenario `SCENARIO_CONFORMANCE.json`, the 12 recovery and privacy cases `CASES_CONFORMANCE.json` and the planted defects `FEDERATION_DEFECTS.json` | The federation steward, through a worker |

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
bash pgc-ri2-conformance/conform.sh           # build into a scratch folder; the workspace stays as it is
bash pgc-ri2-conformance/conform.sh --clean   # build snapshots/, evidence/ and data/ fresh in the workspace
```

The suite also drives the web interface as people do: a person signs in, registers through the
form, and only the administrator reads the contacts database. To use the system yourself, see the
runbook, section 4.

The script runs the machines, the readers, the platforms, each domain, the web interface, the release
test and the measures. Its section "the conformance federation" then checks the federation ledger,
seals the manifest under two authorities, plants eight federation defects, checks that `run`
refuses a release the manifest does not pin, and replays the federation scenario against a
stand-in mail server. Bachi registers, web_mail_client sends the notice after asking web_contacts
for the address, and the reply completes the registration. The section then runs
`CASES_CONFORMANCE.json`: each case gets a store of its own and states what it expects, and the check
"the pair's recovery and privacy cases hold, and each open case says why (SF-01 to SF-18)" passes
when every case holds or names its reason for staying open.

The script prints one line per check, the four measures, and a summary. It exits 1 when any check
fails. Every regenerated file must equal its committed bytes, so after a change to a ledger or a
tool the first run names the files that differ. Commit them, and the next run passes.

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
