#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.

"""Verify that no file names a system, a host, a person's mailbox or a user.

    python scripts/content_check.py            check every file of the repository
    python scripts/content_check.py FILE ...   check only these files

The code is meant to be imported into any SAP system, and the documentation to
be read by anyone, so neither may carry details of the systems it came from.
This check reads every text file that git tracks or would track (committed,
staged and new files, minus what .gitignore excludes; a repository with no
commits yet is checked the same way) and fails (exit 1) on:
  - an IPv4 address,
  - a URL to the local machine (localhost or the loopback address), or a URL
    with an explicit port,
  - a host name in a private domain (.local, .corp, .internal, .lan, .intranet),
  - a Windows network path (\\\\server\\share) or a local drive path (C:\\...),
  - an e-mail address outside onibex.com,
  - a comparison of the system ID, the client or the user name (the fields
    sysid, mandt and uname of structure sy) with a literal,
  - a breakpoint for a named user (`BREAK <user>`),
or when a file cannot be read as UTF-8 or an explicit path does not exist.

The third-party code listed in THIRD-PARTY-NOTICES.md is kept as published by
its authors and is not checked (see `THIRD_PARTY`). Images and other binary
files are not read.
"""

from __future__ import annotations

import fnmatch
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Kept as its authors published it; listed in THIRD-PARTY-NOTICES.md.
THIRD_PARTY = [
    "abap/*/zonre_abapgit_standalone.prog.*",   # abapGit standalone, MIT
    "abap/*/zoncl_json_document.clas.*",        # zJSON
]
BINARY = {".png", ".jpg", ".jpeg", ".gif", ".ico", ".pdf", ".zip"}
OWN_MAIL_DOMAIN = "onibex.com"

OCTET = r"(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)"
RULES = [
    ("IPv4 address", re.compile(rf"(?<![\w.]){OCTET}(?:\.{OCTET}){{3}}(?![\w.])")),
    ("URL to the local machine", re.compile(r"\b[a-z][a-z0-9+.-]*://(?:localhost|127\.0\.0\.1)\b", re.I)),
    ("URL with an explicit port", re.compile(r"\b[a-z][a-z0-9+.-]*://[^\s/'\"<>()]+:\d+", re.I)),
    ("host in a private domain", re.compile(r"\b[a-z0-9-]+(?:\.[a-z0-9-]+)*\.(?:local|corp|internal|lan|intranet)\b(?![.\w-])", re.I)),
    ("network path", re.compile(r"\\\\[a-z0-9_.-]+\\[a-z0-9_$.-]+", re.I)),
    ("local drive path", re.compile(r"(?<![\w])[a-z]:\\[a-z0-9_]", re.I)),
    ("comparison of sy-sysid, sy-mandt or sy-uname with a literal",
     re.compile(r"\bsy-(?:sysid|mandt|uname)\s*(?:=|<>|eq|ne)\s*['`]", re.I)),
    ("breakpoint for a named user", re.compile(r"^\s*break\s+[a-z0-9_]+\s*\.", re.I | re.M)),
]
MAIL = re.compile(r"\b[A-Za-z0-9._%+-]+@([A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,})\b")


def repo_files() -> list[Path]:
    """Every file git tracks or would track. Without git, the folder is walked."""
    try:
        out = subprocess.run(
            ["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard"],
            cwd=ROOT, capture_output=True, check=True,
        ).stdout.decode("utf-8")
        return sorted({ROOT / p for p in out.split("\0") if p})
    except (OSError, subprocess.CalledProcessError):
        found = []
        for root, dirs, names in os.walk(ROOT):
            dirs[:] = sorted(d for d in dirs if d != ".git")
            found.extend(Path(root) / n for n in sorted(names))
        return found


def third_party(path: Path) -> bool:
    try:
        rel = path.relative_to(ROOT).as_posix()
    except ValueError:
        return False
    return any(fnmatch.fnmatchcase(rel, pattern) for pattern in THIRD_PARTY)


def show(path: Path) -> str:
    try:
        return path.relative_to(ROOT).as_posix()
    except ValueError:
        return str(path)


def check_file(path: Path) -> list[str]:
    try:
        text = path.read_bytes().decode("utf-8-sig")
    except UnicodeDecodeError:
        return [f"{show(path)}: not readable as UTF-8"]
    problems = []
    for n, line in enumerate(text.splitlines(), 1):
        for title, rule in RULES:
            if rule.search(line):
                problems.append(f"{show(path)}:{n}: {title}")
        for domain in MAIL.findall(line):
            low = domain.lower()
            if low != OWN_MAIL_DOMAIN and not low.endswith("." + OWN_MAIL_DOMAIN):
                problems.append(f"{show(path)}:{n}: e-mail address outside {OWN_MAIL_DOMAIN}")
    return problems


def main(argv: list[str]) -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    if argv:
        files = [Path(a).resolve() for a in argv]
        missing = [f for f in files if not f.is_file()]
        if missing:
            for f in missing:
                print(f"{f}: no such file")
            return 1
    else:
        files = [f for f in repo_files() if f.is_file() and not third_party(f)]
    files = [f for f in files if f.suffix.lower() not in BINARY]
    if not files:
        print("no file checked")
        return 1
    problems = [p for f in files for p in check_file(f)]
    for p in problems[:200]:
        print(p)
    if len(problems) > 200:
        print(f"... and {len(problems) - 200} more")
    if problems:
        print(f"\ncontent: {len(problems)} problem(s). Replace the value with a placeholder "
              "or a customizing entry before it reaches the repository.")
        return 1
    print(f"content OK — {len(files)} text files, no addresses, hosts, paths, outside mailboxes "
          "or system-specific literals")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
