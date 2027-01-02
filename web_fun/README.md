# Web fun · the Collatz game

web_fun is a standalone domain with one part, `collatz_conjecture`. A person gives a start and an
optional step budget, and the game works out the Collatz sequence until it reaches 1, repeats a number, runs out
of steps or grows too large. Each sequence that reaches 1 adds one entry to the result log. web_fun joins
no federation.

The domain is one change request, `CR_0`:

- [the parent](dossier/change_requests/cr_0/CR_0_PARENT_WEB_FUN.md) says what the sequence takes, gives and ends
  with, who plays, and what the result log holds;
- [Compute sequence](dossier/change_requests/cr_0/CR_0_COMPUTE_SEQUENCE.md) holds the workflow's rules and its
  28 cases;
- [the bindings](dossier/change_requests/cr_0/CR_0_BINDINGS_WEB_FUN.yaml) say what carries the rules out on RI-2;
- [the algorithm](dossier/change_requests/cr_0/CR_0_WORK_SEQUENCE.rs) works out the sequence. Somebody wrote it, and the cases judge it.

The [dossier manifest](dossier/MANIFEST_WEB_FUN.yaml) records the owner's approval of the rules and the algorithm.

**The generator writes both components:** `implementation/sequence` puts a shell around the algorithm, and
`implementation/compute_sequence` hands the result to the log. Nobody edits them.

## Play locally

Run this from the workspace root after a build.

```sh
bash pgc-ri2-conformance/web_fun/serve.sh
```

It prints the address of the page, who may sign in, and where the sign-in link waits. Choose
**Compute sequence**. Start at 7 with an empty budget: the sequence reaches 1 in 16 steps,
and its largest value is 52. The page draws the sequence as a graph, above its numbers. Start at 27 with a budget of 50: the run stops at the budget, at 566.
Ctrl-C stops the server. Set `PORT` to use another port.

A result adds one entry to `data/web_fun/result_log`: the start, the step budget, the
sequence and its largest value. The step budget travels as text, so it can exceed the platform's
number range without losing digits.

`conform.sh --clean` plays the game's scenario, `verification/SCENARIO_WEB_FUN.json`, into
`data/web_fun/`, so the result log and the trail stay there for people to read.

## Build and check this domain

`bash pgc-ri2-conformance/conform.sh` builds and checks web_fun with every other domain. To build and seal
this domain alone, in a scratch folder, run these commands from the workspace root.

```sh
W=$PWD
CR=$W/pgc-ri2-conformance/web_fun/dossier/change_requests/cr_0
T=$W/pgc-ri2-transformation/tools/rules
O=$(mktemp -d)
python3 -I $T/generate.py build $CR --ri2 $W --into $O/built
python3 -I $T/checks/seal_and_run.py $W $O/sealed $O/built
python3 -I $W/pgc-ri2-conformance/web_fun/verification/check_game.py $W/pgc-ri2-execution/target/release $O/sealed/store/snapshots/signed_federated.0/web_fun/releases/0/binding
```

The engine runs 26 of the 28 cases. In the other two the log takes no entry or gives no answer, and the check of the component
runs those. `check_game.py` runs what needs several requests on one store: a second game, a repeated request identity and a
file that refuses the entry.

## Change the game

Change a rule, then let the machine write its sentence again, build, and approve the rules. `$KEY` is the
private key that the owner appointed for the game (`WRITING_A_DOMAIN.md` in `pgc-ri2-transformation`):

```sh
python3 -I $T/generate.py say $CR
python3 -I $T/generate.py build $CR --ri2 $W --into $O/changed --trial
python3 -I $T/generate.py approve $CR --ri2 $W --key $KEY
```

A new requirement goes into a later CR, `CR_1`, which holds only what it changes.
