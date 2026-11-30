# Third-Party Notices

**Onibex OneConnect Data Modeler V1 for SAP ECC**
Copyright (c) 2026 Onibex, LLC. All rights reserved.

This repository is source-available under [LICENSE](LICENSE) (PolyForm
Strict License 1.0.0 / PolyForm Free Trial License 1.0.0). That license
covers **only Onibex's own material** in this repository, the code under
`abap/` except the third-party code listed below, the documentation under
`docs/`, the scripts under `scripts/`, and the files in the repository root
and under `.github/`.

The ABAP code has no package manager: it pulls in no third-party
dependencies at build or install time, and it runs inside the SAP system
where it is installed. This document lists instead the third-party material
included in the repository and the tools used to check it. Each keeps its
own license or terms, listed below; nothing in `LICENSE` relicenses them.

## ABAP: third-party code (`abap/`)

| Object | Package | Origin and terms |
|---|---|---|
| `ZONRE_ABAPGIT_STANDALONE` | `ZONIBEX_DL` | abapGit 1.121.0 (standalone program), MIT License, Copyright (c) 2014 abapGit Contributors (https://github.com/abapGit/abapGit). Included under the program name `ZONRE_ABAPGIT_STANDALONE`. The MIT copyright and permission notice is kept unchanged at the top of the program. |
| `ZONCL_JSON_DOCUMENT` | `ZONIBEX_DL` | zJSON 0.2.13 (JSON document class), Copyright (C) 2010 Uwe Fetzer + SAP Developer Network members, published under the Terms of use of SAP Code Exchange (source of that version: https://github.com/se38/zJSON/blob/master/branches/NUGG_JSON-0.2.13.nugg). Included under the class name `ZONCL_JSON_DOCUMENT`, together with its dictionary types `ZJSON_KEY_VALUE` (structure) and `ZJSON_KEY_VALUE_T` (table type). `LICENSE` does not apply to it; it keeps the terms under which that version was published. The original copyright notice is kept unchanged in the method `COPYRIGHT`. |

## Tools used with this repository (not included)

| Tool | License | Use |
|---|---|---|
| [@abaplint/cli](https://github.com/abaplint/abaplint) | MIT | ABAP syntax check in CI, downloaded from npm when the job runs. Not included in this repository. |
| [gitleaks](https://github.com/gitleaks/gitleaks) | MIT | Secret scanning in CI, run from its Docker image when the job runs. Not included in this repository. |

## Notes

- Apache Kafka is a trademark of the Apache Software Foundation. SAP, SAP ECC,
  SAP GUI, ABAP and other SAP products and services mentioned herein, as well
  as their respective logos, are trademarks or registered trademarks of SAP SE
  (or an SAP affiliate company) in Germany and other countries. Microsoft and
  Excel are trademarks of the Microsoft group of companies. "Onibex",
  "OneConnect", "Onibex OneConnect", "Onibex OneConnect Data Modeler", and the
  Onibex logos are trademarks of Onibex, LLC. Other product and company names
  mentioned (e.g., GitHub) are trademarks of their respective owners; used for
  identification only. Onibex is an independent company and is not endorsed
  by, sponsored by, or affiliated with the Apache Software Foundation, SAP SE,
  or Microsoft Corporation.

## Closing clause

Third-party components listed in this document keep their own licenses or
terms; nothing in `LICENSE` relicenses them. The Onibex license applies only
to Onibex's own material in this repository, the code under `abap/` except
the third-party code listed above, the documentation under `docs/`, the
scripts under `scripts/`, and the files in the repository root and under
`.github/`.
