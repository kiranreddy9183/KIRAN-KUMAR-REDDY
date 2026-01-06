@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for travel app'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view entity zI_kkr_cds_travel as select from zkkr_travel

association [0..1] to /DMO/I_Agency            as _Agency        on $projection.AgencyId = _Agency.AgencyID
association [0..1] to /DMO/I_Customer          as _Customer      on $projection.CustomerId = _Customer.CustomerID
association [1..1] to /DMO/I_Overall_Status_VH as _OverallStatus on $projection.OverallStatus = _OverallStatus.OverallStatus
association [0..1] to I_Currency               as _Currency      on $projection.CurrencyCode = _Currency.Currency

{
    key zkkr_travel.travel_id as TravelId,
    zkkr_travel.agency_id as AgencyId,
    zkkr_travel.customer_id as CustomerId,
    zkkr_travel.begin_date as BeginDate,
    zkkr_travel.end_date as EndDate,
    @Semantics.amount.currencyCode: 'currencycode'
    zkkr_travel.booking_fee as BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    zkkr_travel.total_price as TotalPrice,
    zkkr_travel.currency_code as CurrencyCode,
    zkkr_travel.description as Description,
    zkkr_travel.overall_status as OverallStatus,
    zkkr_travel.attachment as Attachment,
    zkkr_travel.mime_type as MimeType,
    zkkr_travel.file_name as FileName,
    zkkr_travel.created_by as CreatedBy,
    zkkr_travel.created_at as CreatedAt,
    zkkr_travel.local_last_changed_by as LocalLastChangedBy,
    zkkr_travel.local_last_changed_at as LocalLastChangedAt,
    zkkr_travel.last_changed_at as LastChangedAt
    ,
//public associations
_Customer,
_Agency,
_OverallStatus,
_Currency
    
    
}
