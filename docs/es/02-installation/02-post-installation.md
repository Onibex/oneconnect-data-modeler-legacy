[English](../../en/02-installation/02-post-installation.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Pasos posteriores a la instalación

Esta página lista los pasos manuales que la importación con abapGit no cubre: ajustes de customizing y de sistema que están fuera del paquete `ZONIBEX_DL` o que cada sistema mantiene por su cuenta.

## 1. Revisar el objeto del log de aplicación (SLG0)

El código escribe sus mensajes en el objeto de log de aplicación `ZONE_CONNECT`.

1. Abra la transacción `SLG0`.
2. Verifique que el objeto `ZONE_CONNECT` existe. Créelo si no existe.
3. Verifique que tiene los siguientes subobjetos y cree los que falten:

| Subobjeto | Texto |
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

Puede revisar el log con la transacción `SLG1` o con la transacción `ZONT_ONEC_LOG`. Consulte el manual [Configuring and Reviewing Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

## 2. Crear los enlaces de eventos de workflow (SWE2)

Los enlaces de eventos conectan los eventos de objetos de negocio de SAP con OneConnect. Se guardan en la tabla `SWFDEVTYP` y se crean en la transacción `SWE2`.

1. Abra la transacción `SWE2`.
2. Para cada fila de la siguiente tabla, cree un enlace entre el tipo de objeto y el evento, con el tipo de receptor y el módulo de funciones receptor indicados. Deje el enlace activo.

| Tipo de objeto | Evento | Tipo de receptor | Módulo de funciones receptor |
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

3. Los módulos de funciones receptores `ZONFM_QUEUE_MANAGER`, `ZONFM_BUS2032_FROM_LIKP` y `ZONFM_COND_PRICE` no forman parte del paquete `ZONIBEX_DL`. Deben existir en el sistema antes de crear los enlaces que los usan.
4. Los tipos de objeto cuyo nombre empieza con `Z` son tipos de objeto de negocio propios. No forman parte del paquete y también deben existir en el sistema.
5. Tres enlaces (eventos `ASSIGNED`, `COMPLETED` y `RELEASED` del tipo de objeto `BUS2007`, con el tipo de receptor `ONECONNECT_CHANGED`) tienen además la cola de eventos habilitada.

## 3. Mantener las tablas de configuración

Las tablas de configuración `ZONTA_*` las entrega el paquete y su contenido se mantiene en cada sistema. Cada una tiene un diálogo de mantenimiento que se abre con su propia transacción o con `SM30`.

| Tabla | Contenido | Transacción |
|---|---|---|
| `ZONTA_CUST_DL` | Proceso de negocio, objeto de documento de modificación, tipo de mensaje, número de registros, reintentos de bloqueo, segundos de espera y días de expiración del log | `ZONT_DATALAKE_V` |
| `ZONTA_DATA_LAKE` | Tablas y campos clave por objeto de documento de modificación, con prioridad y datos de sincronización | `ZONT_DATALAKE_T` |
| `ZONTA_DL_ALIAS` | Alias de cada tabla | `ZONT_DATALAKE_A` |
| `ZONTA_DL_COLUMNS` | Alias de cada campo de una tabla | `ZONT_DATALAKE_C` |
| `ZONTA_DL_EXTKEY` | Customizing de claves del extractor | `ZONT_DATALAKE_E` |
| `ZONTA_DL_EXTFILT` | Customizing de filtros del extractor | `ZONT_DATALAKE_F` |
| `ZONTA_DL_PARAM` | Parámetros, una fila por variable | `ZONT_DATALAKE_K` |
| `ZONTA_CUST_DLEXT` | Customizing principal del extractor | `ZONT_DATALAKE_M` |
| `ZONTA_OBJ_DL` | Objeto de documento de modificación, proceso de negocio, tipo de datos y descripción | `ZONT_DATALAKE_O` |
| `ZONTA_DL_MKEY` | Campos clave por objeto de documento de modificación y tabla | `SM30` |

El contenido depende de las entidades que modele. Los manuales [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) y [Customizing Parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) describen cómo completarlas.

## 4. Crear el destino RFC (SM59)

El código envía datos mediante una conexión HTTP a un sistema externo.

1. Abra la transacción `SM59` y cree una conexión HTTP (tipo `G`) al sistema de destino. Siga el manual [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md).
2. Abra la tabla de parámetros con la transacción `ZONT_DATALAKE_K` e indique el nombre de la conexión como valor del parámetro `RFC_DESTINATION`. El código lee este parámetro cuando quien llama no pasa un destino.
3. Las llamadas que se ejecutan en background task usan el destino `NONE`, que es un destino estándar de SAP y no hace falta crearlo.

## 5. Continuar con los manuales de OneConnect

Los manuales de [oneconnect-docs](https://github.com/Onibex/oneconnect-docs) explican cómo configurar y operar OneConnect. El manual [SAP Transactions and Roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) lista las transacciones y autorizaciones que necesitan los usuarios.

← Anterior: [Importación con abapGit](01-import-with-abapgit.md) · Siguiente: [Manuales de uso](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE.
