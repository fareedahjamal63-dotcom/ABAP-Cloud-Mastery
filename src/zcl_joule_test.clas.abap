CLASS zcl_joule_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .

    METHODS check_stock_status
      IMPORTING
        iv_stock  TYPE i
      EXPORTING
        ev_status TYPE string .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_joule_test IMPLEMENTATION.

  METHOD check_stock_status.
    IF iv_stock >= 10.
      ev_status = 'STOCK OK :)'.
    ELSE.
      ev_status = 'LOW STOCK :('.
    ENDIF.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    " 1. Insert record into database table
    INSERT zinventory_101 FROM @( VALUE #( 
      client    = sy-mandt
      item_id   = 'ITEM_300'
      stock_qty = 15
      status    = 'PENDING' 
    ) ).

    " 2. Query table for item quantity
    SELECT SINGLE stock_qty
      FROM zinventory_101
      WHERE item_id = 'ITEM_300'
      INTO @DATA(lv_quantity).

    " 3. Call check_stock_status method
    check_stock_status(
      EXPORTING iv_stock  = lv_quantity
      IMPORTING ev_status = DATA(lv_result)
    ).

    " 4. Output results
    out->write( |ITEM_300 STATUS: { lv_result } | STOCK QUANTITY: { lv_quantity }| ).
  ENDMETHOD.

ENDCLASS.
