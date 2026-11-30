* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_UPLOAD_ALIAS_TOP
*&---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE TEXT-001.
  PARAMETERS:
    p_file  TYPE rlgrap-filename OBLIGATORY,
    p_workb TYPE char50 OBLIGATORY,
    p_endr  TYPE i DEFAULT 10000 OBLIGATORY.
SELECTION-SCREEN END OF BLOCK 1.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE TEXT-006.
  PARAMETERS:
    p_delete as CHECKBOX.
SELECTION-SCREEN END OF BLOCK 2.


TYPES: BEGIN OF ty_rec,
         workb TYPE string,
         row   TYPE string,
         f0001 TYPE string,
         f0002 TYPE string,
         f0003 TYPE string,
       END OF ty_rec,

       tt_rec TYPE TABLE OF ty_rec,

       BEGIN OF ty_rep,
         workb         TYPE char20,
         rown          TYPE char5,
         tabname       TYPE tabname,
         fldname       TYPE fieldname,
         alias_fldname TYPE zonde_aliasf,
       END OF ty_rep,
       tt_rep TYPE TABLE OF ty_rep.

DATA: gv_begr TYPE i VALUE 1,
      gv_begc TYPE i VALUE 1.
DATA: gt_out     TYPE TABLE OF zonst_excel_tableline.
DATA: gt_recs    TYPE tt_rec,
      gt_columns TYPE TABLE OF zonta_dl_columns,
      gt_rep     TYPE tt_rep,
      p_endc     TYPE i VALUE 7.
