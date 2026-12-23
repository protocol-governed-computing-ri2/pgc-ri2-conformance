# Web fun · Collatz conjecture

[CR_0](collatz_conjecture/cr_0/CR_0_CONTRACT_COLLATZ_CONJECTURE.md) and
[Compute sequence](collatz_conjecture/cr_0/CR_0_1_COMPUTE_SEQUENCE.md) define this standalone game.
The [dossier manifest](dossier/MANIFEST_WEB_FUN.yaml) lists the generated request, the full ledger,
the decision log and the package approval. The game has no federation membership.

## Play locally

Run this from the workspace root after a build.

```sh
bash pgc-ri2-conformance/web_fun/serve.sh
```

Open [Web fun](http://127.0.0.1:7880/domain?ns=web_fun) and sign in as exactly `collatz user`.
Choose **Web fun** and **Compute sequence**. Try 7 with an empty budget. The graph should show a
peak of 52 at step 5 and the sequence should reach 1 at step 16. Try 27 with a budget of 50 to
stop at 566. Ctrl-C stops the server. Set `PORT` to use another local port.

A completed run appends one entry to `data/web_fun/result_log`. The platform wraps the four business
fields with its effect key and intent number. The step budget travels as decimal text so that it can
exceed RI-2's numeric range without losing digits. Only sequence values have the contract's upper limit.

## Build and verify just this domain

The usual `bash pgc-ri2-conformance/conform.sh --clean` includes this domain. For a targeted rebuild
that keeps the other domains in place, use the following commands from the workspace root.

```sh
set -e
W=$PWD
D=$W/pgc-ri2-conformance/web_fun
T=$W/pgc-ri2-transformation/tools
F=$D/dossier/change_requests/cr_0/CR_0_REQUEST_WEB_FUN.md
python3 -I "$D/project.py" --check
python3 -I "$T/change_request/check_cr.py" "$F" "$W" "$(dirname "$F")/carry"
python3 -I "$T/lib/manifest.py" check "$D/dossier"
python3 -I "$T/build.py" domain "$D" --platform "$W/pgc-ri2-platforms/platforms/local_unsigned" --workspace "$W"
python3 -I "$D/verification/check_game.py" "$W/pgc-ri2-execution/target/release" "$W/snapshots/local_unsigned.0/web_fun/releases/0/binding"
```

The [case table](dossier/change_requests/cr_0/diagrams/run_cases.md) uses the owner's numbers.
The build runs 28 independent requests, including the planted loop. Cases 27, 28, 31 and 32 need
a failed write or a second request in the same store. The scenario checks run them against the same
binding in disposable stores. They also check the points for the graphs and the example starting at 12.

## How the translation works

`project.py` holds this domain's field mapping and the reviewed expressions for the rules.
The shared reader extracts numbered paragraphs and table rows. It requires every binding clause
to be referenced. Both source files are pinned by digest. A change to either file requires review
of the mapping before another projection. Rebuilds run without a language model.

To regenerate the same request, ledger and diagrams from the pinned sources, keep the variables
above and run the following commands. These commands do not grant approval.

```sh
python3 -I "$D/project.py"
python3 -I "$T/change_request/package_to_ledger.py" "$F" "$W/pgc-ri2-transformation"
python3 -I "$T/change_request/draw_diagrams.py" "$F" "$W/pgc-ri2-transformation"
python3 -I "$T/change_request/check_cr.py" "$F" "$W" "$(dirname "$F")/carry"
```

After approval, introduce new requirements in a later CR. The build verifies the package digest
against the manifest before construction.
