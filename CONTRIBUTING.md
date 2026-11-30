# Contributing to Onibex OneConnect Data Modeler V1 for SAP ECC

**Languages / Idiomas:** [English](#english) · [Español](#español)

## English

### Before you start

This repository is **source-available, not open source**: you can read, study and evaluate the code under [`LICENSE`](LICENSE). Contributions are welcome, and accepting a contribution does not change the license of this repository.

### Issues

Open an issue for a bug, a documentation error or a suggestion. Include the SAP ECC release (SAP_BASIS level), the object or documentation page involved, the steps that lead to the problem, and the message or short dump text. For product support, see [`SUPPORT.md`](SUPPORT.md); for security reports, see [`SECURITY.md`](SECURITY.md) and do not open a public issue.

### Pull requests

1. Fork the repository and create a branch for your change.
2. Keep the abapGit layout intact: one folder per package (`abap/ZONIBEX_DL`) with `.abapgit.xml` and `src/`.
3. Keep each pull request focused on one change, and describe what it does and how you checked it in SAP ECC.
4. Update the documentation in `docs/en` and `docs/es` when behavior changes, keeping both languages aligned.

### How a change is applied

Changes reach SAP ECC through a new import: after a pull request is merged, pull the repository into the target system with abapGit, activate the objects and transport them as usual. For the steps, see [Import with abapGit](docs/en/02-installation/01-import-with-abapgit.md).

### License headers

Each new source file carries the Onibex license header, the same as the existing files, for example in an ABAP program:

```abap
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
```

Third-party code keeps its own license and does not carry this header; see [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md).

### Customer and system data

Never include customer names, system identifiers, hosts, users, client numbers, credentials or transport request numbers in code, documentation, issues or pull requests.

### License of contributions

By submitting a contribution you confirm that you have the right to submit it. Accepting it does not change the license of this repository.

### Trademarks

SAP, SAP ECC and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.

## Español

### Antes de empezar

Este repositorio es **de código disponible (source-available), no de código abierto**: puede leer, estudiar y evaluar el código bajo [`LICENSE`](LICENSE). Las contribuciones son bienvenidas, y aceptar una contribución no cambia la licencia de este repositorio.

### Issues

Abra un issue para un error, una errata de la documentación o una sugerencia. Incluya el release de SAP ECC (nivel de SAP_BASIS), el objeto o la página de documentación involucrada, los pasos que llevan al problema y el texto del mensaje o del dump corto. Para soporte del producto, vea [`SUPPORT.md`](SUPPORT.md); para reportes de seguridad, vea [`SECURITY.md`](SECURITY.md) y no abra un issue público.

### Pull requests

1. Haga un fork del repositorio y cree una rama para su cambio.
2. Mantenga intacta la estructura de abapGit: una carpeta por paquete (`abap/ZONIBEX_DL`) con `.abapgit.xml` y `src/`.
3. Mantenga cada pull request enfocado en un solo cambio, y describa qué hace y cómo lo comprobó en SAP ECC.
4. Actualice la documentación en `docs/en` y `docs/es` cuando cambie el comportamiento, manteniendo ambos idiomas alineados.

### Cómo se aplica un cambio

Los cambios llegan a SAP ECC mediante una nueva importación: tras fusionar un pull request, haga el pull del repositorio en el sistema de destino con abapGit, active los objetos y transpórtelos como de costumbre. Para los pasos, vea [Importación con abapGit](docs/es/02-installation/01-import-with-abapgit.md).

### Cabeceras de licencia

Todo archivo fuente nuevo lleva la cabecera de licencia de Onibex, igual que los archivos existentes, por ejemplo en un programa ABAP:

```abap
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
```

El código de terceros conserva su propia licencia y no lleva esta cabecera; vea [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md).

### Datos de clientes y de sistemas

No incluya nunca nombres de clientes, identificadores de sistema, hosts, usuarios, números de mandante, credenciales ni números de orden de transporte en el código, la documentación, los issues ni los pull requests.

### Licencia de las contribuciones

Al enviar una contribución confirma que tiene derecho a hacerlo. Aceptarla no cambia la licencia de este repositorio.

### Marcas

SAP, SAP ECC y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE.
