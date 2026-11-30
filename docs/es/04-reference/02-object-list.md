[English](../../en/04-reference/02-object-list.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Lista de objetos del paquete ZONIBEX_DL

Objetos de desarrollo del paquete `ZONIBEX_DL` tal como se entregan en la carpeta [`abap/ZONIBEX_DL`](../../../abap/ZONIBEX_DL), agrupados por tipo de objeto, con el texto breve de SAP de cada objeto y su función. Los módulos de función se listan con su grupo de funciones.

El paquete contiene **264 objetos de desarrollo** y **18 módulos de función**.

El código de terceros se describe en [Avisos de terceros](../../../THIRD-PARTY-NOTICES.md).

| Tipo de objeto | Objetos |
|---|---:|
| [Programas e includes](#programas-e-includes) | 54 |
| [Transacciones](#transacciones) | 21 |
| [Grupos de funciones](#grupos-de-funciones) | 6 |
| [Clases](#clases) | 15 |
| [Implementaciones de ampliación](#implementaciones-de-ampliación) | 5 |
| [Implementaciones de BAdI](#implementaciones-de-badi) | 6 |
| [Tipos de objeto de negocio](#tipos-de-objeto-de-negocio) | 1 |
| [Servicios ICF](#servicios-icf) | 4 |
| [Clases de mensajes](#clases-de-mensajes) | 1 |
| [Tablas y estructuras](#tablas-y-estructuras) | 34 |
| [Vistas](#vistas) | 1 |
| [Objetos de mantenimiento de tablas](#objetos-de-mantenimiento-de-tablas) | 16 |
| [Tipos de tabla](#tipos-de-tabla) | 44 |
| [Elementos de datos](#elementos-de-datos) | 48 |
| [Dominios](#dominios) | 7 |
| [Grupos de tipos](#grupos-de-tipos) | 1 |
| [Módulos de función](#módulos-de-función) | 18 |

## Programas e includes

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZBUSBOM` |  | Grupo de subrutinas que define un objeto de negocio identificado por la categoría y el número de lista de materiales. |
| `ZON_NASTEDF0` |  | Include con la rutina JSON_SEND que pasa un registro de salida (NAST) al módulo de funciones ZONFM_JSON_ONEC para su envío. El programa de proceso que lo incluye no forma parte de este repositorio. |
| `ZONIN_DL_IDOC_F01` |  | Include con los formularios SEND_INFO y SEND_IDOC para enviar información por IDoc; SEND_IDOC no contiene instrucciones. |
| `ZONIN_DL_IDOC_TOP` |  | Include superior de los formularios de envío por IDoc; no contiene declaraciones. |
| `ZONIN_EXT_ONE_CONNECT` |  | Grupo de módulos con una pantalla de acceso que abre el programa de envío de datos transaccionales y maestros (ZONT_HIST_DL). |
| `ZONIN_EXT_ONE_CONNECT_STATUO01` |  | Include del grupo de módulos ZONIN_EXT_ONE_CONNECT que establece el status de interfaz de la pantalla 0100. |
| `ZONIN_EXT_ONE_CONNECT_USER_I01` |  | Include del grupo de módulos ZONIN_EXT_ONE_CONNECT que trata los comandos de la pantalla 0100 y llama a la transacción ZONT_HIST_DL. |
| `ZONIN_ONE_FILL_ALIAS_FORM` |  | Include de ZONRE_ONE_FILL_ALIAS con el tratamiento de la pantalla de selección y la rutina que llena la tabla de alias. |
| `ZONIN_ONE_FILL_ALIAS_SEL` |  | Include de ZONRE_ONE_FILL_ALIAS con la pantalla de selección: todas las tablas o seleccionadas, nombres cortos o medios y una opción de simulación. |
| `ZONIN_ONE_FILL_ALIAS_TOP` |  | Include superior de ZONRE_ONE_FILL_ALIAS con sus declaraciones globales. |
| `ZONIN_ONEC_CUSTOMIZING_F01` |  | Include del grupo de módulos ZONPG_ONEC_CUSTOMIZING: rutinas de formulario de las pantallas de customizing, incluidas la inicialización de objetos y el logotipo. |
| `ZONIN_ONEC_CUSTOMIZING_MODULE` |  | Include del grupo de módulos ZONPG_ONEC_CUSTOMIZING: módulo de lista desplegable para la clase de objeto de documentos de modificación. |
| `ZONIN_ONEC_CUSTOMIZING_PAI` |  | Include del grupo de módulos ZONPG_ONEC_CUSTOMIZING: tratamiento de comandos de usuario que abre las transacciones de configuración. |
| `ZONIN_ONEC_CUSTOMIZING_PBO` |  | Include del grupo de módulos ZONPG_ONEC_CUSTOMIZING: módulos de preparación de pantalla. |
| `ZONIN_ONEC_CUSTOMIZING_TOP` |  | Include del grupo de módulos ZONPG_ONEC_CUSTOMIZING: datos globales, referencias al generador de queries y objetos de árbol. |
| `ZONIN_ONEC_FILLT_F01` |  | Include de ZONRE_ONEC_FILLT con las rutinas que cargan entradas predeterminadas en las tablas de customizing principal, de procesos de negocio y de alias. |
| `ZONIN_ONI_HIST_SPL_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include de ZONRE_ONI_HIST_SPL con las rutinas de formulario que leen los datos y los envían a OneConnect. |
| `ZONIN_ONI_HIST_SPL_HR_F` |  | Include de ZONRE_ONI_HIST_SPL_HR con las rutinas de formulario que leen los datos y los envían a OneConnect. |
| `ZONIN_ONI_HIST_SPL_HR_S` |  | Include de ZONRE_ONI_HIST_SPL_HR con la pantalla de selección: estructura de personal u organizativa, fechas, infotipos, subtipos y filtros de objeto. |
| `ZONIN_ONI_HIST_SPL_HR_T` |  | Include de ZONRE_ONI_HIST_SPL_HR con las declaraciones globales. |
| `ZONIN_ONI_HIST_SPL_NEW__S` |  | Include de ZONRE_ONI_HIST_SPL_NEW con la pantalla de selección: área de negocio, datos transaccionales o maestros y tipo de documento. |
| `ZONIN_ONI_HIST_SPL_NEW__T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include de ZONRE_ONI_HIST_SPL_NEW con las declaraciones globales. |
| `ZONIN_ONI_HIST_SPL_NEW_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include de ZONRE_ONI_HIST_SPL_NEW con las rutinas de formulario que leen los datos y los envían a OneConnect. |
| `ZONIN_ONI_HIST_SPL_S` |  | Include de ZONRE_ONI_HIST_SPL con la pantalla de selección: área de negocio, datos transaccionales o maestros y tipo de documento. |
| `ZONIN_ONI_HIST_SPL_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include de ZONRE_ONI_HIST_SPL con las declaraciones globales. |
| `ZONIN_ONI_SO_F` | Include ZONIN_ONI_SO_EXPORT_F01 | Include de ZONRE_ONI_SO para la exportación de pedidos de venta: rutinas de formulario. |
| `ZONIN_ONI_SO_S` |  | Include de ZONRE_ONI_SO para la exportación de pedidos de venta: pantalla de selección. |
| `ZONIN_ONI_SO_T` | Include ZONIN_ONI_SO_EXPORT_TOP | Include de ZONRE_ONI_SO para la exportación de pedidos de venta: declaraciones globales. |
| `ZONIN_UPLOAD_ALIAS_F00` |  | Include de ZONRE_UPLOAD_ALIAS con las rutinas que actualizan la tabla de alias. |
| `ZONIN_UPLOAD_ALIAS_TOP` |  | Include de ZONRE_UPLOAD_ALIAS con la pantalla de selección (archivo, libro, última fila, opción de borrado) y las declaraciones. |
| `ZONPG_ONEC_CUSTOMIZING` |  | Grupo de módulos de las pantallas de customizing de OneConnect, con navegación por árbol y generación de fuentes de datos de queries. |
| `ZONRE_ABAPGIT_STANDALONE` | ZABAPGIT_STANDALONE | Versión autónoma de abapGit, el cliente Git de código abierto para ABAP, incluida con el paquete. |
| `ZONRE_DATALAKE` |  | Grupo de módulos con una pantalla para abrir los destinos RFC y las tablas de customizing del data lake. |
| `ZONRE_DATALAKE_PAI` |  | Include del grupo de módulos ZONRE_DATALAKE que abre SM59 o la transacción de la tabla de customizing elegida. |
| `ZONRE_DATALAKE_PBO` |  | Include del grupo de módulos ZONRE_DATALAKE con los módulos de preparación de pantalla. |
| `ZONRE_DATALAKE_TOP` |  | Include del grupo de módulos ZONRE_DATALAKE con sus tablas y campos de opciones de pantalla. |
| `ZONRE_DELETE_COLUMNS` | Delete Columns according to SAP version | Elimina entradas de la tabla ZONTA_DL_COLUMNS de campos que no existen en la versión de SAP instalada. |
| `ZONRE_DELETE_LOGS` |  | Elimina las entradas de log de OneConnect con más antigüedad que un número de días dado de las tablas ZONTA_LOG_EXT y ZONTA_LOG_CON. |
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Marca un campo de un extractor BW como seleccionable para poder usarlo como filtro. |
| `ZONRE_ONE_FILL_ALIAS` | Program to Fill alias tabledata | Llena la tabla ZONTA_DL_ALIAS con alias cortos o medios para todas las tablas o una selección de ellas. |
| `ZONRE_ONEC_FILLT` | Fill tables | Carga entradas predeterminadas en las tablas de customizing principal, de procesos de negocio, de customizing y de alias de OneConnect. |
| `ZONRE_ONI_DISP_LONG_LOG` | One Connect Display long log | Muestra el log detallado de ejecuciones de OneConnect con la respuesta y los tiempos de conexión de las tablas ZONTA_LOG_EXT y ZONTA_LOG_CON. |
| `ZONRE_ONI_DISPLAY_LOG` | One Connect Report Log | Muestra el log de aplicación de OneConnect filtrado por fecha, tabla, clave, usuario, código y programa, con errores, éxitos, avisos o todos. |
| `ZONRE_ONI_DISPLAY_LOG_F01` |  | Include de ZONRE_ONI_DISPLAY_LOG con las rutinas de formulario que leen y muestran el log. |
| `ZONRE_ONI_DISPLAY_LOG_SEL` |  | Include de ZONRE_ONI_DISPLAY_LOG con la pantalla de selección. |
| `ZONRE_ONI_DISPLAY_LOG_TOP` |  | Include de ZONRE_ONI_DISPLAY_LOG con las declaraciones globales. |
| `ZONRE_ONI_HIST_SPL` | - Onibex One Connect - | Extrae datos transaccionales o maestros por área de negocio y tipo de documento y los envía a OneConnect. |
| `ZONRE_ONI_HIST_SPL_HR` | - Onibex One Connect - | Extrae datos de recursos humanos, por infotipos de personal o por objetos de la estructura organizativa, y los envía a OneConnect. |
| `ZONRE_ONI_HIST_SPL_NEW` | Onibex One Connect - | Extrae datos transaccionales o maestros por área de negocio y tipo de documento, con la opción de estructura organizativa, y los envía a OneConnect. |
| `ZONRE_ONI_SO` | Onibex Sales Order Export | Informe de exportación de pedidos de venta (historial de pedidos) para enviar documentos de venta a OneConnect. |
| `ZONRE_OUTPUT_RELEASE` | Output release | Libera los registros de salida (NAST) pendientes de documentos de venta seleccionados ejecutando el programa estándar de proceso de salidas RSNAST00. |
| `ZONRE_SEND_CUSTOM_TABLE` | Send internal table | Envía el contenido de una tabla elegida, opcionalmente filtrado por una consulta, a un destino RFC. |
| `ZONRE_SEND_CUSTOM_TABLE2` | Send internal table | Envía el contenido de una tabla elegida, opcionalmente filtrado por una consulta, a un destino RFC llamando al módulo de funciones ZONFM_ONE_CONNECT. |
| `ZONRE_UPLOAD_ALIAS` | Upload Alias | Pantalla de selección y actualización de la tabla de alias; la lectura del archivo Excel no está disponible en esta edición. |

## Transacciones

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONE_CONECT_SOLUTION` | One Connect Solution | Abre el grupo de módulos ZONIN_EXT_ONE_CONNECT, un acceso al envío de datos transaccionales y maestros. |
| `ZONT_ALIAS` | One Connect Transactional/Master Dat | Abre ZONRE_ONE_FILL_ALIAS para llenar la tabla de alias. |
| `ZONT_ANY_TABLE` | Send Any table | Abre ZONRE_SEND_CUSTOM_TABLE para enviar a OneConnect el contenido de cualquier tabla. |
| `ZONT_BWE_ADDF` | One Connect Add Filters to Extractor | Abre ZONRE_ONE_EXT_FILTERS para marcar campos de extractores BW como filtros seleccionables. |
| `ZONT_DATALAKE` | SAP - Data Lake | Abre el grupo de módulos ZONRE_DATALAKE para acceder a los destinos RFC y a las tablas de customizing del data lake. |
| `ZONT_DATALAKE_A` | Alias Table | Abre la tabla de alias (ZONTA_DL_ALIAS) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_C` | Columns customizing | Abre la tabla de customizing de columnas (ZONTA_DL_COLUMNS) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_E` | Extractor key customization | Abre la tabla de claves de extractores (ZONTA_DL_EXTKEY) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_F` | Extractor customizing filter | Abre la tabla de filtros de extractores (ZONTA_DL_EXTFILT) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_K` | zonta_dl_param | Abre la tabla de parámetros (ZONTA_DL_PARAM) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_M` | Extractor main customization | Abre la vista de customizing principal de extractores (ZONTA_CUST_DLEXT) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_O` | Object Customizing | Abre la tabla de customizing de objetos (ZONTA_OBJ_DL) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_T` | ZONTA_DATA_LAKE | Abre la tabla del data lake (ZONTA_DATA_LAKE) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_DATALAKE_V` | Customizing Table for One Connect | Abre la tabla de customizing principal de OneConnect (ZONTA_CUST_DL) en modo visualización mediante el mantenimiento SM30. |
| `ZONT_HIST_DL` | One Connect Transactional/Master Dat | Abre ZONRE_ONI_HIST_SPL para extraer datos transaccionales o maestros y enviarlos a OneConnect. |
| `ZONT_HIST_DL_HR` | One Connect Transactional/Master Dat | Abre ZONRE_ONI_HIST_SPL_HR para extraer datos de recursos humanos y enviarlos a OneConnect. |
| `ZONT_LONGLOG` | ONIBEX One Connect Display long log | Abre ZONRE_ONI_DISP_LONG_LOG para mostrar el log detallado de ejecuciones de OneConnect. |
| `ZONT_ONEC_CUS` | One Connect Customizing | Abre el grupo de módulos ZONPG_ONEC_CUSTOMIZING, las pantallas de customizing de OneConnect. |
| `ZONT_ONEC_FILLT` | One Connect Add Filters to Extractor | Abre ZONRE_ONEC_FILLT para cargar entradas predeterminadas en las tablas de customizing de OneConnect. |
| `ZONT_ONEC_LOG` | One Connect Transactional Log | Abre ZONRE_ONI_DISPLAY_LOG para mostrar el log de aplicación de OneConnect. |
| `ZONTR_DELETELOG` | Delete Logs | Abre ZONRE_DELETE_LOGS para eliminar entradas de log de OneConnect según su antigüedad. |

## Grupos de funciones

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONFG_DATA_LAKE` |  | Grupo de funciones con los puntos de entrada de OneConnect (envío, proceso de salidas, apoyo a borrados) y el mantenimiento generado de las tablas de customizing y de la vista de alias. |
| `ZONFG_DATA_LAKE_MAIN` |  | Grupo de funciones que contiene solo su programa principal y la declaración de datos globales, sin módulos de función. |
| `ZONFG_DL_COLUMNS` |  | Grupo de funciones con el diálogo de mantenimiento generado (nivel superior e inferior) de la tabla de definición de columnas ZONTA_DL_COLUMNS. |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | Grupo de funciones con el diálogo de mantenimiento generado (nivel superior e inferior) de la tabla de parámetros ZONTA_DL_PARAM. |
| `ZONFG_KDOC` | KDOC Function group | Grupo de funciones "KDOC Function group" con el diálogo de mantenimiento generado (nivel superior e inferior) de la tabla de customizing KDOC ZONTA_KDOC_CUST. |
| `ZONFG_OC_DELETION` | One Connect Deletion | Grupo de funciones "One Connect Deletion" con los módulos que detectan registros borrados a partir de documentos de modificación y envían los borrados a OneConnect. |

## Clases

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZCL_IM_BDCP_BEFORE_WRITE` | Cl.implement.p.cl.add-in ZBDCP_BEFORE_WRITE | Implementación del BAdI BDCP_BEFORE_WRITE que envía a OneConnect el material o cliente de los punteros de cambio MATMAS, DEBMAS y de direcciones. |
| `ZCL_IM_ONBI_BDCP_BEFORE_WR` | Imp. class for BAdI imp. ZONBI_BDCP_BEFORE_WR | Implementación del BAdI BDCP_BEFORE_WRITE que envía a OneConnect el material o cliente de los punteros de cambio MATMAS, DEBMAS y de direcciones. |
| `ZCL_IM_ONBI_IDOC_CREA_CHCK` | Imp. class for BAdI imp. ZONBI_IDOC_CREA_CHCK | Clase de implementación del BAdI IDOC_CREATION_CHECK, disponible como punto de extensión para verificaciones de datos de IDoc. |
| `ZCL_IM_ONBI_PURCHDOC_POST` | Cl.implement.p.cl.add-in ZONBI_PURCHDOC_POST | Implementación del BAdI ME_PURCHDOC_POSTED que envía a OneConnect un pedido de compra o solicitud de oferta registrado en una tarea en segundo plano. |
| `ZONCL_CUSTOMER_ADD_DATA` |  | Implementación del BAdI CUSTOMER_ADD_DATA que envía a OneConnect el cliente grabado y dispara el evento CREATED o CHANGED del tipo de objeto BUS1006. |
| `ZONCL_IM_MB_DOCUMENT_BADI` | Imp. class for BAdI imp. ZONBA_MB_DOCUMENT_BA | Implementación del BAdI MB_DOCUMENT_BADI que envía a OneConnect cada documento de material, por número y año, antes de la actualización. |
| `ZONCL_IM_ONBA_LE_SHIPMENT` | Imp. class for BAdI imp. ZONBA_LE_SHIPMENT | Implementación del BAdI BADI_LE_SHIPMENT que envía a OneConnect las claves de cabecera y posición de transporte borradas al grabar un transporte. |
| `ZONCL_IM_ONBI_PCOND_SAVE_A` | Imp. class for BAdI imp. ZONBI_PCOND_SAVE_A | Clase de implementación del BAdI SD_COND_SAVE_A, disponible como punto de extensión para la grabación de condiciones. |
| `ZONCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY | Implementación del BAdI HRBAS00INFTY que envía a OneConnect los registros de infotipos de gestión organizacional modificados durante la actualización. |
| `ZONCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY | Implementación del BAdI HRPAD00INFTY que envía a OneConnect el infotipo de administración de personal grabado de un empleado durante la actualización. |
| `ZONCL_IM_ONIM_SD_COND_SAVE_A` | Imp. class for BAdI imp. ZONIM_SD_COND_SAVE_A | Clase de implementación del BAdI SD_COND_SAVE_A para precios, disponible como punto de extensión para la grabación de condiciones. |
| `ZONCL_JSON_DOCUMENT` | JSON Document | Construye documentos JSON a partir de datos, tablas y estructuras y los envía por HTTP al destino que recibe los datos, con verificación de la conexión y registro del intercambio. |
| `ZONCL_ONECONNECT_PROCESS` | ONIBEX Iventory and Price Inteface | Clase central del paquete: lee el customizing, selecciona y prepara los datos de cada objeto de negocio, construye el JSON, lo envía y escribe los logs, incluidos los datos borrados. |
| `ZONCL_ONECONNECT_VALUES` | One Connect values | Constantes compartidas por el paquete: nombres de procesos de negocio, clases de objeto BOR, tipos de salida, nombres de parámetros y nombres de campos de selección. |
| `ZONCL_WORKORDER_UPDATE` |  | Implementación del BAdI WORKORDER_UPDATE que envía a OneConnect la orden de producción de la cabecera de orden antes de la actualización. |

## Implementaciones de ampliación

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZON_EI_DRUCK_PRUEFEN` | Inventory Managment output | Implementación de enhancement de tipo hook sobre el programa SAPMM07M con el texto "Inventory Management output". |
| `ZON_EI_LIEFERUNG_DELETE` | Deletion of Deliveries | Enhancement de tipo hook al inicio de LIEFERUNG_WRITE_DOCUMENT del grupo de funciones V50F para borrados de entregas, que referencia a ZONFM_ONE_DELETE_GENERAL. |
| `ZON_EI_MB_DOCUMENT_BADI` | Inventory Mgmt One Connect | Implementación de BAdI ZONBA_MB_DOCUMENT_BA en el enhancement spot MB_GOODSMOVEMENT para el BAdI MB_DOCUMENT_BADI, implementada por ZONCL_IM_MB_DOCUMENT_BADI. |
| `ZON_EI_WORKORDER_UPDATE` |  | Implementación de BAdI en el enhancement spot WORKORDER_UPDATE para el BAdI WORKORDER_UPDATE, implementada por ZONCL_WORKORDER_UPDATE. |
| `ZONEI_CUSTOMER_ADD_DATA` | OneConnect Customer | Implementación de BAdI ZONBI_CUSTOMER_ADD_DATA en el enhancement spot CUSTOMER_ADD_DATA para el BAdI CUSTOMER_ADD_DATA, implementada por ZONCL_CUSTOMER_ADD_DATA. |

## Implementaciones de BAdI

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONBA_LE_SHIPMENT` | BADI for shipment deletion - One Connect | Implementación activa del BAdI BADI_LE_SHIPMENT (interfaz IF_EX_BADI_LE_SHIPMENT) para el borrado de transportes, implementada por ZONCL_IM_ONBA_LE_SHIPMENT. |
| `ZONBA_MB_DOCUMENT_BA` | Implementation for Inventory Mgmt One Connect | Implementación activa del BAdI MB_DOCUMENT_BADI (interfaz IF_EX_MB_DOCUMENT_BADI) para gestión de inventarios, implementada por ZONCL_IM_MB_DOCUMENT_BADI. |
| `ZONBI_BDCP_BEFORE_WR` | Implementacion BDCP_BEFORE_WRITE | Implementación activa del BAdI BDCP_BEFORE_WRITE (interfaz IF_EX_BDCP_BEFORE_WRITE) filtrada por ADRMAS, DEBMAS, DESADV, LOIPRO, MATMAS y SHPADV, implementada por ZCL_IM_ONBI_BDCP_BEFORE_WR. |
| `ZONBI_IDOC_CREA_CHCK` | Idoc Crea Check | Implementación activa del BAdI IDOC_CREATION_CHECK (interfaz IF_EX_IDOC_CREATION_CHECK), implementada por ZCL_IM_ONBI_IDOC_CREA_CHCK. |
| `ZONBI_PURCHDOC_POST` | OneConnect Purchase Order Real Time | Implementación activa del BAdI ME_PURCHDOC_POSTED (interfaz IF_EX_ME_PURCHDOC_POSTED) para pedidos de compra en tiempo real, implementada por ZCL_IM_ONBI_PURCHDOC_POST. |
| `ZONIM_SD_COND_SAVE_A` | One Connect Pricing | Implementación del BAdI SD_COND_SAVE_A (interfaz IF_EX_SD_COND_SAVE_A) para precios, implementada por ZONCL_IM_ONIM_SD_COND_SAVE_A. |

## Tipos de objeto de negocio

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZBUSBOM` |  | Tipo de objeto BOR para listas de materiales, con clave de categoría y número de lista, con los eventos CREATED, CHANGED y DELETED y el método Display. |

## Servicios ICF

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `/sap/CED10048/` |  | Servicio OData de SAP Gateway con alias ZON_EXTRACTOR_FI_SRV, publicado bajo el nodo /sap y atendido por el manejador OData de SAP Gateway. |
| `/sap/opu/odata/sap/CED10048/` |  | Servicio OData de SAP Gateway con alias ZON_EXTRACTOR_FI_SRV, publicado bajo /sap/opu/odata/sap y atendido por el manejador OData de SAP Gateway. |
| `/sap/opu/odata/sap/CED10049/` |  | Servicio OData de SAP Gateway con alias ZON_EXTRACTOR_FI_1_SRV, publicado bajo /sap/opu/odata/sap y atendido por el manejador OData de SAP Gateway. |
| `/sap/CED10049/` |  | Servicio OData de SAP Gateway con alias ZON_EXTRACTOR_FI_1_SRV, publicado bajo el nodo /sap y atendido por el manejador OData de SAP Gateway. |

## Clases de mensajes

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZON_CL_DL` |  | Clase de mensajes con 18 mensajes de resultados de OneConnect: enviado o sin datos, endpoint no definido, error de envío a Apache Kafka®, creación de jobs, customizing de extractores y actualización de columnas. |

## Tablas y estructuras

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZJSON_KEY_VALUE` | Estructura para JSON | Par clave y valor de cadenas usado para construir contenido JSON. |
| `ZON_DL` |  | Estructura de fila de log de un envío: objeto de documento de modificación, tipo de mensaje, ID de objeto, fecha, hora, usuario, estado y textos de estado en inglés y español. |
| `ZON_STOJTB` | data | Nombre de tipo de objeto. |
| `ZON_STRSDSSELOPT` | Structure for One Connect |  |
| `ZONST_DATA` | EOSii-991 | Estructura con un único campo de cadena que contiene datos sin formato. |
| `ZONST_DELETION` | Deleted rows in change pointers |  |
| `ZONST_EVENTID` | Structure for Eventid |  |
| `ZONST_EVENTID_DATA` | Structure for EventID Data |  |
| `ZONST_EXCEL_TABLELINE` | Excel table line |  |
| `ZONST_IFC` | Structure IFC |  |
| `ZONST_JSON_KEY_VALUE` |  | Par clave y valor de cadenas usado para construir contenido JSON. |
| `ZONST_KDOC_BASE` | KDOC structure |  |
| `ZONST_LOG_EXT` | Structure for Log extension |  |
| `ZONST_LOG_EXT_ALV` | Structure for Log in ALV |  |
| `ZONST_LOG_EXTU` | Structure for Log |  |
| `ZONST_METADATA` | Table Metadata |  |
| `ZONST_PARAMETERS` | Parameters for One Connect |  |
| `ZONST_RFC_DB_FLD` |  | Entrada de lista de campos de una tabla: nombre, desplazamiento, longitud, tipo, texto e indicador de clave. |
| `ZONTA_CUST_DL` | General Customizing for One Connect | Por proceso de negocio, objeto de documento de modificación y tipo de mensaje: activación del event ID, registros por paquete, reintentos de verificación de bloqueo, segundos de espera y días de retención del log. Se mantiene con SM30; la lee el proceso de envío. |
| `ZONTA_CUST_DLEXT` | Customizing for One Connect Extractor | Número de registros por paquete para cada extractor. Se mantiene con SM30. |
| `ZONTA_DATA_LAKE` | Module Customization for One Connect | Tablas y campos que se envían para cada objeto de documento de modificación y tipo de mensaje, con prioridad, fecha de última actualización, fecha de última sincronización e indicador de sincronización. Se mantiene con SM30; el proceso de envío la actualiza. |
| `ZONTA_DL_ALIAS` | Column Definition for One Connect | Nombre de alias de cada tabla enviada. Se mantiene con SM30 y la llenan los reportes de alias; se lee al aplicar alias a la salida. |
| `ZONTA_DL_COLUMNS` | Column Definition for One Connect | Alias de cada campo de cada tabla enviada. Se mantiene con SM30, la llenan los reportes de llenado y de carga de alias, y se lee al construir la salida. |
| `ZONTA_DL_EXTFILT` | Filters for One Connect Extractor | Campos de filtro y su tipo de parámetro para cada extractor. Se mantiene con SM30. |
| `ZONTA_DL_EXTKEY` | Extractor Key for One Connect | Campos clave de cada extractor. Se mantiene con SM30. |
| `ZONTA_DL_MKEY` | Main Tables defined for Business processes | Campos clave principales de cada tabla para un objeto de documento de modificación. Se mantiene mediante su vista de mantenimiento SM30; ningún código ABAP del paquete la lee directamente. |
| `ZONTA_DL_ORGST` | Organizational Structure for One Connect | Texto de consulta para cada nombre de tabla (selección de estructura organizacional). Se mantiene mediante su vista de mantenimiento SM30; ningún código ABAP del paquete la lee directamente. |
| `ZONTA_DL_PARAM` | Parameter Customizing for One Connect | Parámetros generales en forma de tabla de variables (nombre, tipo, número, signo, opción, bajo, alto). El código lee USE_ALIAS, RFC_DESTINATION y varios parámetros de interlocutores y condiciones de precio. Se mantiene con SM30. |
| `ZONTA_INVENTORY` | Material Documents | Estructura de posición de documento de material por material, centro y almacén (clave más campos de cabecera y posición del documento). Ningún código ABAP del paquete la referencia. |
| `ZONTA_KDOC_CUST` | KDOC Customizing | Jerarquía de documento del formato KDOC, por objeto de documento de modificación y tipo de mensaje: nivel, tabla, indicador de padre, tabla padre, clave primaria y secundaria. La lee el proceso de envío. |
| `ZONTA_LOG_CON` | Connection log One Connect | Log de conexión: hora de inicio y fin de la conexión en cada ejecución de un proceso (fecha, hora, objeto de documento de modificación, tipo de mensaje). Lo escribe el proceso de envío; lo borra el reporte de borrado de logs; se muestra en el reporte de log extendido. |
| `ZONTA_LOG_EXT` | Extension log for One Connect | Log de extensión: un mensaje por registro enviado (tabla, clave, tipo de mensaje, ID, número, texto, código de retorno y respuesta). Lo escribe el proceso de envío; lo borra el reporte de borrado de logs; se muestra en el reporte de log extendido. |
| `ZONTA_OBJ_DL` | Object Customizing for One Connect | Objetos de documento de modificación con su proceso de negocio, tipo de datos y descripción. Se mantiene con SM30 y la llena el reporte de llenado; la leen el proceso de envío y las pantallas de customizing. |
| `ZVBAK` | Special table | Tabla de trabajo de totales de documento (número de documento, valor neto, precio neto, peso bruto, importe de impuesto) usada como tipo de línea de la tabla de totales en el proceso de envío; el código solo la usa como tipo. |

## Vistas

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONTA_ALIAS_FULL` | Alias view | Unión de la tabla de alias de campos y la de alias de tablas, de modo que cada alias de campo se muestra con el alias de su tabla. Se mantiene con SM30/SE54 mediante el objeto de mantenimiento ZONTA_ALIAS_FULLV. |

## Objetos de mantenimiento de tablas

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONTA_ALIAS_FULLV` | Alias view | Objeto de mantenimiento (SM30/SE54) de la vista ZONTA_ALIAS_FULL; generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_CUST_DLEXTS` | Customizing for One Connect Extractor | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_CUST_DLEXT (transacción SM30 ZONT_DATALAKE_M); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_CUST_DLS` | General Customizing for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_CUST_DL (transacción SM30 ZONT_DATALAKE_V); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DATA_LAKES` | Module Customization for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DATA_LAKE (transacción SM30 ZONT_DATALAKE_T); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_ALIASS` | Column Definition for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_ALIAS (transacción SM30 ZONT_DATALAKE_A); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_COLUMNSS` | Column Definition for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_COLUMNS (transacción SM30 ZONT_DATALAKE_C); generado en el grupo de funciones ZONFG_DL_COLUMNS. |
| `ZONTA_DL_EXTFILTS` | Filters for One Connect Extractor | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_EXTFILT (transacción SM30 ZONT_DATALAKE_F); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_EXTKEY (transacción SM30 ZONT_DATALAKE_E); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_MKEYS` | Main Tables defined for Business processes | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_MKEY; generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_ORGSTS` | Organizational Structure for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_ORGST; generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_DL_PARAM (transacción SM30 ZONT_DATALAKE_K); generado en el grupo de funciones ZONFG_DL_PARAM. |
| `ZONTA_DRIVERSS` |  | Objeto de mantenimiento (SM30/SE54) sin texto; su tabla y su grupo de funciones no están definidos en el paquete. |
| `ZONTA_INSURANCES` |  | Objeto de mantenimiento (SM30/SE54) sin texto; su tabla y su grupo de funciones no están definidos en el paquete. |
| `ZONTA_KDOC_CUSTS` | KDOC Customizing | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_KDOC_CUST; generado en el grupo de funciones ZONFG_KDOC. |
| `ZONTA_OBJ_DLS` | Object Customizing for One Connect | Objeto de mantenimiento (SM30/SE54) de la tabla ZONTA_OBJ_DL (transacción SM30 ZONT_DATALAKE_O); generado en el grupo de funciones ZONFG_DATA_LAKE. |
| `ZONTA_VEHICLES` |  | Objeto de mantenimiento (SM30/SE54) sin texto; su tabla y su grupo de funciones no están definidos en el paquete. |

## Tipos de tabla

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZJSON_KEY_VALUE_T` |  | Tabla de pares clave y valor JSON. |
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
| `ZONTT_DATA` |  | Tabla de filas de datos de cadena sin formato. |
| `ZONTT_DELETION` |  | Tabla de entradas de punteros de modificación borradas. |
| `ZONTT_EBAN` | Table type EBAN |  |
| `ZONTT_EKKO` | Table type EKKO |  |
| `ZONTT_EKPO` | Table type EKPO |  |
| `ZONTT_EVENTID_DATA` | Table type for EventID Data |  |
| `ZONTT_FPLA` |  | Tipo de tabla de datos de cabecera de plan de facturación (FPLA). |
| `ZONTT_IFC` | Table type IFC |  |
| `ZONTT_JSON_KEY_VALUE_T` |  | Tabla de pares clave y valor JSON. |
| `ZONTT_KDOC_BASE` | KDOC base table |  |
| `ZONTT_KNA1` | Table type KNA1 |  |
| `ZONTT_KONH` | Table type KONH |  |
| `ZONTT_KONP` |  | Tipo de tabla de posiciones de condición (KONP). |
| `ZONTT_LFA1` | Table type LFA1 |  |
| `ZONTT_LIKP` | Table type LIKP |  |
| `ZONTT_LOG_EXT` |  | Tabla de mensajes del log de extensión. |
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

## Elementos de datos

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZEMDE_RESPONSE` | Response message |  |
| `ZON_EXTR` | Extractor name |  |
| `ZON_TYPE` | Parameter type |  |
| `ZONDE_ALIASF` | Field Alias |  |
| `ZONDE_ALIAST` | Table Alias |  |
| `ZONDE_AUART` | Tipo de documento | Tipo de documento. |
| `ZONDE_CHAR60` | Char60 |  |
| `ZONDE_CHECKT` | Number of times to verify locked object |  |
| `ZONDE_DESC_OBJECT` | Data lake object type |  |
| `ZONDE_DESCRIP` | Description |  |
| `ZONDE_DOC` | Documento | Documento. |
| `ZONDE_END_CON` | End connection time |  |
| `ZONDE_EVENTID` | Event ID |  |
| `ZONDE_EVENTIDACT` | Event ID Active |  |
| `ZONDE_EXPLOG` | Number of days for log Expiration |  |
| `ZONDE_ID_OBJECT` | Tipo de objeto Data lake | Tipo de objeto del data lake. |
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
| `ZONDE_NROBJ` | ID de objeto | ID de objeto. |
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

## Dominios

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZOND_NROBJ` | ID de objeto | ID de objeto. |
| `ZOND_OJ_NAME` | Object Type |  |
| `ZONDO_NUM30` | Number30 |  |
| `ZONDO_PRIORITY` | Priority |  |
| `ZONDO_RAW5` | Raw5 |  |
| `ZONDO_TIPO` | Tipo de Datos | Tipo de datos. |
| `ZONDO_TIPOP` | Parameter type |  |

## Grupos de tipos

| Objeto | Texto breve de SAP | Función |
|---|---|---|
| `ZONEC` | One Connect type pool | Grupo de tipos con constantes y tipos compartidos por el paquete, como indicadores, tipos de mensaje, signos y opciones de selección y niveles de objeto. |

## Módulos de función

| Módulo de función | Grupo de funciones | Texto breve de SAP | Función |
|---|---|---|---|
| `TABLEFRAME_ZONFG_DATA_LAKE` | `ZONFG_DATA_LAKE` |  | Marco de nivel superior generado del mantenimiento ampliado de tablas para las tablas de customizing del grupo de funciones ZONFG_DATA_LAKE. |
| `TABLEPROC_ZONFG_DATA_LAKE` | `ZONFG_DATA_LAKE` |  | Procesamiento de nivel inferior generado del mantenimiento ampliado de tablas para las tablas de customizing del grupo de funciones ZONFG_DATA_LAKE. |
| `VIEWFRAME_ZONTA_ALIAS_FULL` | `ZONFG_DATA_LAKE` | Extended Table Maintenance: Upper Level | Marco de nivel superior generado del mantenimiento ampliado de tablas para la vista de alias ZONTA_ALIAS_FULL. |
| `VIEWPROC_ZONTA_ALIAS_FULL` | `ZONFG_DATA_LAKE` | Lower-level extended table maintenance | Procesamiento de nivel inferior generado del mantenimiento ampliado de tablas para la vista de alias ZONTA_ALIAS_FULL. |
| `ZONFM_INTERFACE_00001110` | `ZONFG_DATA_LAKE` | Send accounting documents (BTE 00001110) to OneConnect | Interfaz del evento 00001110 que envía el documento contable registrado, por número de documento, sociedad y ejercicio, como proceso de documento contable automático. |
| `ZONFM_JSON_ONEC` | `ZONFG_DATA_LAKE` |  | Módulo de procesamiento de salidas que lee un registro de salida (NAST) y envía a OneConnect el pedido de venta, entrega, factura, transporte, pedido de compra o movimiento de mercancías correspondiente. |
| `ZONFM_ONE_CONNECT` | `ZONFG_DATA_LAKE` |  | Punto de entrada principal habilitado para RFC que lee el customizing de OneConnect de un proceso u objeto, ejecuta el envío de cada entrada e imprime un log de ejecución con tamaño y solicitudes totales. |
| `ZONFM_ONE_CONNECT_COMMIT` | `ZONFG_DATA_LAKE` | Commit function module | Módulo de función de actualización que llama a ZONFM_ONE_CONNECT con los parámetros y selecciones indicados cuando se graba el registro. |
| `ZONFM_ONE_CONNECT_MATERIAL` | `ZONFG_DATA_LAKE` | Envío en update task de materiales | Módulo de tarea de actualización que envía un material, identificado por el número de material de los datos modificados, mediante ZONFM_ONE_CONNECT. |
| `ZONFM_SEND_CUSTOMTABLE_OC` | `ZONFG_DATA_LAKE` | ZONFG_DATA_LAKE | Envía las filas de una tabla interna dada como una tabla con nombre al destino elegido usando el proceso de envío genérico. |
| `TABLEFRAME_ZONFG_DL_COLUMNS` | `ZONFG_DL_COLUMNS` |  | Marco de nivel superior generado del mantenimiento ampliado de tablas para la tabla ZONTA_DL_COLUMNS. |
| `TABLEPROC_ZONFG_DL_COLUMNS` | `ZONFG_DL_COLUMNS` |  | Procesamiento de nivel inferior generado del mantenimiento ampliado de tablas para la tabla ZONTA_DL_COLUMNS. |
| `TABLEFRAME_ZONFG_DL_PARAM` | `ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | Marco de nivel superior generado del mantenimiento ampliado de tablas para la tabla ZONTA_DL_PARAM. |
| `TABLEPROC_ZONFG_DL_PARAM` | `ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | Procesamiento de nivel inferior generado del mantenimiento ampliado de tablas para la tabla ZONTA_DL_PARAM. |
| `TABLEFRAME_ZONFG_KDOC` | `ZONFG_KDOC` | Extended Table Maintenance: Upper Level | Marco de nivel superior generado del mantenimiento ampliado de tablas para la tabla ZONTA_KDOC_CUST. |
| `TABLEPROC_ZONFG_KDOC` | `ZONFG_KDOC` | Lower-level extended table maintenance | Procesamiento de nivel inferior generado del mantenimiento ampliado de tablas para la tabla ZONTA_KDOC_CUST. |
| `ZONFM_ONEC_DEL_ANY` | `ZONFG_OC_DELETION` | Send deletions from change documents to OneConnect | Manejador de documentos de modificación que reenvía la clase de objeto de la cabecera y sus posiciones a ZONFM_ONE_DELETE_GENERAL en una tarea en segundo plano. |
| `ZONFM_ONE_DELETE_GENERAL` | `ZONFG_OC_DELETION` | Delete needed data | Módulo habilitado para RFC que conserva las entradas de borrado de un objeto de documentos de modificación, busca su customizing y envía cada clave de tabla borrada a OneConnect. |

← Anterior: [Paquete ZONIBEX_DL](01-zonibex-dl.md) · Siguiente: [Índice de la documentación](../README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Apache Kafka® es una marca comercial de la Apache Software Foundation. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE ni a la Apache Software Foundation.
