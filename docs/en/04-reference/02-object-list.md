**English** · [Español](../../es/04-reference/02-object-list.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Object list of package ZONIBEX_DL

Development objects of the `ZONIBEX_DL` package as delivered in the [`abap/ZONIBEX_DL`](../../../abap/ZONIBEX_DL) folder, grouped by object type, with the SAP short text of each object and its function. Function modules are listed with their function group.

The package contains **264 development objects** and **18 function modules**.

Third-party code is described in [Third-party notices](../../../THIRD-PARTY-NOTICES.md).

| Object type | Objects |
|---|---:|
| [Programs and includes](#programs-and-includes) | 54 |
| [Transactions](#transactions) | 21 |
| [Function groups](#function-groups) | 6 |
| [Classes](#classes) | 15 |
| [Enhancement implementations](#enhancement-implementations) | 5 |
| [BAdI implementations](#badi-implementations) | 6 |
| [Business object types](#business-object-types) | 1 |
| [ICF services](#icf-services) | 4 |
| [Message classes](#message-classes) | 1 |
| [Tables and structures](#tables-and-structures) | 34 |
| [Views](#views) | 1 |
| [Table maintenance objects](#table-maintenance-objects) | 16 |
| [Table types](#table-types) | 44 |
| [Data elements](#data-elements) | 48 |
| [Domains](#domains) | 7 |
| [Type groups](#type-groups) | 1 |
| [Function modules](#function-modules) | 18 |

## Programs and includes

| Object | SAP short text | Function |
|---|---|---|
| `ZBUSBOM` |  | Subroutine pool defining a business object keyed by bill of material category and bill of material number. |
| `ZON_NASTEDF0` |  | Include with the JSON_SEND routine that passes an output (NAST) record to function module ZONFM_JSON_ONEC for sending. The processing program that includes it is not part of this repository. |
| `ZONIN_DL_IDOC_F01` |  | Include with forms SEND_INFO and SEND_IDOC for sending information by IDoc; SEND_IDOC has no statements. |
| `ZONIN_DL_IDOC_TOP` |  | Top include for the IDoc sending forms; it contains no declarations. |
| `ZONIN_EXT_ONE_CONNECT` |  | Module pool with a launcher screen that opens the transactional and master data sending program (ZONT_HIST_DL). |
| `ZONIN_EXT_ONE_CONNECT_STATUO01` |  | Include of module pool ZONIN_EXT_ONE_CONNECT that sets the GUI status of screen 0100. |
| `ZONIN_EXT_ONE_CONNECT_USER_I01` |  | Include of module pool ZONIN_EXT_ONE_CONNECT that handles screen 0100 commands and calls transaction ZONT_HIST_DL. |
| `ZONIN_ONE_FILL_ALIAS_FORM` |  | Include of ZONRE_ONE_FILL_ALIAS with the selection screen handling and the routine that fills the alias table. |
| `ZONIN_ONE_FILL_ALIAS_SEL` |  | Include of ZONRE_ONE_FILL_ALIAS with the selection screen: all or selected tables, short or medium names and a simulation option. |
| `ZONIN_ONE_FILL_ALIAS_TOP` |  | Top include of ZONRE_ONE_FILL_ALIAS with its global declarations. |
| `ZONIN_ONEC_CUSTOMIZING_F01` |  | Include of module pool ZONPG_ONEC_CUSTOMIZING: form routines for the customizing screens, including object initialization and the logo. |
| `ZONIN_ONEC_CUSTOMIZING_MODULE` |  | Include of module pool ZONPG_ONEC_CUSTOMIZING: dropdown module for the change document object class. |
| `ZONIN_ONEC_CUSTOMIZING_PAI` |  | Include of module pool ZONPG_ONEC_CUSTOMIZING: user-command handling that opens the configuration transactions. |
| `ZONIN_ONEC_CUSTOMIZING_PBO` |  | Include of module pool ZONPG_ONEC_CUSTOMIZING: screen preparation modules. |
| `ZONIN_ONEC_CUSTOMIZING_TOP` |  | Include of module pool ZONPG_ONEC_CUSTOMIZING: global data, query generator references and tree objects. |
| `ZONIN_ONEC_FILLT_F01` |  | Include of ZONRE_ONEC_FILLT with the routines that load default entries into the main customizing, business process and alias tables. |
| `ZONIN_ONI_HIST_SPL_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include of ZONRE_ONI_HIST_SPL with the form routines that read the data and send it to OneConnect. |
| `ZONIN_ONI_HIST_SPL_HR_F` |  | Include of ZONRE_ONI_HIST_SPL_HR with the form routines that read the data and send it to OneConnect. |
| `ZONIN_ONI_HIST_SPL_HR_S` |  | Include of ZONRE_ONI_HIST_SPL_HR with the selection screen: personnel or organizational structure, dates, infotypes, subtypes and object filters. |
| `ZONIN_ONI_HIST_SPL_HR_T` |  | Include of ZONRE_ONI_HIST_SPL_HR with the global declarations. |
| `ZONIN_ONI_HIST_SPL_NEW__S` |  | Include of ZONRE_ONI_HIST_SPL_NEW with the selection screen: business area, transactional or master data and document type. |
| `ZONIN_ONI_HIST_SPL_NEW__T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include of ZONRE_ONI_HIST_SPL_NEW with the global declarations. |
| `ZONIN_ONI_HIST_SPL_NEW_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include of ZONRE_ONI_HIST_SPL_NEW with the form routines that read the data and send it to OneConnect. |
| `ZONIN_ONI_HIST_SPL_S` |  | Include of ZONRE_ONI_HIST_SPL with the selection screen: business area, transactional or master data and document type. |
| `ZONIN_ONI_HIST_SPL_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include of ZONRE_ONI_HIST_SPL with the global declarations. |
| `ZONIN_ONI_SO_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include of ZONRE_ONI_SO for the sales order export: form routines. |
| `ZONIN_ONI_SO_S` |  | Include of ZONRE_ONI_SO for the sales order export: selection screen. |
| `ZONIN_ONI_SO_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include of ZONRE_ONI_SO for the sales order export: global declarations. |
| `ZONIN_UPLOAD_ALIAS_F00` |  | Include of ZONRE_UPLOAD_ALIAS with the routines that update the alias table. |
| `ZONIN_UPLOAD_ALIAS_TOP` |  | Include of ZONRE_UPLOAD_ALIAS with the selection screen (file, workbook, last row, delete option) and declarations. |
| `ZONPG_ONEC_CUSTOMIZING` |  | Module pool of the OneConnect customizing screens, with tree navigation and query data source generation. |
| `ZONRE_ABAPGIT_STANDALONE` | ZABAPGIT_STANDALONE | Standalone version of abapGit, the open source Git client for ABAP, included with the package. |
| `ZONRE_DATALAKE` |  | Module pool with a screen to open the RFC destinations and the data lake customizing tables. |
| `ZONRE_DATALAKE_PAI` |  | Include of module pool ZONRE_DATALAKE that opens SM59 or the selected customizing table transaction. |
| `ZONRE_DATALAKE_PBO` |  | Include of module pool ZONRE_DATALAKE with the screen preparation modules. |
| `ZONRE_DATALAKE_TOP` |  | Include of module pool ZONRE_DATALAKE with its tables and screen option fields. |
| `ZONRE_DELETE_COLUMNS` | Delete Columns according to SAP version | Deletes entries of table ZONTA_DL_COLUMNS for fields that do not exist in the installed SAP version. |
| `ZONRE_DELETE_LOGS` |  | Deletes OneConnect log entries older than a given number of days from tables ZONTA_LOG_EXT and ZONTA_LOG_CON. |
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Marks a field of a BW extractor as selectable so that it can be used as a filter. |
| `ZONRE_ONE_FILL_ALIAS` | Program to Fill alias tabledata | Fills table ZONTA_DL_ALIAS with short or medium alias names for all tables or a selection of tables. |
| `ZONRE_ONEC_FILLT` | Fill tables | Loads default entries into the OneConnect main customizing, business process, customizing and alias tables. |
| `ZONRE_ONI_DISP_LONG_LOG` | One Connect Display long log | Displays the detailed OneConnect execution log with response and connection times from tables ZONTA_LOG_EXT and ZONTA_LOG_CON. |
| `ZONRE_ONI_DISPLAY_LOG` | One Connect Report Log | Displays the OneConnect application log filtered by date, table, key, user, code and program, showing errors, successes, warnings or all. |
| `ZONRE_ONI_DISPLAY_LOG_F01` |  | Include of ZONRE_ONI_DISPLAY_LOG with the form routines that read and show the log. |
| `ZONRE_ONI_DISPLAY_LOG_SEL` |  | Include of ZONRE_ONI_DISPLAY_LOG with the selection screen. |
| `ZONRE_ONI_DISPLAY_LOG_TOP` |  | Include of ZONRE_ONI_DISPLAY_LOG with the global declarations. |
| `ZONRE_ONI_HIST_SPL` | - Onibex One Connect - | Extracts transactional or master data by business area and document type and sends it to OneConnect. |
| `ZONRE_ONI_HIST_SPL_HR` | - Onibex One Connect - | Extracts human resources data, either by personnel infotypes or by organizational structure objects, and sends it to OneConnect. |
| `ZONRE_ONI_HIST_SPL_NEW` | Onibex One Connect - | Extracts transactional or master data by business area and document type, including the organizational structure option, and sends it to OneConnect. |
| `ZONRE_ONI_SO` | Onibex Sales Order Export | Sales order export report (order history) for sending sales documents to OneConnect. |
| `ZONRE_OUTPUT_RELEASE` | Output release | Releases pending output (NAST) records of selected sales documents by submitting the standard output processing program RSNAST00. |
| `ZONRE_SEND_CUSTOM_TABLE` | Send internal table | Sends the content of a chosen table, optionally filtered by a query, to an RFC destination. |
| `ZONRE_SEND_CUSTOM_TABLE2` | Send internal table | Sends the content of a chosen table, optionally filtered by a query, to an RFC destination by calling function module ZONFM_ONE_CONNECT. |
| `ZONRE_UPLOAD_ALIAS` | Upload Alias | Selection screen and update of the alias table; reading the Excel file is not available in this edition. |

## Transactions

| Object | SAP short text | Function |
|---|---|---|
| `ZONE_CONECT_SOLUTION` | One Connect Solution | Opens module pool ZONIN_EXT_ONE_CONNECT, a launcher for the transactional and master data sending. |
| `ZONT_ALIAS` | One Connect Transactional/Master Dat | Opens ZONRE_ONE_FILL_ALIAS to fill the alias table. |
| `ZONT_ANY_TABLE` | Send Any table | Opens ZONRE_SEND_CUSTOM_TABLE to send the content of any table to OneConnect. |
| `ZONT_BWE_ADDF` | One Connect Add Filters to Extractor | Opens ZONRE_ONE_EXT_FILTERS to mark BW extractor fields as selectable filters. |
| `ZONT_DATALAKE` | SAP - Data Lake | Opens module pool ZONRE_DATALAKE to reach the RFC destinations and data lake customizing tables. |
| `ZONT_DATALAKE_A` | Alias Table | Opens the alias table (ZONTA_DL_ALIAS) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_C` | Columns customizing | Opens the column customizing table (ZONTA_DL_COLUMNS) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_E` | Extractor key customization | Opens the extractor key customizing table (ZONTA_DL_EXTKEY) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_F` | Extractor customizing filter | Opens the extractor filter customizing table (ZONTA_DL_EXTFILT) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_K` | zonta_dl_param | Opens the parameter table (ZONTA_DL_PARAM) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_M` | Extractor main customization | Opens the extractor main customizing view (ZONTA_CUST_DLEXT) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_O` | Object Customizing | Opens the object customizing table (ZONTA_OBJ_DL) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_T` | ZONTA_DATA_LAKE | Opens the data lake table (ZONTA_DATA_LAKE) in display mode through SM30 maintenance. |
| `ZONT_DATALAKE_V` | Customizing Table for One Connect | Opens the main OneConnect customizing table (ZONTA_CUST_DL) in display mode through SM30 maintenance. |
| `ZONT_HIST_DL` | One Connect Transactional/Master Dat | Opens ZONRE_ONI_HIST_SPL to extract transactional or master data and send it to OneConnect. |
| `ZONT_HIST_DL_HR` | One Connect Transactional/Master Dat | Opens ZONRE_ONI_HIST_SPL_HR to extract human resources data and send it to OneConnect. |
| `ZONT_LONGLOG` | ONIBEX One Connect Display long log | Opens ZONRE_ONI_DISP_LONG_LOG to display the detailed OneConnect execution log. |
| `ZONT_ONEC_CUS` | One Connect Customizing | Opens module pool ZONPG_ONEC_CUSTOMIZING, the OneConnect customizing screens. |
| `ZONT_ONEC_FILLT` | One Connect Add Filters to Extractor | Opens ZONRE_ONEC_FILLT to load default entries into the OneConnect customizing tables. |
| `ZONT_ONEC_LOG` | One Connect Transactional Log | Opens ZONRE_ONI_DISPLAY_LOG to display the OneConnect application log. |
| `ZONTR_DELETELOG` | Delete Logs | Opens ZONRE_DELETE_LOGS to delete OneConnect log entries by age. |

## Function groups

| Object | SAP short text | Function |
|---|---|---|
| `ZONFG_DATA_LAKE` |  | Function group with the OneConnect entry points (send, output processing, deletion helpers) and the generated maintenance of the customizing tables and the alias view. |
| `ZONFG_DATA_LAKE_MAIN` |  | Function group that contains only its main program and global data declaration, with no function modules. |
| `ZONFG_DL_COLUMNS` |  | Function group with the generated maintenance dialog (upper and lower level) of the column definition table ZONTA_DL_COLUMNS. |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | Function group with the generated maintenance dialog (upper and lower level) of the parameter customizing table ZONTA_DL_PARAM. |
| `ZONFG_KDOC` | KDOC Function group | Function group "KDOC Function group" with the generated maintenance dialog (upper and lower level) of the KDOC customizing table ZONTA_KDOC_CUST. |
| `ZONFG_OC_DELETION` | One Connect Deletion | Function group "One Connect Deletion" with the modules that detect deleted records from change documents and send the deletions to OneConnect. |

## Classes

| Object | SAP short text | Function |
|---|---|---|
| `ZCL_IM_BDCP_BEFORE_WRITE` | Cl.implement.p.cl.add-in ZBDCP_BEFORE_WRITE | Implementation of BAdI BDCP_BEFORE_WRITE that sends the material or customer behind MATMAS, DEBMAS and address change pointers to OneConnect. |
| `ZCL_IM_ONBI_BDCP_BEFORE_WR` | Imp. class for BAdI imp. ZONBI_BDCP_BEFORE_WR | Implementation of BAdI BDCP_BEFORE_WRITE that sends the material or customer behind MATMAS, DEBMAS and address change pointers to OneConnect. |
| `ZCL_IM_ONBI_IDOC_CREA_CHCK` | Imp. class for BAdI imp. ZONBI_IDOC_CREA_CHCK | Implementation class of BAdI IDOC_CREATION_CHECK, provided as an extension point for IDoc data checks. |
| `ZCL_IM_ONBI_PURCHDOC_POST` | Cl.implement.p.cl.add-in ZONBI_PURCHDOC_POST | Implementation of BAdI ME_PURCHDOC_POSTED that sends a posted purchase order or request for quotation to OneConnect in a background task. |
| `ZONCL_CUSTOMER_ADD_DATA` |  | Implementation of BAdI CUSTOMER_ADD_DATA that sends the saved customer to OneConnect and raises the CREATED or CHANGED event of object type BUS1006. |
| `ZONCL_IM_MB_DOCUMENT_BADI` | Imp. class for BAdI imp. ZONBA_MB_DOCUMENT_BA | Implementation of BAdI MB_DOCUMENT_BADI that sends each material document, by document number and year, to OneConnect before the update. |
| `ZONCL_IM_ONBA_LE_SHIPMENT` | Imp. class for BAdI imp. ZONBA_LE_SHIPMENT | Implementation of BAdI BADI_LE_SHIPMENT that sends the deleted shipment header and item keys to OneConnect when a shipment is saved. |
| `ZONCL_IM_ONBI_PCOND_SAVE_A` | Imp. class for BAdI imp. ZONBI_PCOND_SAVE_A | Implementation class of BAdI SD_COND_SAVE_A, provided as an extension point for condition saving. |
| `ZONCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY | Implementation of BAdI HRBAS00INFTY that sends changed organizational management infotype records to OneConnect during the update. |
| `ZONCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY | Implementation of BAdI HRPAD00INFTY that sends the saved personnel administration infotype of an employee to OneConnect during the update. |
| `ZONCL_IM_ONIM_SD_COND_SAVE_A` | Imp. class for BAdI imp. ZONIM_SD_COND_SAVE_A | Implementation class of BAdI SD_COND_SAVE_A for pricing, provided as an extension point for condition saving. |
| `ZONCL_JSON_DOCUMENT` | JSON Document | Builds JSON documents from data, tables and structures and posts them over HTTP to the destination that receives the data, with connection check and logging of the exchange. |
| `ZONCL_ONECONNECT_PROCESS` | ONIBEX Iventory and Price Inteface | Core class of the package: reads the customizing, selects and prepares the data of each business object, builds the JSON, sends it and writes the logs, including deleted data. |
| `ZONCL_ONECONNECT_VALUES` | One Connect values | Constants shared by the package: business process names, BOR object classes, output types, parameter names and selection field names. |
| `ZONCL_WORKORDER_UPDATE` |  | Implementation of BAdI WORKORDER_UPDATE that sends the production order of the order header to OneConnect before the update. |

## Enhancement implementations

| Object | SAP short text | Function |
|---|---|---|
| `ZON_EI_DRUCK_PRUEFEN` | Inventory Managment output | Hook enhancement implementation on program SAPMM07M with the text "Inventory Management output". |
| `ZON_EI_LIEFERUNG_DELETE` | Deletion of Deliveries | Hook enhancement at the beginning of LIEFERUNG_WRITE_DOCUMENT in function group V50F for delivery deletions, referencing ZONFM_ONE_DELETE_GENERAL. |
| `ZON_EI_MB_DOCUMENT_BADI` | Inventory Mgmt One Connect | BAdI implementation ZONBA_MB_DOCUMENT_BA in enhancement spot MB_GOODSMOVEMENT for BAdI MB_DOCUMENT_BADI, implemented by ZONCL_IM_MB_DOCUMENT_BADI. |
| `ZON_EI_WORKORDER_UPDATE` |  | BAdI implementation in enhancement spot WORKORDER_UPDATE for BAdI WORKORDER_UPDATE, implemented by ZONCL_WORKORDER_UPDATE. |
| `ZONEI_CUSTOMER_ADD_DATA` | OneConnect Customer | BAdI implementation ZONBI_CUSTOMER_ADD_DATA in enhancement spot CUSTOMER_ADD_DATA for BAdI CUSTOMER_ADD_DATA, implemented by ZONCL_CUSTOMER_ADD_DATA. |

## BAdI implementations

| Object | SAP short text | Function |
|---|---|---|
| `ZONBA_LE_SHIPMENT` | BADI for shipment deletion - One Connect | Active implementation of BAdI BADI_LE_SHIPMENT (interface IF_EX_BADI_LE_SHIPMENT) for shipment deletion, implemented by ZONCL_IM_ONBA_LE_SHIPMENT. |
| `ZONBA_MB_DOCUMENT_BA` | Implementation for Inventory Mgmt One Connect | Active implementation of BAdI MB_DOCUMENT_BADI (interface IF_EX_MB_DOCUMENT_BADI) for inventory management, implemented by ZONCL_IM_MB_DOCUMENT_BADI. |
| `ZONBI_BDCP_BEFORE_WR` | Implementacion BDCP_BEFORE_WRITE | Active implementation of BAdI BDCP_BEFORE_WRITE (interface IF_EX_BDCP_BEFORE_WRITE) filtered on ADRMAS, DEBMAS, DESADV, LOIPRO, MATMAS and SHPADV, implemented by ZCL_IM_ONBI_BDCP_BEFORE_WR. |
| `ZONBI_IDOC_CREA_CHCK` | Idoc Crea Check | Active implementation of BAdI IDOC_CREATION_CHECK (interface IF_EX_IDOC_CREATION_CHECK), implemented by ZCL_IM_ONBI_IDOC_CREA_CHCK. |
| `ZONBI_PURCHDOC_POST` | OneConnect Purchase Order Real Time | Active implementation of BAdI ME_PURCHDOC_POSTED (interface IF_EX_ME_PURCHDOC_POSTED) for purchase orders in real time, implemented by ZCL_IM_ONBI_PURCHDOC_POST. |
| `ZONIM_SD_COND_SAVE_A` | One Connect Pricing | Implementation of BAdI SD_COND_SAVE_A (interface IF_EX_SD_COND_SAVE_A) for pricing, implemented by ZONCL_IM_ONIM_SD_COND_SAVE_A. |

## Business object types

| Object | SAP short text | Function |
|---|---|---|
| `ZBUSBOM` |  | BOR object type for bills of material, keyed by BOM category and number, with events CREATED, CHANGED and DELETED and the method Display. |

## ICF services

| Object | SAP short text | Function |
|---|---|---|
| `/sap/CED10048/` |  | SAP Gateway OData service with alias ZON_EXTRACTOR_FI_SRV, published under the /sap node and served by the SAP Gateway OData handler. |
| `/sap/opu/odata/sap/CED10048/` |  | SAP Gateway OData service with alias ZON_EXTRACTOR_FI_SRV, published under /sap/opu/odata/sap and served by the SAP Gateway OData handler. |
| `/sap/opu/odata/sap/CED10049/` |  | SAP Gateway OData service with alias ZON_EXTRACTOR_FI_1_SRV, published under /sap/opu/odata/sap and served by the SAP Gateway OData handler. |
| `/sap/CED10049/` |  | SAP Gateway OData service with alias ZON_EXTRACTOR_FI_1_SRV, published under the /sap node and served by the SAP Gateway OData handler. |

## Message classes

| Object | SAP short text | Function |
|---|---|---|
| `ZON_CL_DL` |  | Message class with 18 messages for OneConnect results: sent or no data, missing endpoint, Apache Kafka® send error, job creation, extractor customizing and column updates. |

## Tables and structures

| Object | SAP short text | Function |
|---|---|---|
| `ZJSON_KEY_VALUE` | Structure for JSON | Key and value pair of strings used to build JSON content. |
| `ZON_DL` |  | Log row layout for a send: change document object, message type, object ID, date, time, user, status and status texts in English and Spanish. |
| `ZON_STOJTB` | data | Object type name. |
| `ZON_STRSDSSELOPT` | Structure for One Connect |  |
| `ZONST_DATA` | EOSii-991 | Structure with a single string field holding raw data. |
| `ZONST_DELETION` | Deleted rows in change pointers |  |
| `ZONST_EVENTID` | Structure for Eventid |  |
| `ZONST_EVENTID_DATA` | Structure for EventID Data |  |
| `ZONST_EXCEL_TABLELINE` | Excel table line |  |
| `ZONST_IFC` | Structure IFC |  |
| `ZONST_JSON_KEY_VALUE` |  | Key and value pair of strings used to build JSON content. |
| `ZONST_KDOC_BASE` | KDOC structure |  |
| `ZONST_LOG_EXT` | Structure for Log extension |  |
| `ZONST_LOG_EXT_ALV` | Structure for Log in ALV |  |
| `ZONST_LOG_EXTU` | Structure for Log |  |
| `ZONST_METADATA` | Table Metadata |  |
| `ZONST_PARAMETERS` | Parameters for One Connect |  |
| `ZONST_RFC_DB_FLD` |  | Field list entry of a table: name, offset, length, type, text and key flag. |
| `ZONTA_CUST_DL` | General Customizing for One Connect | Per business process, change document object and message type: event ID activation, records per package, lock-check retries, wait seconds and log retention days. Maintained with SM30; read by the send process. |
| `ZONTA_CUST_DLEXT` | Customizing for One Connect Extractor | Number of records per package for each extractor. Maintained with SM30. |
| `ZONTA_DATA_LAKE` | Module Customization for One Connect | Tables and fields to send for each change document object and message type, with priority, last update date, last sync date and sync flag. Maintained with SM30; the send process updates it. |
| `ZONTA_DL_ALIAS` | Column Definition for One Connect | Alias name for each table sent. Maintained with SM30 and filled by the alias fill reports; read when aliases are applied to the output. |
| `ZONTA_DL_COLUMNS` | Column Definition for One Connect | Alias for each field of each table sent. Maintained with SM30, filled by the alias fill and upload reports, and read when building the output. |
| `ZONTA_DL_EXTFILT` | Filters for One Connect Extractor | Filter fields and their parameter type for each extractor. Maintained with SM30. |
| `ZONTA_DL_EXTKEY` | Extractor Key for One Connect | Key fields for each extractor. Maintained with SM30. |
| `ZONTA_DL_MKEY` | Main Tables defined for Business processes | Main key fields of each table for a change document object. Maintained through its SM30 maintenance view; no ABAP code in the package reads it directly. |
| `ZONTA_DL_ORGST` | Organizational Structure for One Connect | Query text for each table name (organizational structure selection). Maintained through its SM30 maintenance view; no ABAP code in the package reads it directly. |
| `ZONTA_DL_PARAM` | Parameter Customizing for One Connect | General parameters in variable-table form (name, type, number, sign, option, low, high). Code reads USE_ALIAS, RFC_DESTINATION and several partner and price-condition parameters. Maintained with SM30. |
| `ZONTA_INVENTORY` | Material Documents | Material document line layout by material, plant and storage location (key plus document header and item fields). No ABAP code in the package references it. |
| `ZONTA_KDOC_CUST` | KDOC Customizing | Document hierarchy for the KDOC format, per change document object and message type: level, table, parent flag, parent table, primary and secondary key. Read by the send process. |
| `ZONTA_LOG_CON` | Connection log One Connect | Connection log: start and end connection time for each process execution (date, time, change document object, message type). Written by the send process; deleted by the log deletion report; shown in the long log report. |
| `ZONTA_LOG_EXT` | Extension log for One Connect | Extension log: one message per sent record (table, key, message type, ID, number, text, return code and response). Written by the send process; deleted by the log deletion report; shown in the long log report. |
| `ZONTA_OBJ_DL` | Object Customizing for One Connect | Change document objects with their business process, data type and description. Maintained with SM30 and filled by the fill report; read by the send process and the customizing screens. |
| `ZVBAK` | Special table | Work table of document totals (document number, net value, net price, gross weight, tax amount) used as line type of the totals table in the send process; the code only uses it as a type. |

## Views

| Object | SAP short text | Function |
|---|---|---|
| `ZONTA_ALIAS_FULL` | Alias view | Join of the field alias table and the table alias table, so each field alias is shown with its table alias. Maintained with SM30/SE54 through the maintenance object ZONTA_ALIAS_FULLV. |

## Table maintenance objects

| Object | SAP short text | Function |
|---|---|---|
| `ZONTA_ALIAS_FULLV` | Alias view | Maintenance object (SM30/SE54) for view ZONTA_ALIAS_FULL; generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_CUST_DLEXTS` | Customizing for One Connect Extractor | Maintenance object (SM30/SE54) for table ZONTA_CUST_DLEXT (SM30 transaction ZONT_DATALAKE_M); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_CUST_DLS` | General Customizing for One Connect | Maintenance object (SM30/SE54) for table ZONTA_CUST_DL (SM30 transaction ZONT_DATALAKE_V); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DATA_LAKES` | Module Customization for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DATA_LAKE (SM30 transaction ZONT_DATALAKE_T); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_ALIASS` | Column Definition for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DL_ALIAS (SM30 transaction ZONT_DATALAKE_A); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_COLUMNSS` | Column Definition for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DL_COLUMNS (SM30 transaction ZONT_DATALAKE_C); generated in function group ZONFG_DL_COLUMNS. |
| `ZONTA_DL_EXTFILTS` | Filters for One Connect Extractor | Maintenance object (SM30/SE54) for table ZONTA_DL_EXTFILT (SM30 transaction ZONT_DATALAKE_F); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DL_EXTKEY (SM30 transaction ZONT_DATALAKE_E); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_MKEYS` | Main Tables defined for Business processes | Maintenance object (SM30/SE54) for table ZONTA_DL_MKEY; generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_ORGSTS` | Organizational Structure for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DL_ORGST; generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for One Connect | Maintenance object (SM30/SE54) for table ZONTA_DL_PARAM (SM30 transaction ZONT_DATALAKE_K); generated in function group ZONFG_DL_PARAM. |
| `ZONTA_DRIVERSS` |  | Maintenance object (SM30/SE54) with no text; its table and function group are not defined in the package. |
| `ZONTA_INSURANCES` |  | Maintenance object (SM30/SE54) with no text; its table and function group are not defined in the package. |
| `ZONTA_KDOC_CUSTS` | KDOC Customizing | Maintenance object (SM30/SE54) for table ZONTA_KDOC_CUST; generated in function group ZONFG_KDOC. |
| `ZONTA_OBJ_DLS` | Object Customizing for One Connect | Maintenance object (SM30/SE54) for table ZONTA_OBJ_DL (SM30 transaction ZONT_DATALAKE_O); generated in function group ZONFG_DATA_LAKE. |
| `ZONTA_VEHICLES` |  | Maintenance object (SM30/SE54) with no text; its table and function group are not defined in the package. |

## Table types

| Object | SAP short text | Function |
|---|---|---|
| `ZJSON_KEY_VALUE_T` |  | Table of JSON key and value pairs. |
| `ZON_TRSDSSELOPT` | Select options for One Connect |  |
| `ZON_TTRSDSSELOPT` | Select options for One Connect |  |
| `ZONTA_TT_ALIAS` | Alias for One Connect |  |
| `ZONTA_TT_DATA_LAKE` | Table type for DATA LAKE |  |
| `ZONTA_TT_DL_COLUMNS` | Table type for DL_COLUMNS |  |
| `ZONTT_AFKO` | Table type AFKO |  |
| `ZONTT_AFVV` | Table type AFVV |  |
| `ZONTT_BKPF` | Table type BKPF |  |
| `ZONTT_BSAD` | Table type BSAD |  |
| `ZONTT_BSAK` | Table type BSAK |  |
| `ZONTT_BSID` | Table type BSID |  |
| `ZONTT_BSIK` | Table type BSIK |  |
| `ZONTT_CEPC` | Table type CEPC |  |
| `ZONTT_CRHD` | Table type CRHD |  |
| `ZONTT_CSKS` | Table type CSKS |  |
| `ZONTT_DATA` |  | Table of raw string data rows. |
| `ZONTT_DELETION` |  | Table of deleted change pointer entries. |
| `ZONTT_EBAN` | Table type EBAN |  |
| `ZONTT_EKKO` | Table type EKKO |  |
| `ZONTT_EKPO` | Table type EKPO |  |
| `ZONTT_EVENTID_DATA` | Table type for EventID Data |  |
| `ZONTT_FPLA` |  | Table type for billing plan header data (FPLA). |
| `ZONTT_IFC` | Table type IFC |  |
| `ZONTT_JSON_KEY_VALUE_T` |  | Table of JSON key and value pairs. |
| `ZONTT_KDOC_BASE` | KDOC base table |  |
| `ZONTT_KNA1` | Table type KNA1 |  |
| `ZONTT_KONH` | Table type KONH |  |
| `ZONTT_KONP` |  | Table type for condition items (KONP). |
| `ZONTT_LFA1` | Table type LFA1 |  |
| `ZONTT_LIKP` | Table type LIKP |  |
| `ZONTT_LOG_EXT` |  | Table of extension log messages. |
| `ZONTT_MARA` | Table type MARA |  |
| `ZONTT_MARD` | Table type MARD |  |
| `ZONTT_METADATA` | Table metadata List |  |
| `ZONTT_MKPF` | Table type MKPF |  |
| `ZONTT_MSEG` | Table type MSEG |  |
| `ZONTT_RFC_DB_FLD` | field list table type |  |
| `ZONTT_SKA1` | Table type SKA1 |  |
| `ZONTT_STPO` | Table type STPO |  |
| `ZONTT_VBAK` | Table type VBAK |  |
| `ZONTT_VBPA` | Table type VBPA |  |
| `ZONTT_VBRK` | Table type VBRK |  |
| `ZONTT_VTTK` | Table type VTTK |  |

## Data elements

| Object | SAP short text | Function |
|---|---|---|
| `ZEMDE_RESPONSE` | Response message |  |
| `ZON_EXTR` | Extractor name |  |
| `ZON_TYPE` | Parameter type |  |
| `ZONDE_ALIASF` | Field Alias |  |
| `ZONDE_ALIAST` | Table Alias |  |
| `ZONDE_AUART` | Tipo de documento | Document type. |
| `ZONDE_CHAR60` | Char60 |  |
| `ZONDE_CHECKT` | Number of times to verify locked object |  |
| `ZONDE_DESC_OBJECT` | Data lake object type |  |
| `ZONDE_DESCRIP` | Description |  |
| `ZONDE_DOC` | Documento | Document. |
| `ZONDE_END_CON` | End connection time |  |
| `ZONDE_EVENTID` | Event ID |  |
| `ZONDE_EVENTIDACT` | Event ID Active |  |
| `ZONDE_EXPLOG` | Number of days for log Expiration |  |
| `ZONDE_ID_OBJECT` | Tipo de objeto Data lake | Data lake object type. |
| `ZONDE_ISPARENT` | Is Parent? |  |
| `ZONDE_JSON` | JSON type |  |
| `ZONDE_KDOC` | Use KDOC format |  |
| `ZONDE_KEY` | Key |  |
| `ZONDE_KEY1` | Key1 |  |
| `ZONDE_KEY2` | Key2 |  |
| `ZONDE_KEY3` | Key3 |  |
| `ZONDE_KEY4` | Key4 |  |
| `ZONDE_KEY5` | Key5 |  |
| `ZONDE_KEY6` | Key6 |  |
| `ZONDE_LABST_TOT` | Total Unrestricted value by Plant |  |
| `ZONDE_LASTSYNCH` | Last sync date |  |
| `ZONDE_LGORT` | Storloc_key |  |
| `ZONDE_MAIN_LEVEL` | Main Level |  |
| `ZONDE_MATNR` | Material_key |  |
| `ZONDE_NODE` | Node name |  |
| `ZONDE_NROBJ` | ID de objeto | Object ID. |
| `ZONDE_NUM30` | Num30 |  |
| `ZONDE_OBJECTID` | Object ID |  |
| `ZONDE_PARENT_NODE` | Parent Node name |  |
| `ZONDE_PRIMARY` | Primary Key |  |
| `ZONDE_PRIORITY` | Priority. |  |
| `ZONDE_PROCESO` | Business Process |  |
| `ZONDE_QUERY` | Query |  |
| `ZONDE_REGISTROS` | Number of Records |  |
| `ZONDE_SECONDARY` | Secondary Key |  |
| `ZONDE_START_CON` | Start connection time |  |
| `ZONDE_SWO_PARENT` | Supertype |  |
| `ZONDE_SYNCH` | Sync |  |
| `ZONDE_TIPO` | Type of data |  |
| `ZONDE_WAIT` | Waiting seconds before checking the lock |  |
| `ZONDE_WERKS` | Plant_key |  |

## Domains

| Object | SAP short text | Function |
|---|---|---|
| `ZOND_NROBJ` | ID de objeto | Object ID. |
| `ZOND_OJ_NAME` | Object Type |  |
| `ZONDO_NUM30` | Number30 |  |
| `ZONDO_PRIORITY` | Priority |  |
| `ZONDO_RAW5` | Raw5 |  |
| `ZONDO_TIPO` | Tipo de Datos | Type of data. |
| `ZONDO_TIPOP` | Parameter type |  |

## Type groups

| Object | SAP short text | Function |
|---|---|---|
| `ZONEC` | One Connect type pool | Type pool with constants and types shared by the package, such as flags, message types, selection signs and options, and object levels. |

## Function modules

| Function module | Function group | SAP short text | Function |
|---|---|---|---|
| `TABLEFRAME_ZONFG_DATA_LAKE` | `ZONFG_DATA_LAKE` |  | Generated upper-level frame of the extended table maintenance for the customizing tables of function group ZONFG_DATA_LAKE. |
| `TABLEPROC_ZONFG_DATA_LAKE` | `ZONFG_DATA_LAKE` |  | Generated lower-level processing of the extended table maintenance for the customizing tables of function group ZONFG_DATA_LAKE. |
| `VIEWFRAME_ZONTA_ALIAS_FULL` | `ZONFG_DATA_LAKE` | Extended Table Maintenance: Upper Level | Generated upper-level frame of the extended table maintenance for the alias view ZONTA_ALIAS_FULL. |
| `VIEWPROC_ZONTA_ALIAS_FULL` | `ZONFG_DATA_LAKE` | Lower-level extended table maintenance | Generated lower-level processing of the extended table maintenance for the alias view ZONTA_ALIAS_FULL. |
| `ZONFM_INTERFACE_00001110` | `ZONFG_DATA_LAKE` | Send accounting documents (BTE 00001110) to OneConnect | Interface for event 00001110 that sends the posted accounting document, by document number, company code and fiscal year, as the automatic accounting document process. |
| `ZONFM_JSON_ONEC` | `ZONFG_DATA_LAKE` |  | Output processing module that reads an output (NAST) record and sends the related sales order, delivery, billing document, shipment, purchase order or goods movement to OneConnect. |
| `ZONFM_ONE_CONNECT` | `ZONFG_DATA_LAKE` |  | Remote-enabled main entry that reads the OneConnect customizing for a process or object, runs the send for each entry and prints an execution log with total size and requests. |
| `ZONFM_ONE_CONNECT_COMMIT` | `ZONFG_DATA_LAKE` | Commit function module | Update function module that calls ZONFM_ONE_CONNECT with the given parameters and selections once the posting is saved. |
| `ZONFM_ONE_CONNECT_MATERIAL` | `ZONFG_DATA_LAKE` | Envío en update task de materiales | Update-task module that sends a material, identified by the material number of the changed material data, through ZONFM_ONE_CONNECT. |
| `ZONFM_SEND_CUSTOMTABLE_OC` | `ZONFG_DATA_LAKE` | ZONFG_DATA_LAKE | Sends the rows of a given internal table as a named table to the chosen destination using the generic send process. |
| `TABLEFRAME_ZONFG_DL_COLUMNS` | `ZONFG_DL_COLUMNS` |  | Generated upper-level frame of the extended table maintenance for table ZONTA_DL_COLUMNS. |
| `TABLEPROC_ZONFG_DL_COLUMNS` | `ZONFG_DL_COLUMNS` |  | Generated lower-level processing of the extended table maintenance for table ZONTA_DL_COLUMNS. |
| `TABLEFRAME_ZONFG_DL_PARAM` | `ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | Generated upper-level frame of the extended table maintenance for table ZONTA_DL_PARAM. |
| `TABLEPROC_ZONFG_DL_PARAM` | `ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | Generated lower-level processing of the extended table maintenance for table ZONTA_DL_PARAM. |
| `TABLEFRAME_ZONFG_KDOC` | `ZONFG_KDOC` | Extended Table Maintenance: Upper Level | Generated upper-level frame of the extended table maintenance for table ZONTA_KDOC_CUST. |
| `TABLEPROC_ZONFG_KDOC` | `ZONFG_KDOC` | Lower-level extended table maintenance | Generated lower-level processing of the extended table maintenance for table ZONTA_KDOC_CUST. |
| `ZONFM_ONEC_DEL_ANY` | `ZONFG_OC_DELETION` | Send deletions from change documents to OneConnect | Change document handler that forwards the change document header object class and its positions to ZONFM_ONE_DELETE_GENERAL in a background task. |
| `ZONFM_ONE_DELETE_GENERAL` | `ZONFG_OC_DELETION` | Delete needed data | Remote-enabled module that keeps the deletion entries of a change document object, finds their customizing and sends each deleted table key to OneConnect. |

← Previous: [Package ZONIBEX_DL](01-zonibex-dl.md) · Next: [Documentation index](../README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Apache Kafka® is a trademark of the Apache Software Foundation. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or the Apache Software Foundation.
