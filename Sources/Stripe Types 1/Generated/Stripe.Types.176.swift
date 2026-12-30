public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionLodgingData: Hashable, Sendable, JSON.Coded {
        public var checkInAt: Int64?
        public var nights: Int64?

        public init(checkInAt: Int64? = nil, nights: Int64? = nil) {
            self.checkInAt = checkInAt
            self.nights = nights
        }
    }
}
