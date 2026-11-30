#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.

"""Verify the Markdown documentation: relative links, anchors and the English/Spanish pairs.

    python scripts/docs_check.py

It reads every Markdown file of the repository outside abap/ that git tracks or
would track (committed, staged and new files, minus what .gitignore excludes;
a repository with no commits yet is checked the same way) and fails (exit 1)
when:
  - a relative link points to a file or folder that does not exist,
  - a link to a heading (`page.md#heading`, or `#heading` in the same page)
    names a heading the target page does not have,
  - a page under docs/en has no page with the same path under docs/es, or the
    other way round,
  - an English page and its Spanish page do not have the same number of lines
    (each page is a line-by-line translation of the other, so a different
    count means one of them was changed alone),
  - a file cannot be read as UTF-8, or no Markdown file was found.

Links that start with a scheme (https:, mailto:) are not followed: they point
outside the repository. Links inside fenced code blocks are ignored.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parent.parent
LANGUAGES = ("en", "es")

FENCE = re.compile(r"^(```|~~~).*?^\1", re.MULTILINE | re.DOTALL)
HEADING = re.compile(r"^#{1,6}[ \t]+(.+?)[ \t#]*$", re.MULTILINE)
HTML_ANCHOR = re.compile(r'<a\s+(?:id|name)="([^"]+)"')
LINK = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
SCHEME = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")


def repo_files() -> list[Path]:
    """Every file git tracks or would track, so the answer does not depend on
    whether anything was committed or staged yet. Without git, the folder is
    walked."""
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


def slug(heading: str) -> str:
    """The anchor GitHub gives a heading: lower case, punctuation dropped,
    spaces turned into hyphens."""
    text = re.sub(r"`|\*|_|\[|\]\([^)]*\)", "", heading.strip().lower())
    text = re.sub(r"[^\w\- ]", "", text, flags=re.UNICODE)
    return text.replace(" ", "-")


def anchors(text: str) -> set[str]:
    found: set[str] = set()
    seen: dict[str, int] = {}
    for heading in HEADING.findall(FENCE.sub("", text)):
        base = slug(heading)
        n = seen.get(base, 0)
        seen[base] = n + 1
        found.add(base if n == 0 else f"{base}-{n}")
    found.update(HTML_ANCHOR.findall(text))
    return found


def main() -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    pages = [p for p in repo_files()
             if p.suffix.lower() == ".md" and p.relative_to(ROOT).parts[0] != "abap" and p.is_file()]
    if not pages:
        print("no Markdown file checked")
        return 1

    problems: list[str] = []
    texts: dict[Path, str] = {}
    for page in pages:
        try:
            texts[page] = page.read_bytes().decode("utf-8-sig")
        except UnicodeDecodeError:
            problems.append(f"{page.relative_to(ROOT).as_posix()}: not readable as UTF-8")
    known = {page: anchors(text) for page, text in texts.items()}

    for page, text in texts.items():
        rel = page.relative_to(ROOT).as_posix()
        body = FENCE.sub(lambda m: "\n" * m.group(0).count("\n"), text)
        for n, line in enumerate(body.splitlines(), 1):
            for target in LINK.findall(line):
                if SCHEME.match(target):
                    continue
                path, _, fragment = target.partition("#")
                goal = (page.parent / unquote(path)).resolve() if path else page
                if not goal.exists():
                    problems.append(f"{rel}:{n}: link to a missing file: {target}")
                elif fragment and goal.suffix.lower() == ".md" and goal.is_file():
                    names = known.get(goal)
                    if names is None:
                        try:
                            names = anchors(goal.read_bytes().decode("utf-8-sig"))
                        except UnicodeDecodeError:
                            names = set()
                    if unquote(fragment) not in names:
                        problems.append(f"{rel}:{n}: link to a missing heading: {target}")

    by_language: dict[str, dict[str, Path]] = {lang: {} for lang in LANGUAGES}
    for page in texts:
        parts = page.relative_to(ROOT).parts
        if len(parts) > 2 and parts[0] == "docs" and parts[1] in LANGUAGES:
            by_language[parts[1]]["/".join(parts[2:])] = page
    english, spanish = (by_language[lang] for lang in LANGUAGES)
    for name in sorted(set(english) ^ set(spanish)):
        have, lack = ("en", "es") if name in english else ("es", "en")
        problems.append(f"docs/{have}/{name}: no matching page docs/{lack}/{name}")
    for name in sorted(set(english) & set(spanish)):
        a = len(texts[english[name]].splitlines())
        b = len(texts[spanish[name]].splitlines())
        if a != b:
            problems.append(f"docs/en/{name} has {a} lines, docs/es/{name} has {b}")

    for p in problems:
        print(p)
    if problems:
        print(f"\ndocumentation: {len(problems)} problem(s)")
        return 1
    pairs = len(set(english) & set(spanish))
    print(f"documentation OK — {len(texts)} Markdown files, relative links and headings resolve, "
          f"{pairs} English/Spanish page pairs match")
    return 0


if __name__ == "__main__":
    sys.exit(main())
