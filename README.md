![Onibex OneConnect Data Modeler V1 for SAP ECC: ABAP source code that captures SAP ECC business documents and sends them to OneConnect](docs/images/oneconnect-banner.png)

# Onibex OneConnect Data Modeler V1 for SAP ECC — ABAP source code (abapGit)

> **A visual, low-code tool installed directly inside your SAP system.** Phase 1 (Model) of OneConnect, the real-time data bridge for SAP, for SAP ECC.

_Keywords:_ SAP ECC, ABAP, abapGit, OneConnect, SAP Data Modeler, Apache Kafka®, data integration, source-available

**Languages / Idiomas:** [English](#english) · [Español](#español)

**[Quick start](#quick-start)** · **[Documentation](docs/en/README.md)** · **[Contents](#whats-in-this-repository)** · **[FAQ](#faq)** · **[Support](SUPPORT.md)**

[![Source-available: PolyForm Strict or Free Trial](https://img.shields.io/badge/licence-PolyForm%20Strict%20%7C%20Free%20Trial-6f42c1.svg)](LICENSE) [![Version: 1.0.0](https://img.shields.io/badge/version-1.0.0-2f6feb.svg)](CHANGELOG.md) [![SAP ECC: SAP_BASIS 7.40](https://img.shields.io/badge/SAP%20ECC-SAP__BASIS%207.40-0a6ed1.svg)](#requirements) [![Languages: EN | ES](https://img.shields.io/badge/Languages-EN%20%7C%20ES-blue.svg)](docs/en/README.md) [![Commercial license available](https://img.shields.io/badge/Commercial_license-available-orange.svg)](COMMERCIAL-LICENSE.md)

This repository holds the ABAP source code of **Onibex OneConnect Data Modeler V1 for SAP ECC**, in the native abapGit format, together with its documentation in **English and Spanish**.

---

## English

### What is this?

The SAP Data Modeler is **Phase 1 (Model)** of Onibex OneConnect: it runs inside your SAP system and decides which data leaves it. This version, **V1 for SAP ECC**, captures SAP ECC business documents through workflow events and enhancements, reads existing data with reports, and sends it to OneConnect. It also includes a Data Lake that stores the captured data in tables of its own (`ZONTA_DATA_LAKE`, `ZONTA_DL_*`), maintained with transaction `ZONT_DATALAKE`.

From there, OneConnect delivers the data to its destinations, streaming it through Apache Kafka® topics. How the three phases of OneConnect fit together is described in [Onibex OneConnect documentation](https://github.com/Onibex/oneconnect-docs).

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: BW extractors (foreground, background and delta runs, and the extractor checker), the automatic sending of sales orders, deliveries and billing documents through output determination, the OneConnect configuration menu, the visual editor of table joins, and the loading of field aliases from Excel. For the complete product, contact contact@onibex.com.

### What's in this repository

| Package | Description | Objects |
|---|---|---|
| [`abap/ZONIBEX_DL`](abap/ZONIBEX_DL) | Onibex OneConnect Data Modeler V1 for SAP ECC: capture of business documents and Data Lake. Includes 18 function modules. | 264 development objects |

The package is stored in the abapGit folder layout (`.abapgit.xml` plus `src/`), so it can be imported into SAP ECC without any transformation. The 264 objects are: 54 programs, 48 data elements, 44 table types, 34 tables and structures, 21 transactions, 15 classes, 16 maintenance and transport object definitions, 6 function groups, 7 domains, 6 BAdI implementations, 5 enhancement implementations, 4 ICF services, and 1 each of view, type group, business object type and message class. The object list is in the [object list](docs/en/04-reference/02-object-list.md).

### Requirements

- SAP ECC, developed and delivered on SAP_BASIS 7.40. Other releases are not covered by this documentation.
- [abapGit](https://abapgit.org) in the target system to import the package.
- Authorization to create repository objects and a transport request in the target system.

### Quick start

1. Install abapGit in your SAP ECC system.
2. Create an abapGit repository for this GitHub repository, with package `ZONIBEX_DL` and the starting folder `/src/` from `abap/ZONIBEX_DL/.abapgit.xml`.
3. Pull the package and activate the objects.
4. Follow the post-installation steps.

The detailed steps are in [Import with abapGit](docs/en/02-installation/01-import-with-abapgit.md) and [Post-installation steps](docs/en/02-installation/02-post-installation.md).

### Where to start

| You are… | Start here |
|---|---|
| New to the product | [Overview](docs/en/01-overview/README.md) |
| Installing it in SAP ECC | [Installation](docs/en/02-installation/README.md) |
| Using it day to day | [User manuals](docs/en/03-user-manuals/README.md) |
| Looking for a program, table or transaction | [Reference](docs/en/04-reference/README.md) |
| Evaluating the license | [License](#license) and [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md) |

### FAQ

**Is this open source?** No. Source-available. You can read, study and evaluate the code under the terms of [`LICENSE`](LICENSE); production or any other commercial use requires a commercial license.

**Can I use it in production?** Production use requires a commercial license from Onibex: contact@onibex.com.

**Which SAP release does it run on?** It is developed and delivered on SAP ECC with SAP_BASIS 7.40.

**Does it include abapGit?** The package contains a copy of abapGit as the program `ZONRE_ABAPGIT_STANDALONE`, which keeps its own MIT license; see [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md).

**Where do I report a problem?** See [`SUPPORT.md`](SUPPORT.md). Security issues go through [`SECURITY.md`](SECURITY.md).

**Are other versions available?** Other versions of the SAP Data Modeler are available from Onibex: contact@onibex.com.

### Related solutions

- [Onibex OneConnect documentation](https://github.com/Onibex/oneconnect-docs): the three phases of OneConnect and the SAP Data Modeler manuals.
- [Onibex eCommerce 360° documentation](https://github.com/Onibex/ecommerce-docs): the B2B/B2C eCommerce platform for SAP ERP.
- [Onibex Agentic Semantic Knowledge (ASK)](https://github.com/Onibex/agentic-semantic-knowledge-ask): plain-language questions answered with governed SQL.
- [Onibex Help Center](https://help.onibex.com): product help articles.

### About Onibex

[Onibex](https://onibex.com) builds integration products for SAP. General inquiries and licensing: contact@onibex.com. Support: support@onibex.com.

### License

**Source-available, not open source.** Licensed under
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** OR
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, at your
option: noncommercial use, research, evaluation and personal study are permitted indefinitely
under Strict, or you can evaluate the software for your business for **less than 32 consecutive
calendar days** under Free Trial. Production or any other commercial use requires a commercial
license from [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): the full terms.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): production and commercial use.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): third-party components and their licenses.

Commercial license available: contact@onibex.com

### Contributing and support

Issues and pull requests are welcome; read [`CONTRIBUTING.md`](CONTRIBUTING.md) first. For help, see [`SUPPORT.md`](SUPPORT.md). To report a vulnerability, see [`SECURITY.md`](SECURITY.md).

### Trademarks

SAP, SAP ECC and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Apache Kafka® is a trademark of the Apache Software Foundation. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or the Apache Software Foundation.

### Citation

To cite this software, use [`CITATION.cff`](CITATION.cff).

---

## Español

### ¿Qué es?

El SAP Data Modeler es la **Fase 1 (Model)** de Onibex OneConnect: se ejecuta dentro de su sistema SAP y decide qué datos salen de él. Esta versión, **V1 for SAP ECC**, captura documentos de negocio de SAP ECC mediante eventos de workflow y ampliaciones, lee datos existentes con reportes y los envía a OneConnect. También incluye un Data Lake que guarda los datos capturados en tablas propias (`ZONTA_DATA_LAKE`, `ZONTA_DL_*`), que se mantienen con la transacción `ZONT_DATALAKE`.

Desde ahí, OneConnect entrega los datos a sus destinos y los transmite mediante tópicos de Apache Kafka®. Cómo se combinan las tres fases de OneConnect se describe en la [documentación de Onibex OneConnect](https://github.com/Onibex/oneconnect-docs).

**Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: los extractores de BW (ejecución en primer plano, en segundo plano y delta, y el verificador de extractores), el envío automático de pedidos de venta, entregas y facturas mediante la determinación de salidas, el menú de configuración de OneConnect, el editor visual de uniones de tablas y la carga de alias de campos desde Excel. Para el producto completo, escriba a contact@onibex.com.

### Qué contiene este repositorio

| Paquete | Descripción | Objetos |
|---|---|---|
| [`abap/ZONIBEX_DL`](abap/ZONIBEX_DL) | Onibex OneConnect Data Modeler V1 for SAP ECC: captura de documentos de negocio y Data Lake. Incluye 18 módulos de función. | 264 objetos de desarrollo |

El paquete se guarda con la estructura de carpetas de abapGit (`.abapgit.xml` más `src/`), de modo que se puede importar a SAP ECC sin transformarlo. Los 264 objetos son: 54 programas, 48 elementos de datos, 44 tipos de tabla, 34 tablas y estructuras, 21 transacciones, 15 clases, 16 definiciones de objetos de mantenimiento y transporte, 6 grupos de funciones, 7 dominios, 6 implementaciones de BAdI, 5 implementaciones de ampliación, 4 servicios ICF y 1 de cada uno de vista, grupo de tipos, tipo de objeto de negocio y clase de mensajes. La lista de objetos está en la [lista de objetos](docs/es/04-reference/02-object-list.md).

### Requisitos

- SAP ECC, desarrollado y entregado en SAP_BASIS 7.40. Otros releases no están cubiertos por esta documentación.
- [abapGit](https://abapgit.org) en el sistema de destino para importar el paquete.
- Autorización para crear objetos de repositorio y una orden de transporte en el sistema de destino.

### Inicio rápido

1. Instale abapGit en su sistema SAP ECC.
2. Cree un repositorio de abapGit para este repositorio de GitHub, con el paquete `ZONIBEX_DL` y la carpeta inicial `/src/` de `abap/ZONIBEX_DL/.abapgit.xml`.
3. Haga el pull del paquete y active los objetos.
4. Siga los pasos posteriores a la instalación.

Los pasos detallados están en [Importación con abapGit](docs/es/02-installation/01-import-with-abapgit.md) y [Pasos posteriores a la instalación](docs/es/02-installation/02-post-installation.md).

### Dónde empezar

| Usted es… | Empiece aquí |
|---|---|
| Nuevo en el producto | [Visión general](docs/es/01-overview/README.md) |
| Lo va a instalar en SAP ECC | [Instalación](docs/es/02-installation/README.md) |
| Lo usa a diario | [Manuales de usuario](docs/es/03-user-manuals/README.md) |
| Busca un programa, tabla o transacción | [Referencia](docs/es/04-reference/README.md) |
| Evalúa la licencia | [Licencia](#licencia) y [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md) |

### Preguntas frecuentes

**¿Es de código abierto?** No. Es de código disponible (source-available). Puede leer, estudiar y evaluar el código bajo los términos de [`LICENSE`](LICENSE); el uso en producción o cualquier otro uso comercial requiere una licencia comercial.

**¿Puedo usarlo en producción?** El uso en producción requiere una licencia comercial de Onibex: contact@onibex.com.

**¿En qué release de SAP funciona?** Está desarrollado y entregado en SAP ECC con SAP_BASIS 7.40.

**¿Incluye abapGit?** El paquete contiene una copia de abapGit como programa `ZONRE_ABAPGIT_STANDALONE`, que conserva su propia licencia MIT; vea [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md).

**¿Dónde reporto un problema?** Vea [`SUPPORT.md`](SUPPORT.md). Los problemas de seguridad se reportan según [`SECURITY.md`](SECURITY.md).

**¿Hay otras versiones?** Otras versiones del SAP Data Modeler están disponibles con Onibex: contact@onibex.com.

### Soluciones relacionadas

- [Documentación de Onibex OneConnect](https://github.com/Onibex/oneconnect-docs): las tres fases de OneConnect y los manuales del SAP Data Modeler.
- [Documentación de Onibex eCommerce 360°](https://github.com/Onibex/ecommerce-docs): la plataforma de eCommerce B2B/B2C para SAP ERP.
- [Onibex Agentic Semantic Knowledge (ASK)](https://github.com/Onibex/agentic-semantic-knowledge-ask): preguntas en lenguaje natural respondidas con SQL gobernado.
- [Centro de ayuda de Onibex](https://help.onibex.com): artículos de ayuda de los productos.

### Acerca de Onibex

[Onibex](https://onibex.com) desarrolla productos de integración para SAP. Consultas generales y licenciamiento: contact@onibex.com. Soporte: support@onibex.com.

### Licencia

**Código disponible (source-available), no de código abierto.** Licenciado bajo
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** O
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, a su
elección: el uso no comercial, la investigación, la evaluación y el estudio personal se permiten
sin límite de tiempo bajo Strict, o puede evaluar el software para su empresa durante **menos de
32 días calendario consecutivos** bajo Free Trial. El uso en producción o cualquier otro uso
comercial requiere una licencia comercial de [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): los términos completos (en inglés).
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): uso en producción y comercial.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): componentes de terceros y sus licencias.

Licencia comercial disponible: contact@onibex.com

### Contribuciones y soporte

Se aceptan issues y pull requests; lea primero [`CONTRIBUTING.md`](CONTRIBUTING.md). Para recibir ayuda, vea [`SUPPORT.md`](SUPPORT.md). Para reportar una vulnerabilidad, vea [`SECURITY.md`](SECURITY.md).

### Marcas

SAP, SAP ECC y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Apache Kafka® es una marca comercial de la Apache Software Foundation. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE ni a la Apache Software Foundation.

### Cita

Para citar este software, use [`CITATION.cff`](CITATION.cff).
