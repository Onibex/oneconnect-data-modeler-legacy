* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_UPLOAD_ALIAS
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_upload_alias.

INCLUDE zonin_upload_alias_top.
INCLUDE zonin_upload_alias_f00.


AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.
  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      field_name = 'P_FILE'
    IMPORTING
      file_name  = p_file.

START-OF-SELECTION.


  CLEAR: gt_recs[], gt_columns[].
  PERFORM read_excel.

  IF gt_recs[] IS INITIAL.
    MESSAGE e000(zon_cl_dl) WITH TEXT-008 DISPLAY LIKE 'I'.
  ELSE.
    PERFORM update_alias.
  ENDIF.
