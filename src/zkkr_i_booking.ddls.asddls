@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Booking'
@Metadata.ignorePropagatedAnnotations: true
define view entity zkkr_i_booking as select from /dmo/booking
association to parent zkkr_i_travel as _Travel on $projection.TravelId = _Travel.TravelId
{
  key travel_id as TravelId,
  key booking_id as BookingId,
  booking_date as BookingDate,
  customer_id as CustomerId,
  carrier_id as CarrierId,
  connection_id as ConnectionId,
  flight_date as FlightDate,
//  flight_price as FlightPrice,
  currency_code as CurrencyCode,
  _Travel
  
}
