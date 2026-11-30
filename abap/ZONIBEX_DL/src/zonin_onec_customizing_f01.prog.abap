* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler V1 for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONIN_ONEC_CUSTOMIZING_F01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  CALL_TABLE_JOIN
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM call_table_join .

  DATA: ls_dbjc      TYPE aqdbjc,
        ls_data_lake TYPE zonta_data_lake,
        ls_maint     TYPE zonta_data_lake,
        ls_dbsg      TYPE aqdbsg,
        ls_dbjt      TYPE aqdbjt,
        lv_ind       TYPE i,
        lv_rname     TYPE string,
        lv_lname     TYPE string.

  CONSTANTS: lc_guion TYPE c VALUE '-',
             lc_top   type i value 10,
             lc_width type i value 250,
             lc_height type i value 200,
             lc_dist   type i value 50.

  FIELD-SYMBOLS: <fs_dbif>   TYPE aqdbif,
                 <fs_sgtext> TYPE  aqtxsg.
  APPEND INITIAL LINE TO gt_dbif ASSIGNING <fs_dbif>.
  <fs_dbif>-action = 'TEXT_IDENTIFIER'.
  <fs_dbif>-clsname = 'CL_TEXT_IDENTIFIER'.

  APPEND INITIAL LINE TO gt_dbif ASSIGNING <fs_dbif>.
  <fs_dbif>-action = 'TABLE_ACCESS_AUTHORITY'.
  <fs_dbif>-clsname = 'CL_QUERY_TAB_ACCESS_AUTHORITY'.

  APPEND INITIAL LINE TO gt_sgtext ASSIGNING <fs_sgtext>.
  <fs_sgtext>-sprsl = sy-langu.
  <fs_sgtext>-tindx = '0001'.
  <fs_sgtext>-modif = '0000'.
  <fs_sgtext>-maxl  = '063'.
  <fs_sgtext>-text  = 'ONE_CONNECT'.

  gv_mode  = 1.
  gv_maxsg = 1.

  IF 1 = 2.
** Get current information of the business process
*    SELECT *
*      INTO TABLE gt_data_lake
*      FROM zonta_data_lake
*      WHERE cdobjcl =  zonta_obj_dl-cdobjcl.
*
*
*    lv_ind = 1.
*    READ TABLE gt_data_lake INTO ls_maint WITH KEY priority = zonec_main.
*    ls_dbsg-name = ls_maint-tabname.
*    APPEND ls_dbsg TO gt_dbsg.
**ls_dbsg-tindex = lv_ind.
*
*
*    LOOP AT gt_data_lake INTO ls_data_lake.
*      CONCATENATE ls_maint-tabname lc_guion ls_maint-fldname INTO lv_lname.
*      CONCATENATE ls_data_lake-tabname lc_guion ls_data_lake-fldname INTO lv_rname.
*
** GS_DBJC
*      CLEAR ls_dbjc.
*      ls_dbjc-jind   = space.
*      ls_dbjc-ltable = ls_maint-tabname.
*      ls_dbjc-lname  = space.
*      ls_dbjc-rtable = ls_data_lake-tabname.
*      ls_dbjc-rname  = space.
*      APPEND ls_dbjc TO gt_dbjc.
*      ls_dbjc-jind   = lv_ind.
*      ls_dbjc-lname  = lv_lname.
*      ls_dbjc-rname  = lv_rname.
*      APPEND ls_dbjc TO gt_dbjc.
*
** GS_DBSG
*      CLEAR ls_dbsg.
*      ls_dbsg-name = ls_data_lake-tabname.
*      APPEND ls_dbsg TO gt_dbsg.
*
**GT_DBJT
*      CLEAR ls_dbjt.
*      ls_dbjt-table     = ls_data_lake-tabname.
*      IF lv_ind < 6.
*      ls_dbjt-TOP_VZ    =
*      ls_dbjt-LEFT_VZ   =
*      ls_dbjt-WIDTH_VZ  =
*      ls_dbjt-HEIGHT_VZ =
*
*
**GT_DBJC
*
*      lv_ind = lv_ind + 1.
*    ENDLOOP.
  ENDIF.

  MESSAGE i017(zon_cl_dl).

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  INITIALIZE_CUSTOM_OBJECTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM initialize_custom_objects .
  SELECT SINGLE *
    INTO gs_cust_dl
    FROM zonta_cust_dl
    WHERE cdobjcl = 'BUS2144'.

  SELECT SINGLE *
    INTO gs_obj_dl
    FROM zonta_obj_dl
    WHERE cdobjcl = 'BUS2144'.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  ADD_LOGO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM add_logo .

  CALL METHOD cl_ssf_xsf_utilities=>get_bds_graphic_as_bmp
    EXPORTING
      p_object  = 'GRAPHICS'
      p_name    = 'LOGO_OC1' "IMAGE NAME - Image name from SE78
      p_id      = 'BMAP'
      p_btype   = 'BCOL'  "(BMON = black&white, BCOL = colour)
    RECEIVING
      p_bmp     = l_graphic_xstr
    EXCEPTIONS
      not_found = 1
      OTHERS    = 2.


  graphic_size = xstrlen( l_graphic_xstr ).
  CHECK graphic_size > 0.

  l_graphic_conv = graphic_size.
  l_graphic_offs = 0.

  WHILE l_graphic_conv > 255.
    graphic_table-line = l_graphic_xstr+l_graphic_offs(255).
    APPEND graphic_table.
    l_graphic_offs = l_graphic_offs + 255.
    l_graphic_conv = l_graphic_conv - 255.
  ENDWHILE.

  graphic_table-line = l_graphic_xstr+l_graphic_offs(l_graphic_conv).
  APPEND graphic_table.

  CALL FUNCTION 'DP_CREATE_URL'
    EXPORTING
      type     = 'image'               "#EC NOTEXT
      subtype  = cndp_sap_tab_unknown " 'X-UNKNOWN'
      size     = graphic_size
      lifetime = cndp_lifetime_transaction  "'T'
    TABLES
      data     = graphic_table
    CHANGING
      url      = graphic_url
    EXCEPTIONS
      OTHERS   = 4.
  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    EXIT.
  ENDIF.

  CREATE OBJECT h_pic_container
    EXPORTING
      container_name = 'PICTURE'.
  CREATE OBJECT h_picture EXPORTING parent = h_pic_container.

  CALL METHOD h_picture->load_picture_from_url
    EXPORTING
      url    = graphic_url
    IMPORTING
      result = g_result.


ENDFORM.
