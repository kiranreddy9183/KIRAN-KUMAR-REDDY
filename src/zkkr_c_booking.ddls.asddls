@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Booking'
@Metadata.ignorePropagatedAnnotations: true
define  view entity zkkr_c_booking as projection on zkkr_i_booking


{
    key TravelId,
    key BookingId,
    BookingDate,
    CustomerId,
    CarrierId,
    ConnectionId,
    FlightDate,
    CurrencyCode,
    /* Associations */
    _Travel : redirected to parent zkkr_c_travel
}
