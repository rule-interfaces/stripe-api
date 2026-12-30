public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFlightData: Hashable, Sendable, JSON.Coded {
        public var departureAt: Int64?
        public var passengerName: String?
        public var refundable: Bool?
        public var segments: [Stripe.IssuingTransactionFlightDataLeg]?
        public var travelAgency: String?

        public init(departureAt: Int64? = nil, passengerName: String? = nil, refundable: Bool? = nil, segments: [Stripe.IssuingTransactionFlightDataLeg]? = nil, travelAgency: String? = nil) {
            self.departureAt = departureAt
            self.passengerName = passengerName
            self.refundable = refundable
            self.segments = segments
            self.travelAgency = travelAgency
        }
    }
}
