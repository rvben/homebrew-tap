import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import integrate_review as review

BRANCH = "automation/homebrew-123-1"
HEAD = "a" * 40
MAIN = "b" * 40


class FakeGitHub:
    """Answers the GitHub API paths the script reads; records what it writes."""

    def __init__(self):
        self.main = MAIN
        self.branches = {BRANCH: HEAD}
        self.behind = 0
        self.commits = [{"sha": HEAD, "author": {"login": review.BOT}}]
        self.files = ["Formula/example.rb", "packaging/versions.json"]
        self.runs = [{"id": 7, "status": "completed", "conclusion": "success",
                      "created_at": "2026-12-01T10:00:00Z", "html_url": "https://example.test/7"}]
        self.jobs = {7: [{"name": "validate", "conclusion": "success"},
                         {"name": review.GATE_JOB, "conclusion": "success"}]}
        self.writes = []

    def __call__(self, path, method="GET", fields=None):
        if method != "GET":
            self.writes.append((method, path, fields))
            if path == "git/refs/heads/main":
                self.main = fields["sha"]
            else:
                del self.branches[path.removeprefix("git/refs/heads/")]
            return None
        if path == f"git/matching-refs/heads/{review.PREFIX}":
            return [{"ref": f"refs/heads/{name}"} for name in self.branches]
        if path == "git/ref/heads/main":
            return {"object": {"sha": self.main}}
        if path.startswith("git/ref/heads/"):
            return {"object": {"sha": self.branches[path.removeprefix("git/ref/heads/")]}}
        if path.startswith("compare/main..."):
            return {"ahead_by": len(self.commits), "behind_by": self.behind,
                    "commits": self.commits, "files": [{"filename": f} for f in self.files]}
        if path == f"actions/workflows/{review.CI_WORKFLOW}/runs?head_sha={HEAD}&per_page=100":
            return {"workflow_runs": self.runs}
        if path.startswith("actions/runs/"):
            return {"jobs": self.jobs[int(path.split("/")[2])]}
        raise AssertionError(f"unexpected API call {path}")


class IntegrateReviewTests(unittest.TestCase):
    def setUp(self):
        self.github = FakeGitHub()

    def refusal(self):
        with self.assertRaises(review.Refused) as caught:
            review.check(self.github, review.REPO, BRANCH)
        self.assertEqual(self.github.writes, [])
        return str(caught.exception)

    def test_green_branch_fast_forwards_main_and_is_deleted(self):
        head = review.check(self.github, review.REPO, BRANCH)
        review.integrate(self.github, BRANCH, head)
        self.assertEqual(self.github.main, HEAD)
        self.assertEqual(self.github.writes[0],
                         ("PATCH", "git/refs/heads/main", {"sha": HEAD, "force": False}))
        self.assertNotIn(BRANCH, self.github.branches)

    def test_finds_the_one_pending_branch(self):
        self.assertEqual(review.pending_branch(self.github), BRANCH)

    def test_no_pending_branch_is_refused(self):
        self.github.branches = {}
        with self.assertRaises(review.Refused):
            review.pending_branch(self.github)

    def test_branch_behind_main_is_refused(self):
        self.github.behind = 1
        self.assertIn("not a fast-forward", self.refusal())

    def test_commit_by_someone_else_is_refused(self):
        self.github.commits.append({"sha": "c" * 40, "author": {"login": "someone"}})
        self.assertIn("by someone", self.refusal())

    def test_commit_without_github_account_is_refused(self):
        self.github.commits[0]["author"] = None
        self.assertIn("by None", self.refusal())

    def test_change_outside_formulas_is_refused(self):
        self.github.files.append(".github/workflows/ci.yml")
        self.assertIn(".github/workflows/ci.yml", self.refusal())

    def test_nested_formula_path_is_refused(self):
        self.github.files = ["Formula/sub/example.rb"]
        self.assertIn("Formula/sub/example.rb", self.refusal())

    def test_missing_ci_run_is_refused(self):
        self.github.runs = []
        self.assertIn("no Homebrew CI run", self.refusal())

    def test_running_ci_is_refused_with_how_to_wait(self):
        self.github.runs[0].update(status="in_progress", conclusion=None)
        self.assertIn("tarry gh run 7", self.refusal())

    def test_failed_ci_is_refused(self):
        self.github.runs[0]["conclusion"] = "failure"
        self.assertIn("concluded failure", self.refusal())

    def test_latest_ci_run_decides(self):
        self.github.runs.append({"id": 8, "status": "completed", "conclusion": "failure",
                                 "created_at": "2026-12-01T11:00:00Z", "html_url": "u"})
        self.assertIn("run 8 concluded failure", self.refusal())
        self.github.runs.reverse()
        self.assertIn("run 8 concluded failure", self.refusal())

    def test_green_run_without_green_gate_job_is_refused(self):
        self.github.jobs[7] = [{"name": review.GATE_JOB, "conclusion": "skipped"}]
        self.assertIn(review.GATE_JOB, self.refusal())

    def test_non_review_branch_is_refused(self):
        with self.assertRaises(review.Refused):
            review.check(self.github, review.REPO, "main")


if __name__ == "__main__":
    unittest.main()
