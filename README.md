# ABAP RAP Travel App (managed)

A complete, minimal **managed RAP** business object with a Fiori elements UI, from the
*CDS & RAP Mastery Guide* by [ABAP Code Vault](https://abapcodevault.gumroad.com).

It includes:

- a database table with a UUID key and ETag timestamps
- a root CDS view entity and a projection view
- behavior definitions with create / update / delete, an **Accept** action and a date **validation**
- the behavior pool (handler) class
- a metadata extension for the Fiori list report and object page
- a service definition (bind it as **OData V4 - UI**)
- an EML console class that creates, reads, updates, accepts and deletes a travel

## Requirements

- Eclipse with ABAP Development Tools (ADT)
- SAP S/4HANA 2022+ (on-premise) or the free SAP BTP ABAP environment trial

## How to use

These are plain source files, not an abapGit repository. Create each object in ADT
**in this order**, paste the source, and activate:

| # | File | ADT object |
|---|------|------------|
| 1 | `01_ztravel_acv.tabl.ddl` | Database table `ZTRAVEL_ACV` |
| 2 | `02_zr_travel_acv.ddls` | Data definition `ZR_TRAVEL_ACV` (root view entity) |
| 3 | `03_zr_travel_acv.bdef` | Behavior definition `ZR_TRAVEL_ACV` (managed) |
| 4 | `04_zbp_r_travel_acv.clas.abap` | Class `ZBP_R_TRAVEL_ACV`: or use Ctrl+1 on the class name in the BDEF |
| 5 | `05_..._locals_imp.abap` | Paste into the class's **Local Types** tab |
| 6 | `06_zc_travel_acv.ddls` | Data definition `ZC_TRAVEL_ACV` (projection) |
| 7 | `07_zc_travel_acv.bdef` | Behavior definition `ZC_TRAVEL_ACV` (projection) |
| 8 | `08_zc_travel_acv.ddlx` | Metadata extension `ZC_TRAVEL_ACV` |
| 9 | `09_zui_travel_acv.srvd` | Service definition `ZUI_TRAVEL_ACV` |
| 10 | `10_zcl_travel_eml_acv.clas.abap` | Class `ZCL_TRAVEL_EML_ACV`: run with F9 |

Then create a **service binding** `ZUI_TRAVEL_ACV_O4` (type *OData V4 - UI*) on the service
definition, activate it, click **Publish** (on-premise) and **Preview** the `Travel` entity.

> Tip: on a shared system, replace the `_ACV` suffix with your initials.

## Want the full build?

Draft, determinations, dynamic feature control, a child entity (Bookings), EML in depth,
unmanaged RAP with a BAPI, cheat sheets and 42 interview questions are in the
**[CDS & RAP Mastery Guide](https://abapcodevault.gumroad.com/l/cds-rap-mastery)**.
Free preview: https://abapcodevault.gumroad.com/l/cds-rap-preview

Follow [@abapcodevault](https://www.instagram.com/abapcodevault/) on Instagram for daily ABAP lessons.

## License

MIT. Free to use, learn from and adapt.

SAP, S/4HANA, ABAP and Fiori are trademarks of SAP SE. This project is not affiliated with SAP.
