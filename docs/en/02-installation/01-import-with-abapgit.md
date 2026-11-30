**English** · [Español](../../es/02-installation/01-import-with-abapgit.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Import with abapGit

This page covers the requirements and the steps to import package `ZONIBEX_DL` into an SAP ECC system with abapGit, and how to check the result.

## Requirements

| Requirement | Detail |
|---|---|
| SAP system | SAP ECC; the package is developed and delivered on SAP_BASIS 7.40. |
| abapGit | abapGit is installed in the target system (for example the developer edition or the standalone program). |
| Authorizations | A user that can create packages and repository objects, activate them and record them in a transport request (typically S_DEVELOP, S_TRANSPRT and S_CTS_ADMI). |
| Package | A package named `ZONIBEX_DL` in the customer namespace, or permission for abapGit to create it. |
| Transport request | A workbench request for the objects, unless the package is local. |

## Repository layout

The package is stored in the repository under `abap/ZONIBEX_DL`. Its `.abapgit.xml` file defines how abapGit reads it:

| Setting | Value |
|---|---|
| `MASTER_LANGUAGE` | `E` (English) |
| `STARTING_FOLDER` | `/src/` |
| `FOLDER_LOGIC` | `PREFIX` |

## Import from a zip file

1. Download the repository as a zip file or clone it, and create a zip file from the contents of the folder `abap/ZONIBEX_DL`. The file `.abapgit.xml` and the folder `src` must be at the root of the zip file.
2. In SAP, start abapGit and choose **New Offline**.
3. Enter `ZONIBEX_DL` as the package and keep the folder logic `Prefix`.
4. In the new repository, choose **Import zip** and select the zip file.
5. Choose **Pull**, review the object list and confirm. Select the transport request when abapGit asks for it.

## Import online

1. In abapGit, choose **New Online** and enter `https://github.com/Onibex/oneconnect-data-modeler-legacy` as the URL of the repository.
2. Enter `ZONIBEX_DL` as the package.
3. The package files are in the folder `abap/ZONIBEX_DL`, not at the root of the repository. In the repository settings, set the starting folder to `/abap/ZONIBEX_DL/src/` and keep the folder logic `Prefix`.
4. Choose **Pull**, review the object list and confirm. Select the transport request when abapGit asks for it.

## Activation

abapGit activates the objects it imports. When the pull ends, abapGit shows the repository with its status. Dictionary objects (domains, data elements, structures, tables, table types and views) are activated before classes, function groups, programs and enhancements. Keep the repository view open until the pull finishes.

## If objects remain inactive

1. In the abapGit repository view, check the list of objects marked as inactive or with errors.
2. In SE80, open the package `ZONIBEX_DL` and use the inactive objects worklist to activate them in a mass activation. Activate Dictionary objects first.
3. Open the objects that still fail in their editor (SE11, SE24, SE37 or SE38) and read the syntax check or activation log. A frequent cause is a standard object that your release does not provide, or a dependency that is activated later in the same pass.
4. Run the pull again after fixing the cause. abapGit only changes the objects that differ.
5. Check the transactions, the enhancement implementations and the maintenance dialogs of the package: they exist after the import, but they work only when the objects they call are active.

When the objects are active, continue with [Post-installation steps](02-post-installation.md).

← Previous: [Installation](README.md) · Next: [Post-installation steps](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
