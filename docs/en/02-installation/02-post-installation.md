**English** · [Español](../../es/02-installation/02-post-installation.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Post-installation steps

This page lists the manual steps that the abapGit import does not cover: customizing and system settings that live outside package `ZONIBEX_DL` or that each system maintains on its own.

## 1. Check the application log object (SLG0)

The code writes its messages to application log object `ZONE_CONNECT`.

1. Open transaction `SLG0`.
2. Check that object `ZONE_CONNECT` exists. Create it if it does not.
3. Check that it has the following subobjects, and create the ones that are missing:

| Subobject | Text |
|---|---|
| `ACCOUNT` | Account data |
| `ACCT_DOC_AUTOMATIC` | Accounting Documents |
| `ACCT_DOC_CUSTOMER` | Customer Accounting Documents |
| `ACCT_DOC_SUPPLIER` | Supplier Accounting Documents |
| `ANY` | Any Record |
| `BILL_OF_MATERIALS` | Bill of Materials Data |
| `COST_CENTER` | Cost Center Data |
| `CUSTOMER` | Customer Data |
| `INVENTORY` | Inventory Data |
| `INVENTORY_INI` | Inventory First load |
| `MATERIAL` | Material Data |
| `PREQUISITION` | Purchase requisition Data |
| `PRODUCTION` | Production Data |
| `PROFIT_CENTER` | Profit Center Data |
| `PURCHASE` | Purchase order Data |
| `ROUTINGS` | Routing Data |
| `SALES` | Sales Data (Order, Contract, Quotation, Delivery, Invoice) |
| `SHIPMENT` | Shipment Data |
| `VENDOR` | Vendor Data |
| `WORK_CENTER` | Work Center Data |

You can review the log with transaction `SLG1` or with transaction `ZONT_ONEC_LOG`. See the manual [Configuring and Reviewing Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

## 2. Create the workflow event linkages (SWE2)

The event linkages connect SAP business object events to OneConnect. They are stored in table `SWFDEVTYP` and are created in transaction `SWE2`.

1. Open transaction `SWE2`.
2. For each row of the following table, create a linkage between the object type and the event, with the receiver type and the receiver function module shown. Set the linkage to active.

| Object type | Event | Receiver type | Receiver function module |
|---|---|---|---|
| `BKPF` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BSEG` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1001006` | `ASSIGNED` | `ONECONNECT_ASSIGNED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1001006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1001006` | `VIEWCREATED` | `ONECONNECT_VIEWCREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1001006` | `ZCHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1006` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS1006` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `CHANGEVAPLZ` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `COMPLETED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `COMPLETED` | `ONECONNECT_COMPLETED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `FINCONFIRMED` | `ONECONNECT_FINCONFIRMED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `RELEASED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2007` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2017` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2031` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2031` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2031` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2032` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2032` | `DELETED` | `ONECONNECT_DELETE` | `ZONFM_QUEUE_MANAGER` |
| `BUS2032` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2034` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2034` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2034` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2045` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2045` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `BUS2116` | `MAXDIFFERENCEEXCEEDED` | `ONECONNECT_MAXDIFFERENCEEXCEEDED` | `ZONFM_QUEUE_MANAGER` |
| `LFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `LFB1` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `LFM1` | `BLOCKEDFORPURCHORG` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `LIKP` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `LIKP` | `CHANGED` | `ONECONNECT_CHANGED2` | `ZONFM_BUS2032_FROM_LIKP` |
| `LIKP` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `LIKP` | `CREATED` | `ONECONNECT_CREATED2` | `ZONFM_BUS2032_FROM_LIKP` |
| `LIKP` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `MDMLFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `VBRK` | `ASSIGNED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `VBRK` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS0015` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS0015` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS1011` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS1031_2` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS1031_2` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUS2075` | `CREATED_Z` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUSONEBOM` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUSONEBOM` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUSONEBOM` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUSONEPR` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_COND_PRICE` |
| `ZBUSONEPR` | `UPDATE` | `ONECONNECT_CHANGED` | `ZONFM_COND_PRICE` |
| `ZBUSONNECT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| `ZBUSONNECT` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |

3. The receiver function modules `ZONFM_QUEUE_MANAGER`, `ZONFM_BUS2032_FROM_LIKP` and `ZONFM_COND_PRICE` are not part of package `ZONIBEX_DL`. They must exist in the system before you create the linkages that use them.
4. Object types whose names start with `Z` are custom business object types. They are not part of the package and must exist in the system as well.
5. Three linkages (events `ASSIGNED`, `COMPLETED` and `RELEASED` of object type `BUS2007`, with receiver type `ONECONNECT_CHANGED`) also have the event queue enabled.

## 3. Maintain the configuration tables

The `ZONTA_*` configuration tables are delivered by the package and their content is maintained in each system. Each one has a maintenance dialog that you open with its own transaction or with `SM30`.

| Table | Content | Transaction |
|---|---|---|
| `ZONTA_CUST_DL` | Business process, change document object, message type, number of records, lock retries, waiting seconds and days for log expiration | `ZONT_DATALAKE_V` |
| `ZONTA_DATA_LAKE` | Tables and key fields per change document object, with priority and synchronization data | `ZONT_DATALAKE_T` |
| `ZONTA_DL_ALIAS` | Alias for each table | `ZONT_DATALAKE_A` |
| `ZONTA_DL_COLUMNS` | Alias for each field of a table | `ZONT_DATALAKE_C` |
| `ZONTA_DL_EXTKEY` | Extractor key customizing | `ZONT_DATALAKE_E` |
| `ZONTA_DL_EXTFILT` | Extractor filter customizing | `ZONT_DATALAKE_F` |
| `ZONTA_DL_PARAM` | Parameters, one row per variable | `ZONT_DATALAKE_K` |
| `ZONTA_CUST_DLEXT` | Extractor main customizing | `ZONT_DATALAKE_M` |
| `ZONTA_OBJ_DL` | Change document object, business process, type of data and description | `ZONT_DATALAKE_O` |
| `ZONTA_DL_MKEY` | Key fields per change document object and table | `SM30` |

The contents depend on the entities that you model. The manuals [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) and [Customizing Parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) describe how to fill them.

## 4. Create the RFC destination (SM59)

The code sends data through an HTTP connection to an external system.

1. Open transaction `SM59` and create an HTTP connection (type `G`) to the target system. Follow the manual [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md).
2. Open the parameter table with transaction `ZONT_DATALAKE_K` and enter the name of the connection as the value of parameter `RFC_DESTINATION`. The code reads this parameter when the caller does not pass a destination.
3. The calls that run in background task use the destination `NONE`, which is a standard SAP destination and does not need to be created.

## 5. Continue with the OneConnect manuals

The manuals in [oneconnect-docs](https://github.com/Onibex/oneconnect-docs) explain how to configure and operate OneConnect. The manual [SAP Transactions and Roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) lists the transactions and authorizations that users need.

← Previous: [Import with abapGit](01-import-with-abapgit.md) · Next: [User manuals](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
