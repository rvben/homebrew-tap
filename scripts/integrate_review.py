#!/usr/bin/env python3
"""Integrate a review branch prepared by the "Update published releases" workflow.

The branch is fast-forwarded into main only when every check passes: it is the
workflow's own work (commits by github-actions[bot] touching only formulas and
version pins), main has not moved past it, and its Homebrew CI run on the
branch head finished with the "All Homebrew checks" job green. The branch is
deleted afterwards, which lets the next update run start.

    python3 scripts/integrate_review.py            # the one pending branch
    python3 scripts/integrate_review.py --branch automation/homebrew-123-1
    python3 scripts/integrate_review.py --dry-run  # check, change nothing

Uses the GitHub CLI (`gh`) and its login.
"""
import argparse
import json
import re
import subprocess
import sys

REPO = "rvben/homebrew-tap"
PREFIX = "automation/homebrew-"
BOT = "github-actions[bot]"
CI_WORKFLOW = "ci.yml"
GATE_JOB = "All Homebrew checks"
ALLOWED_FILE = re.compile(r"Formula/[^/]+\.rb|packaging/versions\.json")


class Refused(Exception):
    """The branch cannot be integrated; the message says why and what to do."""


def gh_api(repo):
    def api(path, method="GET", fields=None):
        command = ["gh", "api", "-X", method, f"repos/{repo}/{path}"]
        for key, value in (fields or {}).items():
            if isinstance(value, bool):
                command += ["-F", f"{key}={str(value).lower()}"]
            else:
                command += ["-f", f"{key}={value}"]
        result = subprocess.run(command, capture_output=True, text=True)
        if result.returncode != 0:
            raise RuntimeError(f"gh api {method} {path} failed: {result.stderr.strip()}")
        return json.loads(result.stdout) if result.stdout.strip() else None
    return api


def pending_branch(api):
    """The single review branch that is ahead of main."""
    refs = api(f"git/matching-refs/heads/{PREFIX}") or []
    branches = [ref["ref"].removeprefix("refs/heads/") for ref in refs]
    ahead = [b for b in branches if api(f"compare/main...{b}")["ahead_by"] > 0]
    if not ahead:
        raise Refused("no review branch is pending; run the update workflow first: "
                      "gh workflow run update.yml -R " + REPO)
    if len(ahead) > 1:
        raise Refused("several review branches are pending, pass one with --branch: "
                      + ", ".join(ahead))
    return ahead[0]


def check(api, repo, branch):
    """Return the branch head once it is safe to fast-forward main to it."""
    if not branch.startswith(PREFIX):
        raise Refused(f"{branch} is not a review branch ({PREFIX}*)")
    head = api(f"git/ref/heads/{branch}")["object"]["sha"]
    comparison = api(f"compare/main...{head}")
    if comparison["behind_by"] != 0:
        raise Refused(f"main has moved past {branch}, so it is not a fast-forward; "
                      "delete the branch and run the update workflow again")
    if comparison["ahead_by"] == 0:
        raise Refused(f"{branch} has nothing main lacks; delete it")
    for commit in comparison["commits"]:
        author = (commit.get("author") or {}).get("login")
        if author != BOT:
            raise Refused(f"commit {commit['sha'][:7]} on {branch} is by {author}, not {BOT}; "
                          "integrate it by hand after review")
    for changed in comparison["files"]:
        if not ALLOWED_FILE.fullmatch(changed["filename"]):
            raise Refused(f"{branch} changes {changed['filename']}, outside the formulas and "
                          "version pins; integrate it by hand after review")

    runs = api(f"actions/workflows/{CI_WORKFLOW}/runs?head_sha={head}&per_page=100")
    runs = sorted(runs["workflow_runs"], key=lambda run: run["created_at"])
    if not runs:
        raise Refused(f"no Homebrew CI run for {head[:7]}; start one with: "
                      f"gh workflow run {CI_WORKFLOW} -R {repo} --ref {branch}")
    run = runs[-1]
    if run["status"] != "completed":
        raise Refused(f"Homebrew CI run {run['id']} is {run['status']}; wait with "
                      f"`tarry gh run {run['id']} -R {repo}`, then run this again")
    if run["conclusion"] != "success":
        raise Refused(f"Homebrew CI run {run['id']} concluded {run['conclusion']}: {run['html_url']}")
    jobs = api(f"actions/runs/{run['id']}/jobs?per_page=100")["jobs"]
    gate = [job for job in jobs if job["name"] == GATE_JOB]
    if len(gate) != 1 or gate[0]["conclusion"] != "success":
        raise Refused(f"Homebrew CI run {run['id']} has no successful {GATE_JOB!r} job")
    return head


def integrate(api, branch, head):
    api("git/refs/heads/main", method="PATCH", fields={"sha": head, "force": False})
    main = api("git/ref/heads/main")["object"]["sha"]
    if main != head:
        raise RuntimeError(f"main is at {main} after the update, expected {head}")
    api(f"git/refs/heads/{branch}", method="DELETE")


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--branch", help="review branch (default: the one pending)")
    parser.add_argument("--repo", default=REPO)
    parser.add_argument("--dry-run", action="store_true", help="check only")
    args = parser.parse_args(argv)
    api = gh_api(args.repo)
    try:
        branch = args.branch or pending_branch(api)
        head = check(api, args.repo, branch)
        if args.dry_run:
            print(f"{branch} ({head[:7]}) can be integrated")
            return 0
        integrate(api, branch, head)
    except Refused as refusal:
        print(f"refused: {refusal}", file=sys.stderr)
        return 2
    except RuntimeError as error:
        print(f"error: {error}", file=sys.stderr)
        return 1
    print(f"main fast-forwarded to {head[:7]}; deleted {branch}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
