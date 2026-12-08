CLASS zcl_travel_eml_acv DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_travel_eml_acv IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    " ---------- CREATE ----------
    MODIFY ENTITIES OF zr_travel_acv
      ENTITY Travel
        CREATE FIELDS ( CustomerID BeginDate EndDate TotalPrice CurrencyCode )
        WITH VALUE #( ( %cid         = 'T1'
                        CustomerID   = '000001'
                        BeginDate    = cl_abap_context_info=>get_system_date( )
                        EndDate      = cl_abap_context_info=>get_system_date( ) + 7
                        TotalPrice   = '25000.00'
                        CurrencyCode = 'INR' ) )
      MAPPED   DATA(mapped)
      FAILED   DATA(failed)
      REPORTED DATA(reported).

    COMMIT ENTITIES RESPONSE OF zr_travel_acv
      FAILED   DATA(commit_failed)
      REPORTED DATA(commit_reported).

    IF commit_failed IS NOT INITIAL.
      out->write( 'Create failed' ).
      RETURN.
    ENDIF.

    DATA(lv_uuid) = mapped-travel[ 1 ]-TravelUUID.
    out->write( |Created travel { lv_uuid }| ).

" ---------- READ ----------
    READ ENTITIES OF zr_travel_acv
      ENTITY Travel ALL FIELDS
      WITH VALUE #( ( TravelUUID = lv_uuid ) )
      RESULT DATA(travels)
      FAILED DATA(read_failed).
    out->write( travels ).

    " ---------- UPDATE ----------
    MODIFY ENTITIES OF zr_travel_acv
      ENTITY Travel
        UPDATE FIELDS ( TotalPrice )
        WITH VALUE #( ( TravelUUID = lv_uuid  TotalPrice = '30000.00' ) )
      FAILED DATA(upd_failed).

    " ---------- EXECUTE ACTION ----------
    MODIFY ENTITIES OF zr_travel_acv
      ENTITY Travel
        EXECUTE acceptTravel
        FROM VALUE #( ( TravelUUID = lv_uuid ) )
      RESULT DATA(action_result)
      FAILED DATA(act_failed).

    COMMIT ENTITIES.

    " ---------- DELETE ----------
    MODIFY ENTITIES OF zr_travel_acv
      ENTITY Travel
        DELETE FROM VALUE #( ( TravelUUID = lv_uuid ) ).
    COMMIT ENTITIES.

  ENDMETHOD.
ENDCLASS.
