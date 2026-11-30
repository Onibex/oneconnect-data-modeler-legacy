**English** · [Español](../../es/04-reference/01-zonibex-dl.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Package ZONIBEX_DL

This page describes the purpose of package `ZONIBEX_DL`, its functional areas, entry points, tables, the SAP standard objects that it uses and what it needs from outside the package.

## Purpose

Package `ZONIBEX_DL` contains the SAP-side code of Onibex OneConnect Data Modeler V1 for SAP ECC. It captures SAP business documents and master data, reads the tables and fields that the customizing defines, builds JSON documents and sends them over HTTP to OneConnect through an RFC destination. It also contains the alias management, the customizing screens and the log display.

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: BW extractors (foreground, background and delta runs, and the extractor checker), the automatic sending of sales orders, deliveries and billing documents through output determination, the OneConnect configuration menu, the visual editor of table joins, and the loading of field aliases from Excel. For the complete product, contact contact@onibex.com.

## Functional areas

- **Sending to OneConnect.** Function group `ZONFG_DATA_LAKE` holds the entry points of the process: `ZONFM_ONE_CONNECT` (remote-enabled main entry), `ZONFM_ONE_CONNECT_COMMIT` and `ZONFM_ONE_CONNECT_MATERIAL` (update-task variants) and `ZONFM_SEND_CUSTOMTABLE_OC` (sends an internal table). Class `ZONCL_ONECONNECT_PROCESS` reads the customizing, selects and prepares the data and writes the logs. Class `ZONCL_JSON_DOCUMENT` builds the JSON and posts it over HTTP. The reports `ZONRE_ONI_HIST_SPL` (by business area and document type), `ZONRE_ONI_HIST_SPL_HR` (human resources) and `ZONRE_SEND_CUSTOM_TABLE2` (any table) send existing data.
- **Output processing.** `ZONFM_JSON_ONEC` reads an output (NAST) record and sends the related document. Include `ZON_NASTEDF0` holds routine `JSON_SEND`, which calls it. The processing program of the output types is not part of this repository. `ZONRE_OUTPUT_RELEASE` releases pending output records of selected sales documents.
- **Enhancements.** BAdI implementations and enhancements capture changes at their source: change pointers of customers, vendors and materials (`ZCL_IM_ONBI_BDCP_BEFORE_WR`), purchase orders (`ZCL_IM_ONBI_PURCHDOC_POST`), customers (`ZONCL_CUSTOMER_ADD_DATA`), material documents (`ZONCL_IM_MB_DOCUMENT_BADI`), shipments (`ZONCL_IM_ONBA_LE_SHIPMENT`), production orders (`ZONCL_WORKORDER_UPDATE`), human resources infotypes (`ZONCL_IM_ONIM_HRBAS00INFTY`, `ZONCL_IM_ONIM_HRPAD00INFTY`), deliveries (`ZON_EI_LIEFERUNG_DELETE`) and posted accounting documents (`ZONFM_INTERFACE_00001110`).
- **Workflow events.** `ZONFM_ONEC_DEL_ANY` is a change document handler that forwards deletions to `ZONFM_ONE_DELETE_GENERAL`. Business object type `ZBUSBOM` defines bills of material with the events `CREATED`, `CHANGED` and `DELETED`.
- **Configuration.** Module pool `ZONPG_ONEC_CUSTOMIZING` and program `ZONRE_DATALAKE` open the customizing tables and SM59. Function groups `ZONFG_DL_COLUMNS`, `ZONFG_DL_PARAM` and `ZONFG_KDOC` hold generated maintenance dialogs. `ZONRE_ONEC_FILLT` loads default entries into the customizing tables.
- **Alias management.** `ZONRE_ONE_FILL_ALIAS` fills the table aliases and `ZONRE_DELETE_COLUMNS` removes column entries of fields that do not exist in the installed SAP release.
- **Monitoring and logs.** `ZONRE_ONI_DISPLAY_LOG` shows the application log, `ZONRE_ONI_DISP_LONG_LOG` shows the detailed execution log and `ZONRE_DELETE_LOGS` deletes log entries by age. Message class `ZON_CL_DL` holds the messages of the process.
- **Extractor customizing.** `ZONRE_ONE_EXT_FILTERS` marks fields of BW extractors as selectable filters, and tables `ZONTA_CUST_DLEXT`, `ZONTA_DL_EXTKEY` and `ZONTA_DL_EXTFILT` hold the customizing of the extractors. The programs that run the extractors are not part of this repository.
- **Utilities.** Type pool `ZONEC` and class `ZONCL_ONECONNECT_VALUES` hold shared types and constants. `ZONRE_ABAPGIT_STANDALONE` is the standalone version of abapGit.

## Entry points

| Transaction or program | Purpose |
|---|---|
| `ZONT_ONEC_CUS` | Opens the OneConnect customizing screens (`ZONPG_ONEC_CUSTOMIZING`). |
| `ZONT_DATALAKE` | Opens the access to the RFC destinations and the Data Lake customizing tables (`ZONRE_DATALAKE`). |
| `ZONT_DATALAKE_V`, `ZONT_DATALAKE_T`, `ZONT_DATALAKE_O` | Open the maintenance of `ZONTA_CUST_DL`, `ZONTA_DATA_LAKE` and `ZONTA_OBJ_DL`. |
| `ZONT_DATALAKE_A`, `ZONT_DATALAKE_C` | Open the maintenance of the table aliases (`ZONTA_DL_ALIAS`) and field aliases (`ZONTA_DL_COLUMNS`). |
| `ZONT_DATALAKE_E`, `ZONT_DATALAKE_F`, `ZONT_DATALAKE_M` | Open the maintenance of the extractor keys (`ZONTA_DL_EXTKEY`), filters (`ZONTA_DL_EXTFILT`) and main customizing (`ZONTA_CUST_DLEXT`). |
| `ZONT_DATALAKE_K` | Opens the maintenance of the parameters (`ZONTA_DL_PARAM`). |
| `ZONT_ONEC_FILLT` | Loads default entries into the OneConnect customizing tables (`ZONRE_ONEC_FILLT`). |
| `ZONT_ALIAS` | Fills the table aliases (`ZONRE_ONE_FILL_ALIAS`). |
| `ZONT_HIST_DL` | Extracts transactional or master data by business area and document type and sends it to OneConnect (`ZONRE_ONI_HIST_SPL`). |
| `ZONT_HIST_DL_HR` | Extracts human resources data and sends it to OneConnect (`ZONRE_ONI_HIST_SPL_HR`). |
| `ZONT_ANY_TABLE` | Sends the content of any table to OneConnect (`ZONRE_SEND_CUSTOM_TABLE`). |
| `ZONT_BWE_ADDF` | Marks BW extractor fields as selectable filters (`ZONRE_ONE_EXT_FILTERS`). |
| `ZONE_CONECT_SOLUTION` | Opens the launcher for the transactional and master data sending (`ZONIN_EXT_ONE_CONNECT`). |
| `ZONT_ONEC_LOG` | Displays the OneConnect application log (`ZONRE_ONI_DISPLAY_LOG`). |
| `ZONT_LONGLOG` | Displays the detailed execution log (`ZONRE_ONI_DISP_LONG_LOG`). |
| `ZONTR_DELETELOG` | Deletes log entries by age (`ZONRE_DELETE_LOGS`). |
| `ZONRE_DELETE_COLUMNS`, `ZONRE_OUTPUT_RELEASE` | Reports that you start with `SE38` or schedule as background jobs. |

## Tables

| Table | Role | Kind |
|---|---|---|
| `ZONTA_CUST_DL` | Per business process, change document object and message type: event ID activation, records per package, lock-check retries, wait seconds and log retention days. Maintained with SM30; read by the send process. | Configuration |
| `ZONTA_CUST_DLEXT` | Number of records per package for each extractor. Maintained with SM30. | Configuration |
| `ZONTA_DATA_LAKE` | Tables and fields to send for each change document object and message type, with priority, last update date, last sync date and sync flag. Maintained with SM30; the send process updates it. | Configuration |
| `ZONTA_DL_ALIAS` | Alias name for each table sent. Maintained with SM30 and filled by the alias fill reports; read when aliases are applied to the output. | Configuration |
| `ZONTA_DL_COLUMNS` | Alias for each field of each table sent. Maintained with SM30, filled by the alias fill report, and read when building the output. | Configuration |
| `ZONTA_DL_EXTFILT` | Filter fields and their parameter type for each extractor. Maintained with SM30. | Configuration |
| `ZONTA_DL_EXTKEY` | Key fields for each extractor. Maintained with SM30. | Configuration |
| `ZONTA_DL_MKEY` | Main key fields of each table for a change document object. Maintained through its SM30 maintenance view. | Configuration |
| `ZONTA_DL_ORGST` | Query text for each table name (organizational structure selection). Maintained through its SM30 maintenance view. | Configuration |
| `ZONTA_DL_PARAM` | General parameters in variable-table form (name, type, number, sign, option, low, high). Code reads `USE_ALIAS`, `RFC_DESTINATION` and several partner and price-condition parameters. Maintained with SM30. | Configuration |
| `ZONTA_KDOC_CUST` | Document hierarchy for the KDOC format, per change document object and message type: level, table, parent flag, parent table, primary and secondary key. Read by the send process. | Configuration |
| `ZONTA_OBJ_DL` | Change document objects with their business process, data type and description. Maintained with SM30 and filled by the fill report; read by the send process and the customizing screens. | Configuration |
| `ZONTA_ALIAS_FULL` | Join of the field alias table and the table alias table, so each field alias is shown with its table alias. Maintained with SM30/SE54 through the maintenance object `ZONTA_ALIAS_FULLV`. | Configuration (view) |
| `ZONTA_LOG_CON` | Connection log: start and end connection time for each process execution (date, time, change document object, message type). Written by the send process; deleted by the log deletion report; shown in the long log report. | Log |
| `ZONTA_LOG_EXT` | Extension log: one message per sent record (table, key, message type, ID, number, text, return code and response). Written by the send process; deleted by the log deletion report; shown in the long log report. | Log |
| `ZVBAK` | Work table of document totals (document number, net value, net price, gross weight, tax amount) used as line type of the totals table in the send process. | Work table (used as a type) |

## SAP standard objects used

| SAP object | Type | How the package uses it |
|---|---|---|
| `BDCP_BEFORE_WRITE` | BAdI | Sends the material, customer or address behind change pointers of message types `MATMAS`, `DEBMAS`, `DEBMAS2`, `ADR3MAS` and `ADRMAS`. |
| `ME_PURCHDOC_POSTED` | BAdI | Sends the posted purchase order, or the request for quotation. |
| `CUSTOMER_ADD_DATA` | BAdI | Sends the saved customer and raises event `CREATED` or `CHANGED` of business object `BUS1006`. |
| `MB_DOCUMENT_BADI` | BAdI | Sends each material document. |
| `BADI_LE_SHIPMENT` | BAdI | Sends deleted shipment header and item keys as deletions. |
| `HRBAS00INFTY`, `HRPAD00INFTY` | BAdIs | Send organizational management and personnel administration infotype records. |
| `WORKORDER_UPDATE` | BAdI | Sends the production order of the order header. |
| `SD_COND_SAVE_A`, `IDOC_CREATION_CHECK` | BAdIs | Implementations provided as extension points for condition saving and IDoc data checks. |
| `LIEFERUNG_WRITE_DOCUMENT` (function group `V50F`) | Enhancement hook | Reports delivery deletions to `ZONFM_ONE_DELETE_GENERAL`. |
| `ZPDL`, `ZDDL`, `ZFDL`, `ZTDL`, `ZODL`, `ZME1` | Output types (NAST) | Map each output type to the document that `ZONFM_JSON_ONEC` sends: sales order, delivery, billing document, shipment, purchase order and goods movement. |
| `BUS1006` and other business object types | BOR object types | Events raised or received through the event linkages (SWE2). |
| `SWE_EVENT_CREATE` | Function module | Raises business object events. |
| `TRFC_SET_QIN_PROPERTIES` | Function module | Sets a named inbound queue before the background send, so sends of one document run in order. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE` | Function modules | Write the application log. |
| `DDIF_FIELDINFO_GET` | Function module | Reads the field metadata of the tables sent. |
| `RFC_READ_HTTP_DESTINATION`, `CL_HTTP_CLIENT` | Function module and class | Read the connection data and post the JSON to the destination. |
| `KNA1`, `BUT000`, `BUT020` | Tables | Resolve customer, business partner and address numbers. |
| `VTTK`, `VTTP`, `LIKP`, `LIPS`, `VBFA` | Tables | Shipment and delivery data. |
| `FRE_DB_SO_CHG_POINTER_WRITE`, `CL_FRE_SWITCH_CHECK` | SAP Forecasting and Replenishment | Write sales order change pointers when the function is active. |

## Dependencies outside the package

- Function modules `ZONFM_QUEUE_MANAGER`, `ZONFM_BUS2032_FROM_LIKP` and `ZONFM_COND_PRICE` are the receiver function modules of the workflow event linkages. They must exist in the system. See [Post-installation steps](../02-installation/02-post-installation.md).
- Custom business object types whose names start with `Z` are used by the event linkages and must exist in the system.
- Function module `ZSDMF_UPD_FIN_TRANSPORTE` is called by the remote-enabled module that sets the start or end date of a shipment. It must exist in the system.
- The application log object `ZONE_CONNECT` and the RFC destination are customizing and are created in each system.

## Related manuals

The user manuals describe how to configure and operate the functions of this package. See [User manuals](../03-user-manuals/README.md).

For the development objects of the package, see [Object list of package ZONIBEX_DL](02-object-list.md).

← Previous: [Reference](README.md) · Next: [Object list of package ZONIBEX_DL](02-object-list.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
