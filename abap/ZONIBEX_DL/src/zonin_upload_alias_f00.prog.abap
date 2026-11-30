* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZONIN_UPLOAD_ALIAS_F00
*&---------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form READ_EXCEL
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM read_excel .
  MESSAGE e017(zon_cl_dl).

ENDFORM.
*&---------------------------------------------------------------------*
*& Form update_alias
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM update_alias .

  DATA: ls_rec      TYPE ty_rec,
        lt_col_tab  TYPE STANDARD TABLE OF zonta_dl_columns,
        ls_columns  TYPE zonta_dl_columns,
        ls_col_tab  TYPE zonta_dl_columns,
        lt_col      TYPE STANDARD TABLE OF zonta_dl_columns,
        lt_col_t    TYPE STANDARD TABLE OF zonta_dl_columns,
        lv_continue TYPE boolean,
        lv_message  TYPE string,
        lv_answer   TYPE string,
        lv_lines    TYPE string.

  DATA: lt_dfies_tab TYPE TABLE OF   dfies,
        ls_dfies_tab TYPE  dfies.

  LOOP AT gt_recs INTO ls_rec.
    ls_columns-mandt = sy-mandt.
    MOVE ls_rec-f0001 TO ls_columns-tabname.
    MOVE ls_rec-f0002 TO ls_columns-fldname.
    MOVE ls_rec-f0003 TO ls_columns-alias_fldname.
    APPEND ls_columns TO gt_columns.
  ENDLOOP.

  lt_col_tab[] = gt_columns.
  DELETE ADJACENT DUPLICATES FROM lt_col_tab COMPARING tabname.

  LOOP AT lt_col_tab INTO ls_col_tab.
    CALL FUNCTION 'DDIF_FIELDINFO_GET'
      EXPORTING
        tabname        = ls_col_tab-tabname
        langu          = sy-langu
      TABLES
        dfies_tab      = lt_dfies_tab
      EXCEPTIONS
        not_found      = 1
        internal_error = 2
        OTHERS         = 3.
    IF sy-subrc = 0.

      SORT lt_dfies_tab BY tabname fieldname.
      LOOP AT gt_columns INTO ls_columns WHERE tabname = ls_col_tab-tabname.
        READ TABLE lt_dfies_tab INTO ls_dfies_tab WITH KEY tabname = ls_columns-tabname fieldname = ls_columns-fldname BINARY SEARCH.
        IF sy-subrc NE 0.
          DELETE gt_columns where tabname =  ls_columns-tabname and fldname = ls_columns-fldname.
        ENDIF.
      ENDLOOP.

    ENDIF.
  ENDLOOP.


  SELECT *
    INTO TABLE lt_col
    FROM zonta_dl_columns.

  lv_continue = abap_false.
* Delete the entries first, then insert from EXCEL
  IF p_delete = abap_true.
    lv_lines = lines( gt_columns ).
    CONCATENATE lv_lines TEXT-004 INTO lv_message.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        titlebar       = TEXT-005
        text_question  = lv_message
        text_button_1  = 'Yes'(002)
        text_button_2  = 'No'(003)
      IMPORTING
        answer         = lv_answer
      EXCEPTIONS
        text_not_found = 1
        OTHERS         = 2.
    IF sy-subrc = 0 AND lv_answer = '1'.
      lv_continue = abap_true.
    ENDIF.

    IF lv_continue = abap_true.
      DELETE zonta_dl_columns FROM TABLE lt_col.
      IF sy-subrc = 0.
        COMMIT WORK.
      ENDIF.

      INSERT zonta_dl_columns FROM TABLE gt_columns.
      IF sy-subrc = 0.
        COMMIT WORK.
        MESSAGE s000(zon_cl_dl) WITH TEXT-010 DISPLAY LIKE 'S'.
      ENDIF.
    ENDIF.
* Update just the entries which are currently part of table
  ELSE.
    lt_col_t[] = gt_columns[].
    SORT lt_col BY tabname fldname.
    CLEAR gt_columns[].
    LOOP AT lt_col_t INTO ls_columns.
*      READ TABLE lt_col TRANSPORTING NO FIELDS WITH KEY tabname = ls_columns-tabname fldname = ls_columns-fldname BINARY SEARCH.
*      IF sy-subrc = 0.
        APPEND ls_columns TO gt_columns.
*      ENDIF.
    ENDLOOP.

    lv_lines = lines( gt_columns ).
    CONCATENATE lv_lines TEXT-007 INTO lv_message.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        titlebar       = TEXT-005
        text_question  = lv_message
        text_button_1  = 'Yes'(002)
        text_button_2  = 'No'(003)
      IMPORTING
        answer         = lv_answer
      EXCEPTIONS
        text_not_found = 1
        OTHERS         = 2.
    IF sy-subrc = 0 AND lv_answer = 1.
      lv_continue = abap_true.
    ENDIF.

    IF lv_continue = abap_true.
      MODIFY zonta_dl_columns FROM TABLE gt_columns.
      IF sy-subrc = 0.
        COMMIT WORK.
        MESSAGE s000(zon_cl_dl) WITH TEXT-010 DISPLAY LIKE 'S'.
      ENDIF.
    ENDIF.

  ENDIF.

ENDFORM.
