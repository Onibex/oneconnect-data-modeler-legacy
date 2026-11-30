[English](../../en/04-reference/01-zonibex-dl.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Paquete ZONIBEX_DL

Esta página describe el propósito del paquete `ZONIBEX_DL`, sus áreas funcionales, puntos de entrada, tablas, los objetos estándar de SAP que utiliza y lo que necesita desde fuera del paquete.

## Propósito

El paquete `ZONIBEX_DL` contiene el código del lado de SAP de Onibex OneConnect Data Modeler V1 for SAP ECC. Captura documentos de negocio y datos maestros de SAP, lee las tablas y campos que define el customizing, construye documentos JSON y los envía por HTTP a OneConnect mediante un destino RFC. También contiene la gestión de alias, las pantallas de customizing y la visualización de logs.

**Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: los extractores de BW (ejecución en primer plano, en segundo plano y delta, y el verificador de extractores), el envío automático de pedidos de venta, entregas y facturas mediante la determinación de salidas, el menú de configuración de OneConnect, el editor visual de uniones de tablas y la carga de alias de campos desde Excel. Para el producto completo, escriba a contact@onibex.com.

## Áreas funcionales

- **Envío a OneConnect.** El grupo de funciones `ZONFG_DATA_LAKE` contiene los puntos de entrada del proceso: `ZONFM_ONE_CONNECT` (entrada principal habilitada para RFC), `ZONFM_ONE_CONNECT_COMMIT` y `ZONFM_ONE_CONNECT_MATERIAL` (variantes de tarea de actualización) y `ZONFM_SEND_CUSTOMTABLE_OC` (envía una tabla interna). La clase `ZONCL_ONECONNECT_PROCESS` lee el customizing, selecciona y prepara los datos y escribe los logs. La clase `ZONCL_JSON_DOCUMENT` construye el JSON y lo envía por HTTP. Los reportes `ZONRE_ONI_HIST_SPL` (por área de negocio y tipo de documento), `ZONRE_ONI_HIST_SPL_HR` (recursos humanos) y `ZONRE_SEND_CUSTOM_TABLE2` (cualquier tabla) envían datos existentes.
- **Proceso de salidas.** `ZONFM_JSON_ONEC` lee un registro de salida (NAST) y envía el documento relacionado. El include `ZON_NASTEDF0` contiene la rutina `JSON_SEND`, que lo llama. El programa de proceso de las clases de salida no forma parte de este repositorio. `ZONRE_OUTPUT_RELEASE` libera los registros de salida pendientes de documentos de venta seleccionados.
- **Enhancements.** Las implementaciones de BAdI y los enhancements capturan los cambios en su origen: punteros de cambio de clientes, proveedores y materiales (`ZCL_IM_ONBI_BDCP_BEFORE_WR`), pedidos de compra (`ZCL_IM_ONBI_PURCHDOC_POST`), clientes (`ZONCL_CUSTOMER_ADD_DATA`), documentos de material (`ZONCL_IM_MB_DOCUMENT_BADI`), transportes (`ZONCL_IM_ONBA_LE_SHIPMENT`), órdenes de producción (`ZONCL_WORKORDER_UPDATE`), infotipos de recursos humanos (`ZONCL_IM_ONIM_HRBAS00INFTY`, `ZONCL_IM_ONIM_HRPAD00INFTY`), entregas (`ZON_EI_LIEFERUNG_DELETE`) y documentos contables registrados (`ZONFM_INTERFACE_00001110`).
- **Eventos de workflow.** `ZONFM_ONEC_DEL_ANY` es un manejador de documentos de modificación que reenvía los borrados a `ZONFM_ONE_DELETE_GENERAL`. El tipo de objeto de negocio `ZBUSBOM` define las listas de materiales con los eventos `CREATED`, `CHANGED` y `DELETED`.
- **Configuración.** El module pool `ZONPG_ONEC_CUSTOMIZING` y el programa `ZONRE_DATALAKE` abren las tablas de customizing y SM59. Los grupos de funciones `ZONFG_DL_COLUMNS`, `ZONFG_DL_PARAM` y `ZONFG_KDOC` contienen diálogos de mantenimiento generados. `ZONRE_ONEC_FILLT` carga entradas por defecto en las tablas de customizing.
- **Gestión de alias.** `ZONRE_ONE_FILL_ALIAS` llena los alias de tablas y `ZONRE_DELETE_COLUMNS` elimina las entradas de columnas de campos que no existen en la versión de SAP instalada.
- **Monitoreo y logs.** `ZONRE_ONI_DISPLAY_LOG` muestra el log de aplicación, `ZONRE_ONI_DISP_LONG_LOG` muestra el log de ejecución detallado y `ZONRE_DELETE_LOGS` borra entradas de log por antigüedad. La clase de mensajes `ZON_CL_DL` contiene los mensajes del proceso.
- **Customizing de extractores.** `ZONRE_ONE_EXT_FILTERS` marca campos de extractores de BW como filtros seleccionables, y las tablas `ZONTA_CUST_DLEXT`, `ZONTA_DL_EXTKEY` y `ZONTA_DL_EXTFILT` contienen el customizing de los extractores. Los programas que ejecutan los extractores no forman parte de este repositorio.
- **Utilidades.** El grupo de tipos `ZONEC` y la clase `ZONCL_ONECONNECT_VALUES` contienen tipos y constantes compartidos. `ZONRE_ABAPGIT_STANDALONE` es la versión independiente de abapGit.

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| `ZONT_ONEC_CUS` | Abre las pantallas de customizing de OneConnect (`ZONPG_ONEC_CUSTOMIZING`). |
| `ZONT_DATALAKE` | Abre el acceso a los destinos RFC y a las tablas de customizing de Data Lake (`ZONRE_DATALAKE`). |
| `ZONT_DATALAKE_V`, `ZONT_DATALAKE_T`, `ZONT_DATALAKE_O` | Abren el mantenimiento de `ZONTA_CUST_DL`, `ZONTA_DATA_LAKE` y `ZONTA_OBJ_DL`. |
| `ZONT_DATALAKE_A`, `ZONT_DATALAKE_C` | Abren el mantenimiento de los alias de tablas (`ZONTA_DL_ALIAS`) y de campos (`ZONTA_DL_COLUMNS`). |
| `ZONT_DATALAKE_E`, `ZONT_DATALAKE_F`, `ZONT_DATALAKE_M` | Abren el mantenimiento de las claves (`ZONTA_DL_EXTKEY`), los filtros (`ZONTA_DL_EXTFILT`) y el customizing principal (`ZONTA_CUST_DLEXT`) de extractores. |
| `ZONT_DATALAKE_K` | Abre el mantenimiento de los parámetros (`ZONTA_DL_PARAM`). |
| `ZONT_ONEC_FILLT` | Carga entradas por defecto en las tablas de customizing de OneConnect (`ZONRE_ONEC_FILLT`). |
| `ZONT_ALIAS` | Llena los alias de tablas (`ZONRE_ONE_FILL_ALIAS`). |
| `ZONT_HIST_DL` | Extrae datos transaccionales o maestros por área de negocio y tipo de documento y los envía a OneConnect (`ZONRE_ONI_HIST_SPL`). |
| `ZONT_HIST_DL_HR` | Extrae datos de recursos humanos y los envía a OneConnect (`ZONRE_ONI_HIST_SPL_HR`). |
| `ZONT_ANY_TABLE` | Envía el contenido de cualquier tabla a OneConnect (`ZONRE_SEND_CUSTOM_TABLE`). |
| `ZONT_BWE_ADDF` | Marca campos de extractores de BW como filtros seleccionables (`ZONRE_ONE_EXT_FILTERS`). |
| `ZONE_CONECT_SOLUTION` | Abre el lanzador del envío de datos transaccionales y maestros (`ZONIN_EXT_ONE_CONNECT`). |
| `ZONT_ONEC_LOG` | Muestra el log de aplicación de OneConnect (`ZONRE_ONI_DISPLAY_LOG`). |
| `ZONT_LONGLOG` | Muestra el log de ejecución detallado (`ZONRE_ONI_DISP_LONG_LOG`). |
| `ZONTR_DELETELOG` | Borra entradas de log por antigüedad (`ZONRE_DELETE_LOGS`). |
| `ZONRE_DELETE_COLUMNS`, `ZONRE_OUTPUT_RELEASE` | Reportes que se inician con `SE38` o se programan como jobs en segundo plano. |

## Tablas

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_CUST_DL` | Por proceso de negocio, objeto de documento de modificación y tipo de mensaje: activación del event ID, registros por paquete, reintentos de verificación de bloqueo, segundos de espera y días de retención del log. Se mantiene con SM30; la lee el proceso de envío. | Configuración |
| `ZONTA_CUST_DLEXT` | Número de registros por paquete para cada extractor. Se mantiene con SM30. | Configuración |
| `ZONTA_DATA_LAKE` | Tablas y campos que se envían para cada objeto de documento de modificación y tipo de mensaje, con prioridad, fecha de última actualización, fecha de última sincronización e indicador de sincronización. Se mantiene con SM30; el proceso de envío la actualiza. | Configuración |
| `ZONTA_DL_ALIAS` | Nombre de alias de cada tabla enviada. Se mantiene con SM30 y la llenan los reportes de alias; se lee al aplicar alias a la salida. | Configuración |
| `ZONTA_DL_COLUMNS` | Alias de cada campo de cada tabla enviada. Se mantiene con SM30, la llena el reporte de llenado de alias, y se lee al construir la salida. | Configuración |
| `ZONTA_DL_EXTFILT` | Campos de filtro y su tipo de parámetro para cada extractor. Se mantiene con SM30. | Configuración |
| `ZONTA_DL_EXTKEY` | Campos clave de cada extractor. Se mantiene con SM30. | Configuración |
| `ZONTA_DL_MKEY` | Campos clave principales de cada tabla para un objeto de documento de modificación. Se mantiene mediante su vista de mantenimiento SM30. | Configuración |
| `ZONTA_DL_ORGST` | Texto de consulta para cada nombre de tabla (selección de estructura organizacional). Se mantiene mediante su vista de mantenimiento SM30. | Configuración |
| `ZONTA_DL_PARAM` | Parámetros generales en forma de tabla de variables (nombre, tipo, número, signo, opción, bajo, alto). El código lee `USE_ALIAS`, `RFC_DESTINATION` y varios parámetros de interlocutores y condiciones de precio. Se mantiene con SM30. | Configuración |
| `ZONTA_KDOC_CUST` | Jerarquía de documento del formato KDOC, por objeto de documento de modificación y tipo de mensaje: nivel, tabla, indicador de padre, tabla padre, clave primaria y secundaria. La lee el proceso de envío. | Configuración |
| `ZONTA_OBJ_DL` | Objetos de documento de modificación con su proceso de negocio, tipo de datos y descripción. Se mantiene con SM30 y la llena el reporte de llenado; la leen el proceso de envío y las pantallas de customizing. | Configuración |
| `ZONTA_ALIAS_FULL` | Unión de la tabla de alias de campos y la de alias de tablas, de modo que cada alias de campo se muestra con el alias de su tabla. Se mantiene con SM30/SE54 mediante el objeto de mantenimiento `ZONTA_ALIAS_FULLV`. | Configuración (vista) |
| `ZONTA_LOG_CON` | Log de conexión: hora de inicio y fin de la conexión en cada ejecución de un proceso (fecha, hora, objeto de documento de modificación, tipo de mensaje). Lo escribe el proceso de envío; lo borra el reporte de borrado de logs; se muestra en el reporte de log extendido. | Log |
| `ZONTA_LOG_EXT` | Log de extensión: un mensaje por registro enviado (tabla, clave, tipo de mensaje, ID, número, texto, código de retorno y respuesta). Lo escribe el proceso de envío; lo borra el reporte de borrado de logs; se muestra en el reporte de log extendido. | Log |
| `ZVBAK` | Tabla de trabajo de totales de documento (número de documento, valor neto, precio neto, peso bruto, importe de impuesto) usada como tipo de línea de la tabla de totales en el proceso de envío. | Tabla de trabajo (usada como tipo) |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo lo usa el paquete |
|---|---|---|
| `BDCP_BEFORE_WRITE` | BAdI | Envía el material, cliente o dirección detrás de los punteros de cambio de los tipos de mensaje `MATMAS`, `DEBMAS`, `DEBMAS2`, `ADR3MAS` y `ADRMAS`. |
| `ME_PURCHDOC_POSTED` | BAdI | Envía el pedido de compra registrado, o la solicitud de oferta. |
| `CUSTOMER_ADD_DATA` | BAdI | Envía el cliente grabado y dispara el evento `CREATED` o `CHANGED` del objeto de negocio `BUS1006`. |
| `MB_DOCUMENT_BADI` | BAdI | Envía cada documento de material. |
| `BADI_LE_SHIPMENT` | BAdI | Envía como borrados las claves de cabecera y posición de transportes borrados. |
| `HRBAS00INFTY`, `HRPAD00INFTY` | BAdIs | Envían registros de infotipos de gestión organizacional y de administración de personal. |
| `WORKORDER_UPDATE` | BAdI | Envía la orden de producción de la cabecera de orden. |
| `SD_COND_SAVE_A`, `IDOC_CREATION_CHECK` | BAdIs | Implementaciones disponibles como puntos de extensión para la grabación de condiciones y las verificaciones de datos de IDoc. |
| `LIEFERUNG_WRITE_DOCUMENT` (grupo de funciones `V50F`) | Enhancement hook | Informa los borrados de entregas a `ZONFM_ONE_DELETE_GENERAL`. |
| `ZPDL`, `ZDDL`, `ZFDL`, `ZTDL`, `ZODL`, `ZME1` | Clases de salida (NAST) | Asocian cada clase de salida con el documento que envía `ZONFM_JSON_ONEC`: pedido de venta, entrega, factura, transporte, pedido de compra y movimiento de mercancías. |
| `BUS1006` y otros tipos de objeto de negocio | Tipos de objeto BOR | Eventos que se disparan o se reciben mediante las vinculaciones de eventos (SWE2). |
| `SWE_EVENT_CREATE` | Módulo de función | Dispara eventos de objetos de negocio. |
| `TRFC_SET_QIN_PROPERTIES` | Módulo de función | Fija una cola de entrada con nombre antes del envío en segundo plano, de modo que los envíos de un mismo documento se ejecuten en orden. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE` | Módulos de función | Escriben el log de aplicación. |
| `DDIF_FIELDINFO_GET` | Módulo de función | Lee los metadatos de campos de las tablas enviadas. |
| `RFC_READ_HTTP_DESTINATION`, `CL_HTTP_CLIENT` | Módulo de función y clase | Leen los datos de conexión y envían el JSON al destino. |
| `KNA1`, `BUT000`, `BUT020` | Tablas | Resuelven números de cliente, interlocutor comercial y dirección. |
| `VTTK`, `VTTP`, `LIKP`, `LIPS`, `VBFA` | Tablas | Datos de transportes y entregas. |
| `FRE_DB_SO_CHG_POINTER_WRITE`, `CL_FRE_SWITCH_CHECK` | SAP Forecasting and Replenishment | Escriben punteros de cambio de pedidos de venta cuando la función está activa. |

## Dependencias fuera del paquete

- Los módulos de función `ZONFM_QUEUE_MANAGER`, `ZONFM_BUS2032_FROM_LIKP` y `ZONFM_COND_PRICE` son los módulos de función receptores de las vinculaciones de eventos de workflow. Deben existir en el sistema. Consulte [Pasos posteriores a la instalación](../02-installation/02-post-installation.md).
- Los tipos de objeto de negocio propios cuyos nombres empiezan con `Z` los usan las vinculaciones de eventos y deben existir en el sistema.
- El módulo de función `ZSDMF_UPD_FIN_TRANSPORTE` lo llama el módulo habilitado para RFC que fija la fecha de inicio o de fin de un transporte. Debe existir en el sistema.
- El objeto de log de aplicación `ZONE_CONNECT` y el destino RFC son customizing y se crean en cada sistema.

## Manuales relacionados

Los manuales de usuario describen cómo configurar y operar las funciones de este paquete. Consulte [Manuales de usuario](../03-user-manuals/README.md).

Para los objetos de desarrollo del paquete, consulte [Lista de objetos del paquete ZONIBEX_DL](02-object-list.md).

← Anterior: [Referencia](README.md) · Siguiente: [Lista de objetos del paquete ZONIBEX_DL](02-object-list.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE.
