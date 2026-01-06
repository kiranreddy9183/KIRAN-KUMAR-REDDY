@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'rootview for travel'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_r_kkr_travel as select from zkkr_travel
{
    
key travel_id as TravelId,
agency_id as AgencyId,
customer_id as CustomerId,
begin_date as BeginDate,
end_date as EndDate,
@Semantics.amount.currencyCode: 'CurrencyCode'
booking_fee as BookingFee,
currency_code as CurrencyCode,
description as Description,
overall_status as OverallStatus,
attachment as Attachment,
mime_type as MimeType,
file_name as FileName
}
