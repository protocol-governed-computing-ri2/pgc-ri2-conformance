# Web fun · the Collatz game

web_fun is a standalone domain with one subdomain, `collatz_conjecture`. A person gives a starting
number and an optional step budget, and the game works out the Collatz sequence until it reaches 1,
loops, or runs out of budget. Each completed run appends one entry to the result log. web_fun joins
no federation.

The domain is one change request, `CR_0`:

- [the parent](dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md) states the purpose, the actor,
  the result log and the rules for every workflow;
- [Compute sequence](dossier/change_requests/cr_0/CR_0_COMPUTE_SEQUENCE.md) states the inputs, the
  refusals in the order they are checked, the steps, the ends and 32 cases;
- [the translation](dossier/change_requests/cr_0/CR_0_TRANSLATION_WEB_FUN.yaml) turns each clause
  into the elements the ledger projects;
- [the diagrams](dossier/change_requests/cr_0/diagrams/workflow_map.md) are drawn from the CR.

The [dossier manifest](dossier/MANIFEST_WEB_FUN.yaml) records the owner's approval of the package.

## Play locally

Run this from the workspace root after a build.

```sh
bash pgc-ri2-conformance/web_fun/serve.sh
```

Open [Web fun](http://127.0.0.1:7880/domain?ns=web_fun), sign in as exactly `collatz user`, and
choose **Compute sequence**. Start at 7 with an empty budget: the sequence reaches 1 in 16 steps,
and its largest value is 52. Start at 27 with a budget of 50: the run stops at the budget, at 566.
Ctrl-C stops the server. Set `PORT` to use another port.

A completed run appends one entry to `data/web_fun/result_log`: the start, the step budget, the
sequence and its largest value. The step budget travels as decimal text, so it can exceed RI-2's
number range without losing digits.

`conform.sh --clean` plays the game's scenario, `verification/SCENARIO_WEB_FUN.json`, into
`data/web_fun/`, so the result log and the trail stay there for people to read.

## Build and check this domain

`bash pgc-ri2-conformance/conform.sh` builds and checks web_fun with every other domain. To rebuild
this domain alone, run these commands from the workspace root.

```sh
W=$PWD
D=$W/pgc-ri2-conformance/web_fun
T=$W/pgc-ri2-transformation/tools
P=$D/dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md
python3 -I "$T/change_request/contract.py" "$P"
python3 -I "$T/change_request/check_cr.py" "$P" "$W" "$W/data/web_fun_carry"
python3 -I "$T/build.py" domain "$D" --platform "$W/pgc-ri2-platforms/platforms/signed_federated" --workspace "$W"
python3 -I "$D/verification/check_game.py" "$W/pgc-ri2-execution/target/release" "$W/snapshots/signed_federated.0/web_fun/releases/0/binding"
```

The build runs 28 run cases, the planted loop among them. Four cases need a failed write or a
second request in the same store: `case.save_fails`, `case.runs_twice`, `case.same_identity` and
`case.identity_reused`. `check_game.py` runs them against the same binding, each in a store of its
own.

## Change the game

After a change to a contract or the translation, project the CR again, draw its diagrams, and
check it. The owner then approves the new package digest that `check_cr.py` reports, in the
manifest. The build refuses a package that differs from the approved one.

```sh
python3 -I "$T/change_request/package_to_ledger.py" "$P" "$W/pgc-ri2-transformation"
python3 -I "$T/change_request/draw_diagrams.py" "$P" "$W/pgc-ri2-transformation"
python3 -I "$T/change_request/check_cr.py" "$P" "$W" "$W/data/web_fun_carry"
```

A new requirement goes into a later CR, `CR_1`, which holds only what it changes.
