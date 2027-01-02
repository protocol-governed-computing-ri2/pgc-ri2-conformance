"""Run what needs several requests on one store, or a file that takes no entry, on the sealed binding.

Usage: python3 -I check_game.py <execution target/release> <binding>

Liam Adams plays, in the collatz user role web_fun's owner, Bhash Ganti, gives him. Both come from the
cast. Each store gets a secret of its own, since the domain keeps a holding under its own reference
for the person.
"""
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "pgc-ri2-transformation" / "tools" / "lib"))
import stores  # noqa: E402

CAST = Path(__file__).resolve().parents[2] / "cast/CAST.json"
PEOPLE = {p["handle"]: p["email_address"] for p in json.loads(CAST.read_text())["people"]}
OWNER, PLAYER, ROLE = PEOPLE["bhash"], PEOPLE["liam"], "collatz user"


def give_secret(data):
    secret = data / "platform/secrets/web_fun.secret"
    secret.parent.mkdir(parents=True)
    secret.write_text("0" * 64)


class Launcher(unittest.TestCase):
    def test_launch_and_restart_with_saved_result(self):
        with TemporaryDirectory() as folder:
            root = Path(folder)
            script = root / "pgc-ri2-conformance/web_fun/serve.sh"
            script.parent.mkdir(parents=True)
            shutil.copy(Path(__file__).resolve().parents[1] / "serve.sh", script)
            snapshots = next(p for p in binding.resolve().parents if p.name == "snapshots")
            (root / "snapshots").symlink_to(snapshots, target_is_directory=True)
            tools = root / "pgc-ri2-execution/target/release"
            tools.mkdir(parents=True)
            for tool in ("ready", "activate", "roles", "stand-in"):
                (tools / tool).symlink_to((bin_dir / tool).resolve())
            # Use the real readiness and activation tools. Replace only the listener.
            server = tools / "serve"
            server.write_text('#!/bin/sh\nexec "$(dirname "$0")/ready" "$1" --data "$3"\n')
            server.chmod(0o755)
            cast = root / "pgc-ri2-conformance/cast/CAST.json"
            cast.parent.mkdir()
            cast.symlink_to(CAST)
            give_secret(root / "data")
            # each tool finds the operator's public key beside the store it opens
            (root / "data/keys").symlink_to(snapshots.parent / "data/keys", target_is_directory=True)
            (root / "evidence").mkdir()

            def launch():
                report = subprocess.check_output(["bash", script], text=True)
                self.assertIn("ready: nothing to activate", report)

            launch()
            launch()
            subprocess.run([bin_dir / "run", binding, "collatz.sequence", "--signed-in", PLAYER, "--role", ROLE,
                            "--data", root / "data", "--evidence", root / "evidence",
                            "--fuel", "1000000", "start=7"], check=True, stdout=subprocess.PIPE)
            store = root / "data/web_fun"
            files = stores.files(store) + [store / "result_log"]
            before = [p.read_bytes() for p in files]
            launch()
            self.assertEqual([p.read_bytes() for p in files], before)


class Game(unittest.TestCase):
    def setUp(self):
        folder = TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        root = Path(folder.name)
        self.data = root / "data"
        self.evidence = root / "evidence"
        self.evidence.mkdir()
        give_secret(self.data)
        subprocess.run([bin_dir / "activate", binding, "--data", self.data], check=True)
        for by, authority in (([], "platform::PPAU_OWNER"), (["--by", OWNER], "web_fun::DPAU_WEB_FUN")):
            subprocess.run([bin_dir / "roles", "appoint", binding, "--data", self.data, "--evidence", self.evidence,
                            *by, authority, OWNER], check=True, stdout=subprocess.PIPE)
        subprocess.run([bin_dir / "roles", "assign", binding, "--data", self.data, "--evidence", self.evidence,
                        "--by", OWNER, PLAYER, ROLE], check=True, stdout=subprocess.PIPE)
        self.game = self.data / "web_fun"
        self.results = self.game / "result_log"

    def submit(self, start=7, budget=None, identity=None):
        args = [bin_dir / "run", binding, "collatz.sequence", "--signed-in", PLAYER, "--role", ROLE, "--data", self.data, "--evidence", self.evidence, "--fuel", "1000000",
                f"start={start}"]
        if budget is not None:
            args.append(f"step_budget={budget}")
        if identity:
            args.extend(["--request", identity])
        answer = subprocess.check_output(args, text=True)
        fields = dict(re.findall(r"^  ([a-z_]+): (.*)$", answer, re.M))
        if "sequence" in fields:
            fields["sequence"] = json.loads(fields["sequence"])
            for key in ("largest_value", "start"):
                fields[key] = int(fields[key])
        return answer, fields

    def saved(self):
        if not self.results.is_file():
            return []
        return [json.loads(line)["entry"] for line in self.results.read_text().splitlines()]

    def trail(self, *outcomes):
        log = stores.trail(self.game)
        self.assertEqual([row["outcome"] for row in log], list(outcomes))
        events = []
        for row in log:
            self.assertEqual(row["operation"], "collatz.sequence")
            self.assertNotIn(PLAYER, json.dumps(row))
            self.assertTrue({"start", "step_budget", "sequence"}.isdisjoint(row))
            announced = row.get("announced", [])
            self.assertEqual(len(announced), int(row["outcome"] == "sequence_computed"))
            for event in announced:
                self.assertEqual(event["event"], "web_fun::DBWF_COMPUTE_SEQUENCE#EV/sequence_computed")
                self.assertEqual(event["carries"], [])
                events.append(event["event_id"])
        self.assertEqual(len(set(events)), len(events))

    def seven(self, *, identity=None, budget=None, failed=False):
        answer, result = self.submit(identity=identity, budget=budget)
        self.assertIn("sequence_computed (accepted)", answer)
        expected = dict(start=7, step_budget="1000", largest_value=52,
                        sequence=[7, 22, 11, 34, 17, 52, 26, 13, 40, 20, 10, 5, 16, 8, 4, 2, 1])
        if failed:
            expected["note"] = "Result not saved."
        self.assertEqual(result, expected)
        return result

    def test_27_failed_append(self):
        # A directory at the file path refuses writes even under a privileged account.
        self.results.mkdir(parents=True)
        self.seven(failed=True)
        self.assertEqual(self.saved(), [])
        self.trail("sequence_computed")

    def test_28_fresh_requests(self):
        first, second = self.seven(), self.seven()
        self.assertEqual(self.saved(), [first, second])
        self.trail("sequence_computed", "sequence_computed")

    def test_31_same_identity_same_request(self):
        # the replay repeats the outcome and its plain values; the binding keeps no list
        first = self.seven(identity="A")
        answer, fields = self.submit(identity="A", budget=1000)
        self.assertIn("sequence_computed (accepted)", answer)
        self.assertEqual(fields, {k: str(v) for k, v in first.items() if k != "sequence"})
        self.assertEqual(self.saved(), [first])
        self.trail("sequence_computed")

    def test_32_same_identity_other_request(self):
        first = self.seven(identity="A")
        answer, fields = self.submit(identity="A", budget=5)
        self.assertIn("#TI/command/request_identity: This request identity already names another request.", answer)
        self.assertEqual(fields, {})
        self.assertEqual(self.saved(), [first])
        self.trail("sequence_computed")

    def test_graph_points_and_partial_result(self):
        answer, partial = self.submit(27, 50)
        self.assertIn("stopped_by_the_step_budget (accepted)", answer)
        self.assertEqual(self.saved(), [])
        _, full = self.submit(27, "   ")
        self.assertEqual(partial["sequence"], full["sequence"][:51])
        for result, steps, last, peak, step in [(partial, 50, 566, 1780, 38), (full, 111, 1, 9232, 77)]:
            values = result["sequence"]
            self.assertEqual((len(values), values[-1]), (steps + 1, last))
            self.assertEqual((result["largest_value"], max(values), values.index(peak)), (peak, peak, step))
        self.assertEqual(full["step_budget"], "1000")
        self.assertEqual(self.saved(), [full])
        self.trail("stopped_by_the_step_budget", "sequence_computed")

    def test_parent_example_with_large_budget(self):
        budget = "1" + "0" * 24
        _, result = self.submit(12, budget)
        self.assertEqual(result, dict(start=12, step_budget=budget, largest_value=16,
                                      sequence=[12, 6, 3, 10, 5, 16, 8, 4, 2, 1]))
        self.assertEqual(self.saved(), [result])
        self.trail("sequence_computed")


if __name__ == "__main__":
    bin_dir, binding = map(Path, sys.argv[1:])
    unittest.main(argv=sys.argv[:1], verbosity=2)
