@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Travel'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zkkr_i_travel as select from /dmo/a_travel_d
  composition [0..*] of zkkr_i_booking as _Booking
association [0..1] to /dmo/agency_d as _Agency on $projection.AgencyId = _Agency.agencyid
  association [0..1] to /DMO/I_Customer  as _Customer on $projection.CustomerId = _Customer.CustomerID
  association [0..1] to I_Currency       as _Currency on $projection.CurrencyCode = _Currency.Currency
  association [1..1] to /DMO/I_Travel_Status_VH as _TravelStatus on $projection.OverallStatus = _TravelStatus.TravelStatus
{

   key /dmo/a_travel_d.travel_id as TravelId,
   /dmo/a_travel_d.agency_id as AgencyId,
   /dmo/a_travel_d.customer_id as CustomerId,
   /dmo/a_travel_d.begin_date as BeginDate,
   /dmo/a_travel_d.end_date as EndDate,
   @Semantics.amount.currencyCode: 'CurrencyCode'
   /dmo/a_travel_d.booking_fee as BookingFee,
   @Semantics.amount.currencyCode: 'CurrencyCode'
   /dmo/a_travel_d.total_price as TotalPrice,
   /dmo/a_travel_d.currency_code as CurrencyCode,
   /dmo/a_travel_d.description as Description,
   /dmo/a_travel_d.overall_status as OverallStatus,
   /dmo/a_travel_d.local_created_by as LocalCreatedBy,
   /dmo/a_travel_d.local_created_at as LocalCreatedAt,
   /dmo/a_travel_d.local_last_changed_by as LocalLastChangedBy,
   /dmo/a_travel_d.local_last_changed_at as LocalLastChangedAt,
   /dmo/a_travel_d.last_changed_at as LastChangedAt,
     _Agency,
     _Booking,
     _Currency,
     _Customer
     
     }
