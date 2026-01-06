@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view for Travel App'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #CONSUMPTION
define root view entity zC_kkr_r_travel  provider contract transactional_query
 as projection on zI_kkr_r_travel 

{
    key TravelId,
    AgencyId,
    CustomerId,
    BeginDate,
    EndDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    TotalPrice,
    CurrencyCode,
    Description,
    OverallStatus,
    Attachment,
    MimeType,
    FileName,
    CreatedBy,
    CreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt,
    /* Associations */
    _Agency,
    _Currency,
    _Customer,
    _OverallStatus
    /*_association_name. // Make association public */
}
