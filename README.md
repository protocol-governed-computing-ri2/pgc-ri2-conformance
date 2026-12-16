# pgc-ri2-conformance

This repository holds RI-2's conformance suite. The suite is RI-2's regression. Each member domain
is built from its signed change requests. Every case runs against the sealed platform, and each
planted defect must be refused.

## What it holds

| Folder | Holds | Who writes it |
|---|---|---|
| `cast/` | `CAST.json`: the six people that every case and scenario draws on | People |
| `web_contacts/` | The contacts domain: the single source of people for every other member | Its owner, through a worker |

Each domain folder has the five folders that every RI-2 domain has:

| Folder | Holds | Who writes it |
|---|---|---|
| `dossier/` | The manifest, the change requests, the ledger and the decision log | The owner, through a worker; the ledger is projected from the signed CR |
| `registry/` | The lane artifacts | The lane generators |
| `implementation/` | Component source, when the domain needs a component | Developers |
| `construction_proposals/` | What construction admits and seals | `tools/proposal/registry_to_proposal.py` |
| `verification/` | The case requests, the run cases and the planted defects | The generators, and people for the defects |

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
