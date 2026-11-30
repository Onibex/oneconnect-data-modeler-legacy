## Summary

Why this change is needed, and what changes for the people who install or use the Data Modeler V1.

## Scope

- [ ] ABAP objects under `abap/` (package `ZONIBEX_DL`)
- [ ] Documentation under `docs/` (English and Spanish)
- [ ] Repository files (README, CI, templates, scripts)

## ABAP objects

- [ ] Changed and activated in an SAP system, then exported with abapGit in English (`.abapgit.xml` plus `src/`, never a `.zip`).
- [ ] Keeps to ABAP 7.02 syntax.
- [ ] No customer names, system IDs, clients, hosts, users or credentials in code, texts or comments.

## Documentation

- [ ] Updated in English and in Spanish, with the same lines on both sides.
- [ ] Nothing documented changes with this pull request.

## Checks run

State what you ran and the result.

- [ ] `npx --yes @abaplint/cli@2.120.70 .github/abaplint.json`
- [ ] `python scripts/license_headers.py --check`, `python scripts/xml_provenance.py`, `python scripts/content_check.py`, `python scripts/docs_check.py`
- [ ] Activated and run in an SAP system: …
