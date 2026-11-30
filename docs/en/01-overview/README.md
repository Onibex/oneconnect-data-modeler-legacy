**English** · [Español](../../es/01-overview/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Overview

This page describes what Onibex OneConnect Data Modeler V1 for SAP ECC is, how it works at a high level and what it requires.

## What it is

Onibex OneConnect Data Modeler V1 for SAP ECC is the SAP-side component of OneConnect for SAP ECC systems. It covers phase 1, "Model": it defines which SAP business documents and master data are captured, which tables and fields make up each one, and when they are sent. OneConnect then publishes the data in Apache Kafka® so that other systems can consume it.

The component is delivered as the abapGit package `ZONIBEX_DL`. It was developed and is delivered on SAP_BASIS 7.40.

## How it works

1. **Capture.** A business event in SAP triggers the process. The package supports three ways to capture a document:
   - Workflow events (SWE2): event linkages call a receiver function module when a business object is created, changed or deleted. Change document handlers report deletions.
   - BAdIs and enhancements: implementations for customers, vendors and materials (change pointers), purchase orders, material documents, shipments, deliveries, production orders, pricing conditions, accounting documents and human resources infotypes.
   - Reports: programs started by a user or in background send existing data, by business area and document type or from any table.
2. **Customizing.** The `ZONTA_*` tables define, per business process, change document object and message type, which tables and fields are read, their aliases and the package size. The SM30 dialogs maintain them.
3. **Extraction.** Data is read from the SAP tables, when the event occurs or when a report runs.
4. **Data Lake.** The Data Lake process builds the JSON document of each record, applies the configured aliases and splits the data into packages.
5. **Sending.** The JSON is posted over HTTP to OneConnect through the RFC destination configured in parameter `RFC_DESTINATION`.
6. **Logs.** The result of each send is written to application log object `ZONE_CONNECT` (transaction `SLG1`) and to the connection and extension log tables, which you can display with `ZONT_ONEC_LOG` and `ZONT_LONGLOG`.

```
SAP event                    Onibex Data Modeler V1 (package ZONIBEX_DL)           OneConnect
---------                    -------------------------------------------           ----------
Workflow event        --+--> Customizing (ZONTA_*) --> Extraction --> JSON  --RFC--> Apache Kafka(R)
BAdI / enhancement    --+    (tables, aliases,          (tables)       package  destination
Report                --+     package size)
                                                          |
                                                          +--> Logs (SLG1, ZONTA_LOG_*)
```

## Requirements

- SAP ECC system with SAP_BASIS 7.40, the release on which the package was developed and is delivered.
- abapGit, to import package `ZONIBEX_DL`. The package includes the standalone version `ZONRE_ABAPGIT_STANDALONE`.
- An RFC destination (SM59) of type HTTP to OneConnect.
- Authorization to maintain customizing and workflow in the system. The pages of the [Installation](../02-installation/README.md) section list the steps.

Other versions of the SAP Data Modeler are available from Onibex: contact@onibex.com

← Previous: [Documentation index](../README.md) · Next: [Installation](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Apache Kafka® is a trademark of the Apache Software Foundation. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or the Apache Software Foundation.
