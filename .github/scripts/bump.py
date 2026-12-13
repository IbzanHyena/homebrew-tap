#!/usr/bin/env python3
"""Bump a formula in this tap to a new upstream GitHub release.

Usage: bump.py Formula/<name>.rb [<version>]

With no version, uses the latest release of the GitHub repository named by the
formula's `homepage`. Replaces the version in every `url` line and recomputes
the `sha256` on the line after each from the downloaded file. Homebrew's own
`brew bump-formula-pr` rewrites only the top-level `url`, so it cannot bump
formulae that download a different build per platform.

Prints the new version if the formula was changed, and nothing if it was
already current. Exits non-zero without changing the file if any download
fails, for example because a release is missing one of the builds.
"""

import hashlib
import json
import os
import re
import sys
import urllib.request


def latest_release(repo: str) -> str:
    request = urllib.request.Request(
        f"https://api.github.com/repos/{repo}/releases/latest",
        headers={"Accept": "application/vnd.github+json"},
    )
    if token := os.environ.get("GITHUB_TOKEN"):
        request.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(request) as response:
        return json.load(response)["tag_name"].removeprefix("v")


def sha256_of(url: str) -> str:
    digest = hashlib.sha256()
    with urllib.request.urlopen(url) as response:
        while chunk := response.read(1 << 20):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> None:
    path = sys.argv[1]
    with open(path) as f:
        text = f.read()

    repo = re.search(r'^  homepage "https://github\.com/([^/"]+/[^/"]+)"$', text, re.M)
    current = re.search(r'^  url "[^"]*/releases/download/v?([^/"]+)/', text, re.M)
    if not repo or not current:
        sys.exit(f"{path}: expected a GitHub homepage and a top-level GitHub release url")
    current = current.group(1)
    new = sys.argv[2] if len(sys.argv) > 2 else latest_release(repo.group(1))
    if new == current:
        return

    lines = text.splitlines(keepends=True)
    hashes: dict[str, str] = {}
    for i, line in enumerate(lines):
        url_line = re.fullmatch(r'(\s*url ")([^"]+)("\n)', line)
        if not url_line:
            continue
        sha_line = lines[i + 1] if i + 1 < len(lines) else ""
        if not re.fullmatch(r'\s*sha256 "[0-9a-f]{64}"\n', sha_line):
            sys.exit(f"{path}:{i + 2}: expected a sha256 line after each url")
        url = url_line.group(2).replace(current, new)
        if url not in hashes:
            hashes[url] = sha256_of(url)
        lines[i] = url_line.group(1) + url + url_line.group(3)
        lines[i + 1] = re.sub(r"[0-9a-f]{64}", hashes[url], sha_line)

    with open(path, "w") as f:
        f.write("".join(lines))
    print(new)


if __name__ == "__main__":
    main()
