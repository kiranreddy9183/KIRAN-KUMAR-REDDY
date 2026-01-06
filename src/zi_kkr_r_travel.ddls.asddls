@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view for Travel App'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zI_kkr_r_travel as select from zI_kkr_cds_travel
association [0..1] to /DMO/I_Agency            as _Agency        on $projection.AgencyId = _Agency.AgencyID
association [0..1] to /DMO/I_Customer          as _Customer      on $projection.CustomerId = _Customer.CustomerID
association [1..1] to /DMO/I_Overall_Status_VH as _OverallStatus on $projection.OverallStatus = _OverallStatus.OverallStatus
association [0..1] to I_Currency               as _Currency      on $projection.CurrencyCode = _Currency.Currency

{
    key zI_kkr_cds_travel.TravelId as TravelId,
    zI_kkr_cds_travel.AgencyId as AgencyId,
    zI_kkr_cds_travel.CustomerId as CustomerId,
    zI_kkr_cds_travel.BeginDate as BeginDate,
    zI_kkr_cds_travel.EndDate as EndDate,
    @Semantics.amount.currencyCode: 'currencycode'
    zI_kkr_cds_travel.BookingFee as BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    zI_kkr_cds_travel.TotalPrice as TotalPrice,
    zI_kkr_cds_travel.CurrencyCode as CurrencyCode,
    zI_kkr_cds_travel.Description as Description,
    zI_kkr_cds_travel.OverallStatus as OverallStatus,
    zI_kkr_cds_travel.Attachment as Attachment,
    zI_kkr_cds_travel.MimeType as MimeType,
    zI_kkr_cds_travel.FileName as FileName,
    zI_kkr_cds_travel.CreatedBy as CreatedBy,
    zI_kkr_cds_travel.CreatedAt as CreatedAt,
    zI_kkr_cds_travel.LocalLastChangedBy as LocalLastChangedBy,
    zI_kkr_cds_travel.LocalLastChangedAt as LocalLastChangedAt,
    zI_kkr_cds_travel.LastChangedAt as LastChangedAt
    ,
//public associations
_Customer,
_Agency,
_OverallStatus,
_Currency
    
}
