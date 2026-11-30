[English](../../en/01-overview/README.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Visión general

Esta página describe qué es Onibex OneConnect Data Modeler V1 for SAP ECC, cómo funciona a alto nivel y qué requiere.

## Qué es

Onibex OneConnect Data Modeler V1 for SAP ECC es el componente de OneConnect del lado de SAP para sistemas SAP ECC. Cubre la fase 1, "Model": define qué documentos de negocio y datos maestros de SAP se capturan, qué tablas y campos forman cada uno y cuándo se envían. Después, OneConnect publica los datos en Apache Kafka® para que otros sistemas los consuman.

El componente se entrega como el paquete abapGit `ZONIBEX_DL`. Se desarrolló y se entrega en SAP_BASIS 7.40.

## Cómo funciona

1. **Captura.** Un evento de negocio en SAP dispara el proceso. El paquete admite tres formas de capturar un documento:
   - Eventos de workflow (SWE2): las vinculaciones de eventos llaman a un módulo de función receptor cuando se crea, modifica o borra un objeto de negocio. Los manejadores de documentos de modificación informan los borrados.
   - BAdIs y enhancements: implementaciones para clientes, proveedores y materiales (punteros de cambio), pedidos de compra, documentos de material, transportes, entregas, órdenes de producción, condiciones de precio, documentos contables e infotipos de recursos humanos.
   - Reportes: programas que un usuario o un job en segundo plano ejecuta para enviar datos existentes, por área de negocio y tipo de documento o desde cualquier tabla.
2. **Customizing.** Las tablas `ZONTA_*` definen, por proceso de negocio, objeto de documento de modificación y tipo de mensaje, qué tablas y campos se leen, sus alias y el tamaño de paquete. Los diálogos SM30 las mantienen.
3. **Extracción.** Los datos se leen de las tablas de SAP, cuando ocurre el evento o cuando se ejecuta un reporte.
4. **Data Lake.** El proceso Data Lake construye el documento JSON de cada registro, aplica los alias configurados y divide los datos en paquetes.
5. **Envío.** El JSON se envía por HTTP a OneConnect mediante el destino RFC configurado en el parámetro `RFC_DESTINATION`.
6. **Logs.** El resultado de cada envío se escribe en el objeto de log de aplicación `ZONE_CONNECT` (transacción `SLG1`) y en las tablas de log de conexión y de extensión, que se muestran con `ZONT_ONEC_LOG` y `ZONT_LONGLOG`.

```
Evento SAP                   Onibex Data Modeler V1 (paquete ZONIBEX_DL)           OneConnect
----------                   -------------------------------------------           ----------
Evento de workflow       --+--> Customizing (ZONTA_*) --> Extracción --> JSON --RFC--> Apache Kafka(R)
BAdI / enhancement       --+    (tablas, alias,           (tablas)       paquete destino
Reporte                  --+     tamaño de paquete)
                                                          |
                                                          +--> Logs (SLG1, ZONTA_LOG_*)
```

## Requisitos

- Sistema SAP ECC con SAP_BASIS 7.40, la versión en la que se desarrolló y se entrega el paquete.
- abapGit, para importar el paquete `ZONIBEX_DL`. El paquete incluye la versión independiente `ZONRE_ABAPGIT_STANDALONE`.
- Un destino RFC (SM59) de tipo HTTP hacia OneConnect.
- Autorización para mantener customizing y workflow en el sistema. Las páginas de la sección [Instalación](../02-installation/README.md) listan los pasos.

Otras versiones del SAP Data Modeler están disponibles con Onibex: contact@onibex.com

← Anterior: [Índice de la documentación](../README.md) · Siguiente: [Instalación](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Apache Kafka® es una marca comercial de la Apache Software Foundation. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE ni a la Apache Software Foundation.
