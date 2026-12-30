public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFlightDataLeg: Hashable, Sendable, JSON.Coded {
        public var arrivalAirportCode: String?
        public var carrier: String?
        public var departureAirportCode: String?
        public var flightNumber: String?
        public var serviceClass: String?
        public var stopoverAllowed: Bool?

        public init(
            arrivalAirportCode: String? = nil,
            carrier: String? = nil,
            departureAirportCode: String? = nil,
            flightNumber: String? = nil,
            serviceClass: String? = nil,
            stopoverAllowed: Bool? = nil
        ) {
            self.arrivalAirportCode = arrivalAirportCode
            self.carrier = carrier
            self.departureAirportCode = departureAirportCode
            self.flightNumber = flightNumber
            self.serviceClass = serviceClass
            self.stopoverAllowed = stopoverAllowed
        }
    }
}
