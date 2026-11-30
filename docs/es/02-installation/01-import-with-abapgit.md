[English](../../en/02-installation/01-import-with-abapgit.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Importación con abapGit

Esta página cubre los requisitos y los pasos para importar el paquete `ZONIBEX_DL` en un sistema SAP ECC con abapGit, y cómo revisar el resultado.

## Requisitos

| Requisito | Detalle |
|---|---|
| Sistema SAP | SAP ECC; el paquete se desarrolla y entrega en SAP_BASIS 7.40. |
| abapGit | abapGit está instalado en el sistema de destino (por ejemplo la edición para desarrolladores o el programa standalone). |
| Autorizaciones | Un usuario que pueda crear paquetes y objetos del repositorio, activarlos y registrarlos en una orden de transporte (normalmente S_DEVELOP, S_TRANSPRT y S_CTS_ADMI). |
| Paquete | Un paquete llamado `ZONIBEX_DL` en el espacio de nombres del cliente, o permiso para que abapGit lo cree. |
| Orden de transporte | Una orden de workbench para los objetos, salvo que el paquete sea local. |

## Estructura del repositorio

El paquete está en el repositorio en `abap/ZONIBEX_DL`. Su archivo `.abapgit.xml` define cómo lo lee abapGit:

| Ajuste | Valor |
|---|---|
| `MASTER_LANGUAGE` | `E` (inglés) |
| `STARTING_FOLDER` | `/src/` |
| `FOLDER_LOGIC` | `PREFIX` |

## Importar desde un archivo zip

1. Descargue el repositorio como zip o clónelo, y cree un archivo zip con el contenido de la carpeta `abap/ZONIBEX_DL`. El archivo `.abapgit.xml` y la carpeta `src` deben quedar en la raíz del zip.
2. En SAP, inicie abapGit y elija **New Offline**.
3. Indique `ZONIBEX_DL` como paquete y mantenga la lógica de carpetas `Prefix`.
4. En el repositorio nuevo, elija **Import zip** y seleccione el archivo zip.
5. Elija **Pull**, revise la lista de objetos y confirme. Seleccione la orden de transporte cuando abapGit la solicite.

## Importar en línea

1. En abapGit, elija **New Online** e indique `https://github.com/Onibex/oneconnect-data-modeler-legacy` como URL del repositorio.
2. Indique `ZONIBEX_DL` como paquete.
3. Los archivos del paquete están en la carpeta `abap/ZONIBEX_DL`, no en la raíz del repositorio. En los ajustes del repositorio, defina la carpeta inicial como `/abap/ZONIBEX_DL/src/` y mantenga la lógica de carpetas `Prefix`.
4. Elija **Pull**, revise la lista de objetos y confirme. Seleccione la orden de transporte cuando abapGit la solicite.

## Activación

abapGit activa los objetos que importa. Cuando el pull termina, abapGit muestra el repositorio con su estado. Los objetos del diccionario (dominios, elementos de datos, estructuras, tablas, tipos de tabla y vistas) se activan antes que las clases, los grupos de funciones, los programas y las mejoras. Mantenga abierta la vista del repositorio hasta que el pull termine.

## Si quedan objetos inactivos

1. En la vista del repositorio de abapGit, revise la lista de objetos marcados como inactivos o con errores.
2. En SE80, abra el paquete `ZONIBEX_DL` y use la lista de trabajo de objetos inactivos para activarlos con una activación masiva. Active primero los objetos del diccionario.
3. Abra en su editor (SE11, SE24, SE37 o SE38) los objetos que sigan fallando y lea la verificación de sintaxis o el log de activación. Una causa frecuente es un objeto estándar que su release no ofrece, o una dependencia que se activa más tarde en la misma pasada.
4. Ejecute el pull de nuevo después de corregir la causa. abapGit solo cambia los objetos que difieren.
5. Revise las transacciones, las implementaciones de mejoras y los diálogos de mantenimiento del paquete: existen después de la importación, pero funcionan solo cuando los objetos que llaman están activos.

Cuando los objetos estén activos, continúe con [Pasos posteriores a la instalación](02-post-installation.md).

← Anterior: [Instalación](README.md) · Siguiente: [Pasos posteriores a la instalación](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP ECC y otros productos y servicios de SAP mencionados aquí, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y en otros países. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a SAP SE.
